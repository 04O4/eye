from django.db import models
from django.core.validators import MinValueValidator, MaxValueValidator
from django.utils import timezone


# class University(models.Model):
#     name = models.CharField(max_length=100, verbose_name="University name")
#     address = models.CharField(max_length=100, verbose_name="University address")

#     def __str__(self):
#         return self.name
class SensorDevice(models.Model):
    device_uuid = models.CharField(max_length=50, unique=True)
    key = models.IntegerField(null = True, blank=True, verbose_name="Device Key")
    last_seen = models.DateTimeField(default=timezone.now)


    def __str__(self):
        return self.device_uuid



class Room(models.Model):
    device_id = models.ForeignKey(SensorDevice, on_delete=models.CASCADE, related_name='Device_ID')
    room_number = models.CharField(max_length=10, verbose_name="Room number")
    floor = models.IntegerField(verbose_name="Floor")
    capacity = models.IntegerField(verbose_name="Max People Inside")
    description = models.CharField(verbose_name="Description of Room")

    def __str__(self):
        return self.room_number
    
class ens160(models.Model):
    tvoc=models.IntegerField(verbose_name="tvoc")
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
    dev_id = models.ForeignKey(SensorDevice,on_delete=models.CASCADE,related_name="Device_ID")
    timestamp = models.DateTimeField(default=timezone.now)
    ens160 = models.ForeignKey(ens160,on_delete=models.SET_NULL, null=True)
    gy906 = models.ForeignKey(gy906,on_delete=models.SET_NULL, null=True)
    sen22396 = models.ForeignKey(sen22396,on_delete=models.SET_NULL, null=True)
    dht11 = models.ForeignKey(dht11,on_delete=models.SET_NULL, null=True)










# class EnvironmentalMeasurement(models.Model):

#     sensor = models.ForeignKey(SensorDevice, on_delete=models.CASCADE, related_name='measurements')
#     timestamp = models.DateTimeField(default=timezone.now)

#     """Całkowite lotne związki organiczne"""
#     tvoc = models.IntegerField(null=True, blank=True, verbose_name="Total Volatile Organic Compounds",
#                                validators=[MinValueValidator(0), MaxValueValidator(65000)])

#     """Szcunkowy poziom dwutlenku węgla"""
#     eco2 = models.IntegerField(null=True, blank=True, verbose_name="Equivalent Carbon Dioxide",
#                                validators=[MinValueValidator(400), MaxValueValidator(65000)])

#     """Indeks jakości powietrza"""
#     aqi = models.IntegerField(null=True, blank=True, verbose_name="Air Quality Index",
#                               validators=[MinValueValidator(1), MaxValueValidator(5)])


#     temperature = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True,
#                                       validators=[MinValueValidator(-10), MaxValueValidator(60)],
#                                       verbose_name="Temperature")


#     humidity = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True,
#                                    validators=[MinValueValidator(0), MaxValueValidator(100)],
#                                    verbose_name="Humidity")


#     co2 = models.IntegerField(null=True, blank=True, verbose_name="C02 Level",
#                               validators=[MinValueValidator(400), MaxValueValidator(5000)])

#     class Meta:
#         ordering = ['-timestamp']
#         verbose_name_plural = "Enviromental measurement"

#     def __str__(self):
#         return f"{self.timestamp} - {self.sensor.device_id}"