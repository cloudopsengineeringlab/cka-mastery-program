# LAB-001 - Explore Kubernetes Cluster Architecture

## Objective

Understand the architecture of a Kubernetes cluster and identify its main components.

---

## Prerequisites

- Environment Setup completed
- Kubernetes cluster running
- kubectl configured

---

## Scenario

You have just joined a new DevOps team.

Before deploying applications, you need to understand how the Kubernetes cluster is organized.

Your task is to inspect the cluster and identify its main components.

---

## Tasks

### Task 1

Display all cluster nodes.

```bash
kubectl get nodes
```

---

### Task 2

Display detailed information about the control plane.

```bash
kubectl describe node cka-control-plane
```

---

### Task 3

Display all namespaces.

```bash
kubectl get ns
```

---

### Task 4

Display every running pod.

```bash
kubectl get pods -A
```

---

### Task 5

Identify the Control Plane Pods.

Questions:

- Which pod is responsible for scheduling?
- Which pod stores cluster data?
- Which pod exposes the Kubernetes API?

---

## Validation

Your cluster should contain:

- 1 Control Plane
- 2 Worker Nodes

The kube-system namespace should contain:

- kube-apiserver
- kube-controller-manager
- kube-scheduler
- etcd
- CoreDNS
- Calico

---

## Expected Result

You should understand:

- Cluster Architecture
- Control Plane
- Worker Nodes
- System Pods
- Namespaces

---

## Key Commands

```bash
kubectl get nodes

kubectl get pods -A

kubectl get ns

kubectl describe node
```

---

## Challenge

Can you identify:

- Which node hosts the API Server?
- Which component stores the cluster state?
- Which component assigns Pods to Nodes?

---

## Summary

In this lab, you explored the Kubernetes cluster architecture and identified the main components of a running cluster.