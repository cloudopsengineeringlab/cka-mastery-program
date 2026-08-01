# LAB-003 - Explore Worker Node Components

## Objectif

Comprendre l'architecture d'un **Kubernetes Worker Node** et identifier les composants nécessaires à l'exécution des applications conteneurisées.

À la fin de ce lab, vous serez capable de :

- identifier les composants d'un Worker Node ;
- comprendre le rôle du kubelet ;
- comprendre le rôle du container runtime ;
- comprendre le rôle du kube-proxy ;
- vérifier l'état des composants d'un node.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- Les Worker Nodes doivent être disponibles.
- `kubectl` doit être configuré.

Vérifier les nodes du cluster :

```bash
kubectl get nodes
```

Résultat attendu :

```
NAME                  STATUS   ROLES           AGE
cka-control-plane     Ready    control-plane   xx
cka-worker-01         Ready    <none>          xx
cka-worker-02         Ready    <none>          xx
```

---

# Contexte

Votre équipe possède maintenant un cluster Kubernetes fonctionnel.

Le Control Plane est responsable de la gestion du cluster, mais l'exécution réelle des applications se fait sur les **Worker Nodes**.

Votre mission est d'inspecter un Worker Node et d'identifier les composants qui permettent à Kubernetes d'exécuter des Pods.

---

# Rappel : Kubernetes Worker Node

Un Worker Node est une machine qui exécute les workloads Kubernetes.

Les principaux composants sont :

| Composant | Rôle |
|---|---|
| kubelet | Agent Kubernetes exécuté sur chaque node |
| Container Runtime | Exécute les conteneurs |
| kube-proxy | Gère le réseau des Services Kubernetes |
| CNI Plugin | Fournit le réseau des Pods |

---

# Architecture simplifiée

```
                Control Plane

             kube-apiserver
                    |
                    |
              kubelet API
                    |
        ------------------------
        |                      |
   Worker Node 01        Worker Node 02


        kubelet
        containerd
        kube-proxy
        CNI
```

---

# Tasks

## Task 1 - Inspect Worker Nodes

Afficher les nodes du cluster :

```bash
kubectl get nodes
```

Afficher plus d'informations :

```bash
kubectl get nodes -o wide
```

Observez :

- l'adresse IP des nodes ;
- la version Kubernetes ;
- le rôle ;
- l'état Ready.

---

# Task 2 - Explore Worker Node details

Choisir un Worker Node :

```bash
kubectl describe node cka-worker-01
```

Analyser les sections suivantes :

## Conditions

Exemple :

```
Conditions:

Ready            True
MemoryPressure   False
DiskPressure     False
PIDPressure      False
```

Ces informations permettent de connaître la santé du node.

---

## Capacity

Afficher les ressources disponibles :

```
Capacity:

cpu
memory
pods
```

Ces ressources sont utilisées par le scheduler pour placer les Pods.

---

## Allocatable

La section Allocatable représente les ressources réellement disponibles pour les workloads.

---

# Task 3 - Understand kubelet

Le kubelet est l'agent Kubernetes installé sur chaque node.

Son rôle :

- communiquer avec le kube-apiserver ;
- recevoir les instructions ;
- créer les Pods ;
- surveiller l'état des conteneurs.


Sur un Worker Node, vérifier le service :

```bash
systemctl status kubelet
```

Résultat attendu :

```
Active: active (running)
```

---

# Task 4 - Verify Container Runtime

Kubernetes utilise un container runtime pour exécuter les conteneurs.

Dans notre environnement :

```
containerd
```

Vérifier :

```bash
systemctl status containerd
```

Résultat attendu :

```
Active: active (running)
```

Afficher la version :

```bash
containerd --version
```

---

# Task 5 - Explore kube-proxy

kube-proxy est responsable de la partie réseau des Services Kubernetes.

Il maintient les règles réseau permettant aux Services d'envoyer du trafic vers les Pods.


Identifier kube-proxy :

```bash
kubectl get pods -n kube-system | grep kube-proxy
```

Exemple :

```
kube-proxy-xxxxx   Running
```

---

Afficher les détails :

```bash
kubectl describe pod <kube-proxy-pod> -n kube-system
```

---

# Task 6 - Explore CNI Plugin

Le CNI (Container Network Interface) fournit le réseau des Pods.

Dans notre cluster :

```
Calico
```

Identifier les pods Calico :

```bash
kubectl get pods -n kube-system | grep calico
```

Résultat attendu :

```
calico-node-xxxxx    Running
```

---

# Validation

Votre lab est validé si vous êtes capable d'expliquer :

## Question 1

Quel composant communique avec le Control Plane et gère les Pods sur un node ?

Réponse :

```
kubelet
```

---

## Question 2

Quel composant exécute réellement les conteneurs ?

Réponse :

```
container runtime
```

Exemple :

```
containerd
```

---

## Question 3

Quel composant gère les règles réseau des Services Kubernetes ?

Réponse :

```
kube-proxy
```

---

## Question 4

Quel composant fournit le réseau des Pods ?

Réponse :

```
CNI Plugin
```

Exemple :

```
Calico
```

---

# Challenge CKA

Situation :

Un Pod reste bloqué en état :

```
Pending
```

Le scheduler indique que le Pod a été assigné à un Worker Node.

Questions :

Quels composants devez-vous vérifier en priorité ?

Indices :

- Le Pod doit être créé sur le node.
- Les conteneurs doivent démarrer.

Réponses attendues :

```
kubelet
container runtime
CNI
```

---

# Commandes utilisées

```bash
kubectl get nodes

kubectl get nodes -o wide

kubectl describe node

kubectl get pods -n kube-system

systemctl status kubelet

systemctl status containerd

containerd --version
```

---

# Summary

Dans ce lab, vous avez exploré l'architecture d'un Kubernetes Worker Node.

Vous savez maintenant :

- identifier les composants d'un node ;
- comprendre le rôle du kubelet ;
- comprendre le rôle du container runtime ;
- comprendre le fonctionnement de kube-proxy ;
- vérifier la santé d'un Worker Node.

Ces connaissances sont indispensables pour diagnostiquer les problèmes Kubernetes et réussir les scénarios de troubleshooting de la certification CKA.