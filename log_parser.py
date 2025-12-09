import re
import argparse
from collections import Counter

# Налаштування аргументів командного рядка
parser = argparse.ArgumentParser(description="Log Parser")
parser.add_argument("logfile", nargs="?", default="access.log", help="Шлях до лог-файлу")
args = parser.parse_args()

def analyze_logs(filename):
    print(f"Аналіз файлу: {filename}...")
    
    ips = []
    statuses = []
    
    try:
        with open(filename, "r") as f:
            for line in f:
                # Простий пошук IP та статус коду
                ip_match = re.search(r'(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})', line)
                status_match = re.search(r'HTTP/\d\.\d" (\d{3})', line)
                
                if ip_match: ips.append(ip_match.group(1))
                if status_match: statuses.append(status_match.group(1))
    except FileNotFoundError:
        print("❌ Файл не знайдено!")
        return

    # Підрахунок
    top_ips = Counter(ips).most_common(3)
    status_counts = Counter(statuses)

    # Генерація HTML
    html_content = f"""
    <html>
    <head><title>Log Report</title></head>
    <body>
        <h1>Log Analysis Report</h1>
        <h2>Top IPs</h2>
        <ul>{''.join(f'<li>{ip}: {count}</li>' for ip, count in top_ips)}</ul>
        <h2>Status Codes</h2>
        <ul>{''.join(f'<li>{code}: {count}</li>' for code, count in status_counts.items())}</ul>
    </body>
    </html>
    """

    with open("report.html", "w") as f:
        f.write(html_content)
    
    print("✅ Звіт збережено у report.html")

if __name__ == "__main__":
    analyze_logs(args.logfile)