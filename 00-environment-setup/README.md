# 00 - Préparation de l'environnement

## Présentation

Ce module prépare un environnement complet de laboratoire Kubernetes pour le **CKA Mastery Program**.

L'objectif est de construire un cluster Kubernetes en utilisant :

- Ubuntu Linux
- kubeadm
- containerd
- Calico CNI
- kubectl

Cet environnement sera utilisé tout au long du programme.

---

# Objectifs d'apprentissage

À la fin de ce module, vous serez capable de :

- Préparer des Nodes Linux pour Kubernetes
- Installer un container runtime
- Installer les composants Kubernetes
- Initialiser un cluster avec kubeadm
- Ajouter des Worker Nodes au cluster
- Valider la santé du cluster
- Diagnostiquer les problèmes d'installation

---

# Architecture du laboratoire

             Control Plane

          cka-control-plane

             192.168.56.10


                   |
                   |


    --------------------------------


          Worker Node 01

          cka-worker-01

          192.168.56.11



          Worker Node 02

          cka-worker-02

          192.168.56.12



---

# Prérequis


## Machine hôte

Configuration minimale :

- 4 CPU cores
- 16 Go RAM
- 50 Go de stockage


## Logiciels

Logiciels nécessaires :

- VirtualBox
- Vagrant
- Git

---

# Composants Kubernetes

Composants installés :

| Composant | Rôle |
|---|---|
| kube-apiserver | API Kubernetes |
| etcd | Base de données du cluster |
| kube-scheduler | Planification des Pods |
| controller-manager | Gestion des Controllers |
| kubelet | Agent Kubernetes exécuté sur chaque Node |
| containerd | Container Runtime |
| Calico | Plugin réseau Kubernetes |

---

# Résultat attendu

À la fin de ce module, le cluster Kubernetes doit être opérationnel.

Vérification :

```bash
kubectl get nodes
```

Résultat attendu :

NAME                  STATUS   ROLES           AGE
cka-control-plane     Ready    control-plane   10m
cka-worker-01         Ready    <none>          8m
cka-worker-02         Ready    <none>          8m



---

Petite amélioration que je te conseille pour ton repository : comme ce module est le **point d'entrée du programme**, je rajouterais ensuite une section :

```markdown
# Labs

| Lab | Sujet |
|---|---|
| LAB-000 | Prepare Linux Nodes |
| LAB-001 | Install containerd |
| LAB-002 | Install Kubernetes Components |
| LAB-003 | Initialize Control Plane |
| LAB-004 | Join Worker Nodes |
| LAB-005 | Validate Cluster |