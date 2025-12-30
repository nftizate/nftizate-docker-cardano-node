#!/bin/bash

echo "=== Estado térmico CPU + Cardano Node ==="
echo

############################
# 1) TEMPERATURAS CPU
############################
temps=$(sensors | awk '/Core [0-9]+:/ {gsub(/[+°C]/,"",$3); print $3}')

if [ -z "$temps" ]; then
  echo "ERROR: no se pudieron leer temperaturas CPU"
  exit 1
fi

sum=0
count=0
min=1000
max=0

for t in $temps; do
  sum=$(echo "$sum + $t" | bc)
  ((count++))
  (( $(echo "$t < $min" | bc -l) )) && min=$t
  (( $(echo "$t > $max" | bc -l) )) && max=$t
done

avg=$(echo "scale=1; $sum / $count" | bc)

if (( $(echo "$avg < 70" | bc -l) )); then
  status="OK"
elif (( $(echo "$avg < 80" | bc -l) )); then
  status="WARN"
else
  status="HOT"
fi

echo "CPU cores : $count"
echo "Temp media: ${avg}°C"
echo "Temp min  : ${min}°C"
echo "Temp max  : ${max}°C"
echo "Estado    : $status"
echo

############################
# 2) SELECCIÓN DE RED
############################
echo "Selecciona red Cardano:"
echo "  1) mainnet"
echo "  2) testnet"
read -rp "Opción [1/2]: " net

echo
echo "=== Cardano node tip ==="

case "$net" in
  1|mainnet)
    docker exec -it cardano-node-mainnet \
      cardano-cli query tip --mainnet
    ;;
  2|testnet)
    docker exec -it cardano-node-testnet \
      cardano-cli query tip --testnet-magic 1
    ;;
  *)
    echo "ERROR: opción no válida"
    exit 1
    ;;
esac
