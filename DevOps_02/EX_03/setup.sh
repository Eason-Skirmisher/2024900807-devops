#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y git tree htop shellcheck

mkdir -p ~/devops/logs ~/devops/scripts

line="alias dv='cd ~/devops'"
grep -qxF "$line" ~/.bashrc || echo "$line" >> ~/.bashrc