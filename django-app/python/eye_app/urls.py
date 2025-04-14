from django.urls import path
from . import views
from django.contrib.auth import views as v

urlpatterns = [
    path('', views.main, name='main'),
    path('room-actions/<int:room_id>/', views.room_actions, name='room_actions'),
    path('room-advanced/<int:room_id>/', views.room_advanced, name='room_advanced'),
    path('room-details/<int:room_id>/', views.room_details, name='room_details'),
    path('room-device/<int:room_id>/', views.room_device, name='room_device'),
    path('room-edit/<int:room_id>/', views.room_edit, name='room_edit'), #unused
    path('room-manage-access/<int:room_id>/', views.room_manage_access, name='room_manage_access'),
    path('room-names/<int:room_id>/', views.room_names, name='room_names'),
    path('room-overall/<int:room_id>/', views.room_overall, name='room_overall'),
    path('manage-accounts/', views.manage_accounts, name='manage_accounts'),
    path('manage-devices/', views.manage_devices, name='manage_devices'),
]