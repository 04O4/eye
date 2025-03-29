from django.db import models
from django.core.validators import MinValueValidator, MaxValueValidator
from django.utils import timezone


class University(models.Model):
    name = models.CharField(max_length=100, verbose_name="University name")
    address = models.CharField(max_length=100, verbose_name="University address")

    def __str__(self):
        return self.name

class Classroom(models.Model):
    university = models.ForeignKey(University, on_delete=models.CASCADE, related_name="Classrooms")
    room_number = models.CharField(max_length=10, verbose_name="Classroom number")
    floor = models.IntegerField(verbose_name="Floor")
    capacity = models.IntegerField(verbose_name="Max People Inside")

    def __str__(self):
        return self.name

class SensorDevice(models.Model):
    SENSOR_TYPES = [
        ('ens160', 'ENS160 - Air Quality'),
        ('gy-906', 'GY-906 - Temperature'),
        ('sen-22396', 'SEN-22396 - Multiparameter'),
        ('dht11', 'DHT11 - Humidity and Temperature')
    ]

    classroom = models.ForeignKey(Classroom, on_delete=models.CASCADE, related_name='sensors')
    device_id = models.CharField(max_length=50, unique=True)
    sensor_type = models.CharField(max_length=20, choices=SENSOR_TYPES)
    last_calibration = models.DateField(null=True, blank=True)

    def __str__(self):
        return f"{self.sensor_type} - {self.device_id} - {self.last_calibration}"


class EnvironmentalMeasurement(models.Model):

    sensor = models.ForeignKey(SensorDevice, on_delete=models.CASCADE, related_name='measurements')
    timestamp = models.DateTimeField(default=timezone.now)

    """Całkowite lotne związki organiczne"""
    tvoc = models.IntegerField(null=True, blank=True, verbose_name="Total Volatile Organic Compounds",
                               validators=[MinValueValidator(0), MaxValueValidator(65000)])

    """Szcunkowy poziom dwutlenku węgla"""
    eco2 = models.IntegerField(null=True, blank=True, verbose_name="Equivalent Carbon Dioxide",
                               validators=[MinValueValidator(400), MaxValueValidator(65000)])

    """Indeks jakości powietrza"""
    aqi = models.IntegerField(null=True, blank=True, verbose_name="Air Quality Index",
                              validators=[MinValueValidator(1), MaxValueValidator(5)])


    temperature = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True,
                                      validators=[MinValueValidator(-10), MaxValueValidator(60)],
                                      verbose_name="Temperature")


    humidity = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True,
                                   validators=[MinValueValidator(0), MaxValueValidator(100)],
                                   verbose_name="Humidity")


    co2 = models.IntegerField(null=True, blank=True, verbose_name="C02 Level",
                              validators=[MinValueValidator(400), MaxValueValidator(5000)])

    class Meta:
        ordering = ['-timestamp']
        verbose_name_plural = "Enviromental measurement"

    def __str__(self):
        return f"{self.timestamp} - {self.sensor.device_id}"