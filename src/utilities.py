"""
Utility Functions
Healthcare Medallion Project
"""

from datetime import datetime


def current_time():
    return datetime.now().strftime("%Y-%m-%d %H:%M:%S")


def print_header(title):
    print("=" * 60)
    print(title)
    print("=" * 60)


def success(message):
    print(f"[SUCCESS] {message}")


def warning(message):
    print(f"[WARNING] {message}")


def error(message):
    print(f"[ERROR] {message}")