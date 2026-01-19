#!/bin/bash

# CPU usage
cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
cpu_text=" $cpu%"

# RAM usage
ram=$(free -m | awk 'NR==2{printf "%d%%", $3*100/$2 }')
ram_text=" $ram"

# GPU usage (NVIDIA)
gpu=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null)
if [ -z "$gpu" ]; then gpu_text=" N/A"; else gpu_text=" $gpu%"; fi

echo "$cpu_text | $ram_text | $gpu_text"

