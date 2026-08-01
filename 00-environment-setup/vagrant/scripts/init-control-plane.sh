#!/bin/bash

set -e

echo "======================================"
echo " Initializing Kubernetes Control Plane"
echo "======================================"


CONTROL_PLANE_IP="192.168.56.10"
POD_NETWORK_CIDR="192.168.0.0/16"


echo "======================================"
echo " Running kubeadm init"
echo "======================================"


sudo kubeadm init \
--apiserver-advertise-address=${CONTROL_PLANE_IP} \
--pod-network-cidr=${POD_NETWORK_CIDR}



echo "======================================"
echo " Configuring kubectl"
echo "======================================"


mkdir -p $HOME/.kube


sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config


sudo chown $(id -u):$(id -g) \
$HOME/.kube/config



echo "======================================"
echo " Installing Calico CNI"
echo "======================================"


kubectl apply -f \
https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml



echo "======================================"
echo " Generating worker join command"
echo "======================================"


kubeadm token create \
--print-join-command



echo "======================================"
echo " Control Plane initialization completed"
echo "======================================"


echo "======================================"
echo " Cluster status"
echo "======================================"

kubectl get nodes

kubectl get pods -A