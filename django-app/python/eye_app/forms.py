from django import forms
from django.contrib.auth import get_user_model
from django.contrib.auth.forms import UserCreationForm
from .models import  Access, Room

User = get_user_model()

class AccessForm(forms.ModelForm):
    class Meta:
        model = Access
        fields = ['room', 'user', 'has_read_access', 'has_read_write_access']
        widgets = {
            'room': forms.HiddenInput(),
            'user': forms.HiddenInput(),
        }

class AddAccessForm(forms.ModelForm):
    user = forms.ModelChoiceField(queryset=User.objects.none(), label="User")

    class Meta:
        model = Access
        fields = ['user', 'has_read_access', 'has_read_write_access']
        widgets = {
            'has_read_access': forms.Select(choices=((1, 'True'), (0, 'False'))),
            'has_read_write_access': forms.Select(choices=((1, 'True'), (0, 'False'))),
        }
        labels = {
            'user': 'Użytkownik',
            'has_read_access': 'Odczyt',
            'has_read_write_access': 'Odczyt i Edycja',
        }


    def __init__(self, *args, **kwargs):
        room = kwargs.pop('room', None)
        super().__init__(*args, **kwargs)
        if room:
            existing_users = Access.objects.filter(room=room).values_list('user', flat=True)
            self.fields['user'].queryset = User.objects.exclude(id__in=existing_users)
