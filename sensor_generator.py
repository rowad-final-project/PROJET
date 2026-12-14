import random
from datetime import datetime

def generate_sensor_data():

    data = {
        "timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "sensor_id": "SS01",
        "temperature": random.randint(10, 50),
        "humidity": random.randint(10, 100)
    }

    return data

                                                
