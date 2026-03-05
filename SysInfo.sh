#!/bin/bash

# Get the hostname
hostname=$(hostname)

# Get the operating system
os=$(uname -s)

# Get the kernel version
kernel_version=$(uname -r)

# Get the CPU architecture
cpu_arch=$(uname -m)

# Display the system information
echo "Hostname: $hostname"
echo "Operating System: $os"
echo "Kernel Version: $kernel_version"
echo "CPU Architecture: $cpu_arch"
