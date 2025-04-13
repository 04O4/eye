from django.shortcuts import render

# Create your views here.
def main(request):
    return render(request, 'eye_app/main.html', {})

def room_actions(request):
    return render(request, 'eye_app/room-actions.html', {})

def room_advanced(request):
    return render(request, 'eye_app/room-advanced.html', {})

def room_details(request):
    return render(request, 'eye_app/room-details.html', {})

def room_device(request):
    return render(request, 'eye_app/room-device.html', {})

def room_edit(request):
    return render(request, 'eye_app/room-edit.html', {}) #unused

def room_manage_access(request):
    return render(request, 'eye_app/room-manage-access.html', {})

def room_names(request):
    return render(request, 'eye_app/room-names.html', {})

def room_overall(request):
    return render(request, 'eye_app/room-overall.html', {})

def manage_devices(request):
    return render(request, 'eye_app/manage-devices.html', {})

def manage_accounts(request):
    return render(request, 'eye_app/manage-accounts.html', {})
