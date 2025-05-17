from django.contrib.auth.models import User
from django.views.decorators.csrf import csrf_exempt
from django.contrib.auth.decorators import login_required, user_passes_test
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth import logout
from django.views import View
from django.shortcuts import render, get_object_or_404, redirect
from .models import Room, SensorDevice, Measurement, ens160, gy906, sen22396, ParameterRange, ParameterVisibility
from django.http import HttpResponse



@login_required
def main(request):
    rooms = Room.objects.all()
    return render(request, 'eye_app/main.html', {'rooms': rooms})

@login_required
def account_profile(request):
    user = request.user
    return render(request, 'eye_app/account_profile.html', {'user': user})

@login_required
def room_actions(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-actions.html', {'room': room})

@login_required
def room_advanced(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    visibilities = {
        pv.parameter: pv.visible
        for pv in ParameterVisibility.objects.filter(room=room)
    }
    return render(request, 'eye_app/room-advanced.html', {
        'room': room,
        'visibilities': visibilities,
    })

@login_required
def room_details(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-details.html', {'room': room})

@login_required
def room_device(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    devices = SensorDevice.objects.all()
    selected_device_id = request.POST.get('device_id') or room.device_id_id
    selected_device = SensorDevice.objects.filter(id=selected_device_id).first()

    if request.method == 'POST' and selected_device:
        room.device_id = selected_device
        room.save()
        return redirect('room_device', room_id=room.id)

    return render(request, 'eye_app/room-device.html', {
        'room': room,
        'devices': devices,
        'selected_device': selected_device
    })

@login_required
def room_edit(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-edit.html', {'room': room})  # unused

@login_required
def room_manage_access(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-manage-access.html', {'room': room})

@login_required
def room_names(request, room_id):
    room = get_object_or_404(Room, pk=room_id)

    if request.method == 'POST':
        for param in ['temperature', 'humidity']:
            for quality in ['bad', 'medium', 'good']:
                min_key = f'{param}_{quality}_min'
                max_key = f'{param}_{quality}_max'
                min_val = request.POST.get(min_key)
                max_val = request.POST.get(max_key)

                obj, _ = ParameterRange.objects.get_or_create(
                    room=room,
                    parameter=param,
                    quality=quality
                )
                obj.min_value = float(min_val) if min_val else None
                obj.max_value = float(max_val) if max_val else None
                obj.save()

        return redirect('room_names', room_id=room.id)

    data = {}
    for param in ['temperature', 'humidity']:
        for quality in ['bad', 'medium', 'good']:
            pr = ParameterRange.objects.filter(room=room, parameter=param, quality=quality).first()
            data[f'{param}_{quality}_min'] = pr.min_value if pr else ''
            data[f'{param}_{quality}_max'] = pr.max_value if pr else ''

    return render(request, 'eye_app/room-names.html', {
        'room': room,
        'data': data,
    })

@login_required
def room_overall(request, room_id):
    room = get_object_or_404(Room, pk=room_id)

    visibility = {
        v.parameter: v.visible for v in ParameterVisibility.objects.filter(room=room)
    }

    measurement = (
        Measurement.objects.filter(dev_id=room.device_id)
        .order_by('-timestamp')
        .select_related('ens160', 'gy906', 'sen22396')
        .first()
    )

    values = {}
    if measurement:
        if measurement.sen22396:
            values['temperature_ambient'] = measurement.sen22396.temperature
            values['humidity'] = measurement.sen22396.humidity
            values['co2'] = measurement.sen22396.co2
        if measurement.gy906:
            values['temperature_close'] = measurement.gy906.temperature
        if measurement.ens160:
            values['tvoc'] = measurement.ens160.tvoc
            values['eco2'] = measurement.ens160.eco2
            values['aqi'] = measurement.ens160.aqi

    return render(request, 'eye_app/room-overall.html', {
        'room': room,
        'visibilities': visibility,
        'values': values,
    })

@login_required
def room_variables_visibility(request, room_id):
    room = get_object_or_404(Room, pk=room_id)

    parameters = [
        {"key": "temperature_ambient", "label": "Temperatura (otoczenie)"},
        {"key": "temperature_close", "label": "Temperatura (zbliżenie)"},
        {"key": "humidity", "label": "Wilgotność"},
        {"key": "co2", "label": "CO₂"},
        {"key": "tvoc", "label": "TVOC"},
        {"key": "eco2", "label": "eCO₂"},
        {"key": "aqi", "label": "Jakość powietrza (AQI)"},
    ]

    if request.method == "POST":
        for param in parameters:
            visible = request.POST.get(param["key"]) == "on"
            obj, _ = ParameterVisibility.objects.get_or_create(room=room, parameter=param["key"])
            obj.visible = visible
            obj.save()
        return redirect('room_variables_visibility', room_id=room.id)

    visibilities = {
        pv.parameter: pv.visible for pv in ParameterVisibility.objects.filter(room=room)
    }

    for param in parameters:
        param["visible"] = visibilities.get(param["key"], True)

    return render(request, 'eye_app/room-variables-visibility.html', {
        'room': room,
        'parameters': parameters,
    })

@user_passes_test(lambda u: u.is_staff)
@login_required
def manage_devices(request):
    devices = SensorDevice.objects.all()
    return render(request, 'eye_app/manage-devices.html', {'devices': devices})

@login_required
def edit_device(request, sensordevice_id):
    device = get_object_or_404(SensorDevice, id=sensordevice_id)
    rooms = Room.objects.all()

    if request.method == 'POST':
        device.device_uuid = request.POST.get('uuid', device.device_uuid)
        device.key = request.POST.get('key', device.key)
        device.description = request.POST.get('description', device.description)
        device.ip = request.POST.get('ip_address', device.ip)
        device.room_id = request.POST.get('room', device.room_id)
        device.save()
        return redirect('manage_devices')

    return render(request, 'eye_app/edit-device.html', {'device': device, 'rooms': rooms})

@login_required
def delete_device(request, sensordevice_id):
    device = get_object_or_404(SensorDevice, id=sensordevice_id)
    device.delete()
    return redirect('manage_devices')

@user_passes_test(lambda u: u.is_staff)
@login_required
def manage_accounts(request):
    users = User.objects.all()
    return render(request, 'eye_app/manage-accounts.html', {'users': users})

@login_required
@csrf_exempt
def add_account(request):
    if request.method == 'POST':
        User.objects.create_user(
            username=request.POST['username'],
            email=request.POST.get('email', ''),
            first_name=request.POST.get('first_name', ''),
            last_name=request.POST.get('last_name', ''),
            password=request.POST['password'],
            is_staff=bool(request.POST.get('is_staff'))
        )
    return redirect('manage_accounts')

@login_required
def edit_account(request, user_id):
    user = get_object_or_404(User, id=user_id)
    if request.method == 'POST':
        user.username = request.POST['username']
        user.email = request.POST.get('email', '')
        user.first_name = request.POST.get('first_name', '')
        user.last_name = request.POST.get('last_name', '')
        user.is_staff = bool(request.POST.get('is_staff'))
        if request.POST.get('password'):
            user.set_password(request.POST['password'])
        user.save()
        return redirect('manage_accounts')
    return render(request, 'eye_app/edit-account.html', {'user_obj': user})

@login_required
def delete_account(request, user_id):
    user = get_object_or_404(User, id=user_id)
    user.delete()
    return redirect('manage_accounts')

def register(request):
    if request.method == 'POST':
        form = UserCreationForm(request.POST)
        if form.is_valid():
            form.save()
            return redirect('login')
    else:
        form = UserCreationForm()
    return render(request, 'eye_app/register.html', {'form': form})

class CustomLogoutView(View):
    def get(self, request):
        logout(request)
        return render(request, 'eye_app/logged_out.html')