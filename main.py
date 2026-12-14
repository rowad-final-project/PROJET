
import csv
import time
import os

from sensor_generator import generate_sensor_data

# Create CSV file in the same folder as main.py
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
CSV_FILE = os.path.join(BASE_DIR, "sensor_data.csv")

FIELDNAMES = [
    "timestamp",
    "sensor_id",
    "temperature",
    "humidity"
]

# Create CSV file automatically if it does not exist
if not os.path.exists(CSV_FILE):
    with open(CSV_FILE, "w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=FIELDNAMES)
        writer.writeheader()

    print("CSV file created successfully!")

print("CSV Location:", CSV_FILE)
print("Sensor is running...\n")

while True:
    try:
        # Generate sensor data
        data = generate_sensor_data()

        # Save data to CSV
        with open(CSV_FILE, "a", newline="", encoding="utf-8") as file:
            writer = csv.DictWriter(file, fieldnames=FIELDNAMES)
            writer.writerow(data)

        # Confirmation message
        print("Generated:", data)
        print("SUCCESS: Data saved to CSV!")
        print("")

        time.sleep(5)

    except KeyboardInterrupt:
        print("\nSensor stopped.")
        break

    except Exception as error:
        print("ERROR:", error)
        time.sleep(5)




