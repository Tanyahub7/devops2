import requests
import json
import time
import csv

# Список сайтів для перевірки
ENDPOINTS = [
    "https://www.google.com",
    "https://www.github.com",
    "https://httpstat.us/404", # Цей має повернути помилку 404
]

results = []

print("🚀 Запуск перевірки API...")

for url in ENDPOINTS:
    start_time = time.time()
    status = "DOWN"
    code = 0
    error = ""

    try:
        r = requests.get(url, timeout=5)
        code = r.status_code
        if 200 <= code < 300:
            status = "UP"
        else:
            status = "ERR"
    except Exception as e:
        error = str(e)
    
    duration = round((time.time() - start_time) * 1000, 2)
    print(f"Checked: {url} | Status: {code} | Time: {duration}ms")
    
    results.append({
        "url": url,
        "status": status,
        "code": code,
        "time_ms": duration,
        "error": error
    })

# Збереження у JSON
with open("monitor_results.json", "w") as f:
    json.dump(results, f, indent=4)

print("✅ Результати записано у monitor_results.json")