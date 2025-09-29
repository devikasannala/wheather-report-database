DROP DATABASE yourdatabase;
CREATE DATABASE yourdatabase;

CREATE DATABASE yourdatabase;
USE yourdatabase;
CREATE TABLE weather_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(100),
    temp FLOAT,
    pressure INT,
    humidity INT,
    date_time DATETIME
);
from datetime import datetime
# Weather API setup
API_KEY = 'YOUR_API_KEY'  # Replace with your actual API key
BASE_URL = "http://api.openweathermap.org/data/2.5/weather"
# MySQL database setup
db = pymysql.connect(
    host="localhost",
    user="root",
    password="yourpassword",
    db="yourdatabase",
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)
def fetch_city_temperature(city_name):
    url = f"{BASE_URL}?q={city_name}&appid={API_KEY}&units=metric"
    response = requests.get(url)
    data = response.json()
    if data['cod'] != 200:
        return None
  # Extract temperature and other details
    temperature = data['main']['temp']
    pressure = data['main']['pressure']
    humidity = data['main']['humidity']
    return temperature, pressure, humidity
def store_temperature_record(city_name, temperature, pressure, humidity):
    now = datetime.now()
    date_time = now.strftime('%Y-%m-%d %H:%M:%S')
    cursor = db.cursor()
    sql = """INSERT INTO weather_data (city_name, temp, pressure, humidity, date_time) 
             VALUES (%s, %s, %s, %s, %s)"""
    val = (city_name, temperature, pressure, humidity, date_time)
    cursor.execute(sql, val)
    db.commit()
    print(f"{cursor.rowcount} record inserted.")

def main():
    city_name = input("Enter city name: ")
    result = fetch_city_temperature(city_name)
    if result:
        temperature, pressure, humidity = result
        store_temperature_record(city_name, temperature, pressure, humidity)
        print(f"Recorded temperature: {temperature}°C, Pressure: {pressure}, Humidity: {humidity}%")
    else:
        print("City not found or API error.")

if __name__ == "__main__":
    main()
