import os
from datetime import datetime

log_file = "server.log"

# Sample log file creation (if not exists)
if not os.path.exists(log_file):
    with open(log_file, "w") as f:
        f.write("""INFO User logged in
ERROR Database connection failed
CRITICAL Server crash
FAILED LOGIN attempt
INFO Page loaded
ERROR Timeout occurred
""")

# Dictionary to count errors
error_count = {"ERROR": 0, "CRITICAL": 0, "FAILED LOGIN": 0}

filtered_lines = []

# Read file
with open(log_file, "r") as f:
    for line in f:
        if "ERROR" in line:
            error_count["ERROR"] += 1
            filtered_lines.append(line)
        elif "CRITICAL" in line:
            error_count["CRITICAL"] += 1
            filtered_lines.append(line)
        elif "FAILED LOGIN" in line:
            error_count["FAILED LOGIN"] += 1
            filtered_lines.append(line)

# Create output file
date_str = datetime.now().strftime("%Y-%m-%d")
output_file = f"security_alert_{date_str}.txt"

with open(output_file, "w") as f:
    f.writelines(filtered_lines)

# Print results
print("\n--- Security Report ---")
for key, value in error_count.items():
    print(f"{key}: {value}")

# File size
size = os.path.getsize(output_file)
print(f"\nAlert file created: {output_file}")
print(f"File size: {size} bytes")