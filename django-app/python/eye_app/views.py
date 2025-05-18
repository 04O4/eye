from django.shortcuts import render, get_object_or_404
from .models import  Room
# Create your views here.
def main(request):
    rooms = Room.objects.all()
    return render(request, 'eye_app/main.html', {'rooms': rooms})

def room_actions(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-actions.html', {'room': room})

def room_advanced(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-advanced.html', {'room': room})

def room_details(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-details.html', {'room': room})

def room_device(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-device.html', {'room': room})

def room_edit(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-edit.html', {'room': room}) #unused

def room_manage_access(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-manage-access.html', {'room': room})

def room_names(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-names.html', {'room': room})

def room_overall(request, room_id):
    room = get_object_or_404(Room, pk=room_id)
    return render(request, 'eye_app/room-overall.html', {'room': room})

def manage_devices(request):
    return render(request, 'eye_app/manage-devices.html', {})

def manage_accounts(request):
    return render(request, 'eye_app/manage-accounts.html', {})
