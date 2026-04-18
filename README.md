# 🚀 Server Stats - Performance Monitoring Script

A simple yet powerful Bash script to monitor server performance metrics. This tool provides a quick overview of system resources, including CPU, memory, disk usage, and top processes.

## 🌟 Features

- **📊 CPU Usage:** Total CPU utilization.
- **💾 Memory Usage:** Total, used, free memory, and percentage used.
- **📀 Disk Usage:** Total, used, free disk space, and percentage used.
- **🔥 Top Processes:** View the top 5 processes consuming CPU and Memory.
- **🖥️ System Info:** OS version, system uptime, and load average.
- **👥 User Activity:** Currently logged-in users.
- **🚨 Security:** Recent failed login attempts.

## 🛠️ Prerequisites

- A Linux-based operating system.
- Basic tools like `top`, `free`, `df`, `ps`, `uptime`, and `who` (usually pre-installed).

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/your-username/server-stats.git
cd server-stats
```

### 2. Make the script executable
```bash
chmod +x server-stats.sh
```

### 3. Run the script
```bash
./server-stats.sh
```

## 📊 Sample Output

```text
================ SERVER PERFORMANCE STATS ================

🔹 Total CPU Usage:
CPU Used: 12.5%

🔹 Memory Usage:
Total: 8192 MB
Used: 2048 MB
Free: 6144 MB
Usage: 25.00%

🔹 Disk Usage:
Total: 100G
Used: 20G
Free: 80G
Usage: 20%

🔹 Top 5 Processes by CPU Usage:
  PID  PPID CMD                         %MEM %CPU
 1234  1111 /usr/bin/node server.js      2.5  15.2
 5678  1111 /usr/bin/python3 main.py     1.2   8.4
 ...

🔹 OS Version:
"Ubuntu 22.04.3 LTS"

🔹 Uptime:
up 2 days, 4 hours, 15 minutes

================ END OF REPORT ================
```

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request if you have ideas for improvements or new features.

## 📜 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---
*Created for the [roadmap.sh](https://roadmap.sh/projects/server-stats) Server Stats project.*
# ServerPerformanceStats
