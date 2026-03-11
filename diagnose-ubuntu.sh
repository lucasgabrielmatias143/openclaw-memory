#!/bin/bash
# diagnose-ubuntu.sh — diagnóstico rápido para lentidão/travamento
# Executado em: $(date)

echo "🔍 Diagnóstico Ubuntu - $(date)"
echo "====================================="

echo "[1/5] Uso de CPU/Memória (top 10 processos):"
top -b -n1 | head -20
echo

echo "[2/5] Unidades systemd com falha:"
systemctl list-units --failed --no-pager
echo

echo "[3/5] Últimos erros do kernel (dmesg):"
dmesg -T | tail -15
echo

echo "[4/5] Temperatura e I/O (se disponível):"
if command -v sensors &>/dev/null; then
  sensors
else
  echo "sensors não instalado (tente: sudo apt install lm-sensors)"
fi
echo
if command -v iostat &>/dev/null; then
  iostat -x 1 2 | grep -A 5 'avg-cpu'
else
  echo "iostat não instalado (tente: sudo apt install sysstat)"
fi
echo

echo "[5/5] Status do OpenClaw Gateway:"
if curl -s --connect-timeout 3 http://localhost:3000/health >/dev/null 2>&1; then
  echo "✅ OpenClaw gateway está respondendo"
else
  echo "❌ OpenClaw gateway offline ou lento"
fi
echo

echo "✅ Diagnóstico concluído."