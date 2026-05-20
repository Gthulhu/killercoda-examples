#!/usr/bin/env bash
set -euo pipefail

# Wait for kubectl to be ready.
until kubectl get nodes >/dev/null 2>&1; do
  sleep 2
done

# Pre-add helm repos to speed up the lab.
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts >/dev/null 2>&1 || true
helm repo add kedacore https://kedacore.github.io/charts >/dev/null 2>&1 || true
helm repo update >/dev/null 2>&1 || true

# Pre-pull Gthulhu chart source so the user doesn't wait on git clone later.
if [ ! -d /root/Gthulhu ]; then
  git clone --depth 1 https://github.com/Gthulhu/Gthulhu.git /root/Gthulhu >/dev/null 2>&1 || true
fi

echo "background.sh: done" >> /tmp/bg.log