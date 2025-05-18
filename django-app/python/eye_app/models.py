from django.db import models
from django.core.validators import MinValueValidator, MaxValueValidator
from django.utils import timezone
from django.conf import settings


class SensorDevice(models.Model):
    device_uuid = models.CharField(max_length=50, unique=True)
    ip = models.CharField(max_length=50, unique=True)
    key = models.IntegerField(null=True, blank=True, verbose_name="Device Key")
    last_seen = models.DateTimeField(default=timezone.now)

    def __str__(self):
        return self.device_uuid


class Room(models.Model):
    device_id = models.ForeignKey(SensorDevice, on_delete=models.CASCADE, related_name='Device_ID')
    room_number = models.CharField(max_length=10, verbose_name="Room number")
    floor = models.IntegerField(verbose_name="Floor")
    capacity = models.IntegerField(verbose_name="Max People Inside")
    description = models.CharField(max_length=100, verbose_name="Description of Room")

    def __str__(self):
        return self.room_number


class ens160(models.Model):
    tvoc = models.IntegerField(verbose_name="tvoc")
    eco2 = models.IntegerField(verbose_name="eco2")
    aqi = models.IntegerField(verbose_name="aqi")


class gy906(models.Model):
    temperature = models.IntegerField(verbose_name="temperature")


class sen22396(models.Model):
    co2 = models.IntegerField(verbose_name="co2")
    humidity = models.IntegerField(verbose_name="humidity")
    temperature = models.IntegerField(verbose_name="temperature")


class dht11(models.Model):
    humidity = models.IntegerField(verbose_name="humidity")
    temperature = models.IntegerField(verbose_name="temperature")


class Measurement(models.Model):
    dev_id = models.ForeignKey(SensorDevice, on_delete=models.CASCADE, related_name="Dev_ID")
    timestamp = models.DateTimeField(default=timezone.now)
    ens160 = models.ForeignKey(ens160, on_delete=models.SET_NULL, null=True)
    gy906 = models.ForeignKey(gy906, on_delete=models.SET_NULL, null=True)
    sen22396 = models.ForeignKey(sen22396, on_delete=models.SET_NULL, null=True)
    dht11 = models.ForeignKey(dht11, on_delete=models.SET_NULL, null=True)

class ParameterRange(models.Model):
    PARAMETER_CHOICES = [
        ('temperature', 'Temperature'),
        ('humidity', 'Humidity'),
    ]

    QUALITY_CHOICES = [
        ('bad', 'Zły'),
        ('medium', 'Średni'),
        ('good', 'Dobry'),
    ]

    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    parameter = models.CharField(max_length=20, choices=PARAMETER_CHOICES)
    quality = models.CharField(max_length=10, choices=QUALITY_CHOICES)
    min_value = models.FloatField(null=True, blank=True)
    max_value = models.FloatField(null=True, blank=True)

    class Meta:
        unique_together = ('room', 'parameter', 'quality')

class ParameterVisibility(models.Model):
    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    parameter = models.CharField(max_length=50)
    visible = models.BooleanField(default=True)

    class Meta:
        unique_together = ('room', 'parameter')

class Access(models.Model):
    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE)
    has_read_access = models.BooleanField(default=False)
    has_read_write_access = models.BooleanField(default=False)

    def __str__(self):
        return f"Access for {self.user} to {self.room}"

class RoomQualities(models.Model):
    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    bad_temp_otocz = models.FloatField()
    mid_temp_otocz = models.FloatField()
    good_temp_otocz = models.FloatField()

    bad_temp_zbliz = models.FloatField()
    mid_temp_zbliz = models.FloatField()
    good_temp_zbliz = models.FloatField()

    bad_wiglotnosc = models.FloatField()
    mid_wiglotnosc = models.FloatField()
    good_wiglotnosc = models.FloatField()

    bad_co2 = models.FloatField()
    mid_co2 = models.FloatField()
    good_co2 = models.FloatField()

    bad_tvoc = models.FloatField()
    mid_tvoc = models.FloatField()
    good_tvoc = models.FloatField()

    bad_eco2 = models.FloatField()
    mid_eco2 = models.FloatField()
    good_eco2 = models.FloatField()

    bad_aqi = models.FloatField()
    mid_aqi = models.FloatField()
    good_aqi = models.FloatField()

class RoomActions(models.Model):
    room = models.ForeignKey(Room, on_delete=models.CASCADE)
    type = models.CharField(max_length=100)
    min = models.FloatField()
    max = models.FloatField()
    url = models.URLField()
    port = models.PositiveIntegerField()
