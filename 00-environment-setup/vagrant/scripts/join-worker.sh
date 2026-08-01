#!/bin/bash

set -e


echo "======================================"
echo " Joining Kubernetes Worker Node"
echo "======================================"


if [ ! -f /tmp/join-command.sh ]; then

    echo "ERROR: Join command not found."

    echo "Please copy /tmp/join-command.sh from control plane."

    exit 1

fi


echo "======================================"
echo " Executing kubeadm join"
echo "======================================"


sudo bash /tmp/join-command.sh


echo "======================================"
echo " Worker node successfully joined"
echo "======================================"