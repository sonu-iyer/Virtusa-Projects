# OpsBot – Log Automator

## Project Overview
OpsBot is a Python script that automates log file analysis. It detects security-related events by filtering important log entries.

## Features
- Reads server log file
- Detects:
  - ERROR
  - CRITICAL
  - FAILED LOGIN
- Counts frequency of each error type
- Generates a security alert report
- Displays file size

## Concepts Used
- File handling
- Dictionaries
- String matching
- OS module
- Automation scripting

## Input and Output

Input:
- server.log (auto-generated if not present)

Output:
- security_alert_<date>.txt
- Console summary report

## How It Works

1. Reads the log file line by line
2. Filters important error messages
3. Stores them in a list
4. Counts occurrences using a dictionary
5. Writes filtered logs to a new file
6. Displays file size

## How to Run

Using Terminal:
python opsbot.py

## Tools Used
- Python 3.x

## Outcome
- Automated log monitoring
- Faster detection of security issues
- Reduced manual effort
