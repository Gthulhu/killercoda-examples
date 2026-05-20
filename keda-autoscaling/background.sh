#!/usr/bin/env bash
set -euo pipefail

until kubectl get nodes >/dev/null 2>&1; do
  sleep 2
done

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts >/dev/null 2>&1 || true
helm repo add kedacore https://kedacore.github.io/charts >/dev/null 2>&1 || true
helm repo update >/dev/null 2>&1 || true

if [ ! -d /root/Gthulhu ]; then
  git clone --depth 1 https://github.com/Gthulhu/Gthulhu.git /root/Gthulhu >/dev/null 2>&1 || true
fi

echo "background.sh: done" >> /tmp/bg.log