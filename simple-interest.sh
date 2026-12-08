#!/usr/bin/env bash

read -rp "Enter principal amount: " principal
read -rp "Enter rate of interest (per year): " rate
read -rp "Enter time period (in years): " time

interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
total=$(echo "scale=2; $principal + $interest" | bc)

echo "Simple Interest: $interest"
echo "Total Amount: $total"
