#!/bin/bash
set -e

apt-get update -yq
apt-get install -yq git python3-pip

git clone https://github.com/aezakmi683/azure_task_12_deploy_app_with_vm_extention.git /opt/azure_task_12

mkdir -p /app
cp -r /opt/azure_task_12/app/. /app/

mv /app/todoapp.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now todoapp
