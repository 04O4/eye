from django.urls import path
from . import views
from django.contrib.auth import views as v

urlpatterns = [
    path('', views.main, name='main'),
    path('room-actions/', views.room_actions, name='room_actions'),
    path('room-advanced/', views.room_advanced, name='room_advanced'),
    path('room-details/', views.room_details, name='room_details'),
    path('room-device/', views.room_device, name='room_device'),
    path('room-edit/', views.room_edit, name='room_edit'), #unused
    path('room-manage-access/', views.room_manage_access, name='room_manage_access'),
    path('room-names/', views.room_names, name='room_names'),
    path('room-overall/', views.room_overall, name='room_overall'),
    path('manage-accounts/', views.manage_accounts, name='manage_accounts'),
    path('manage-devices/', views.manage_devices, name='manage_devices'),
]