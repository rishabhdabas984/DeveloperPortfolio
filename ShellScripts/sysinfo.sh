#!/bin/bash

# Author: Rishabh Dabas
# Script: System Information Report

echo "======================================"
echo "      SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Rishabh Dabas"
echo "Roll Number: 2601420035"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "--------------------------------------"

lscpu | grep "Model name"
lscpu | grep "^CPU(s):"

echo ""
echo "MEMORY INFORMATION"
echo "--------------------------------------"

free -h | awk 'NR==2 {print "Total Memory: " $2 "\nUsed Memory: " $3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "--------------------------------------"

ps aux --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"