#!/bin/bash

echo "================ SERVER PERFORMANCE STATS ================"
echo ""

# 🧠 CPU Usage
echo "🔹 Total CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Used: " 100 - $8 "%"}'
echo ""

# 💾 Memory Usage
echo "🔹 Memory Usage:"
free -m | awk 'NR==2{
    total=$2; used=$3; free=$4;
    printf "Total: %s MB\nUsed: %s MB\nFree: %s MB\nUsage: %.2f%%\n", total, used, free, used*100/total
}'
echo ""

# 📀 Disk Usage
echo "🔹 Disk Usage:"
df -h / | awk 'NR==2{
    printf "Total: %s\nUsed: %s\nFree: %s\nUsage: %s\n", $2, $3, $4, $5
}'
echo ""

# 🔥 Top 5 Processes by CPU
echo "🔹 Top 5 Processes by CPU Usage:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
echo ""

# 🧠 Top 5 Processes by Memory
echo "🔹 Top 5 Processes by Memory Usage:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6
echo ""

# ================== STRETCH GOALS ==================

# 🖥️ OS Version
echo "🔹 OS Version:"
cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2
echo ""

# ⏱️ Uptime
echo "🔹 Uptime:"
uptime -p
echo ""

# 📊 Load Average
echo "🔹 Load Average:"
uptime | awk -F'load average:' '{ print $2 }'
echo ""

# 👥 Logged in users
echo "🔹 Logged in Users:"
who
echo ""

# 🚨 Failed Login Attempts (last 5)
echo "🔹 Failed Login Attempts (last 5):"
grep "Failed password" /var/log/auth.log 2>/dev/null | tail -n 5
echo ""

echo "================ END OF REPORT ================"