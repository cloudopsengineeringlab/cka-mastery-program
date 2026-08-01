# 🚀 CKA Mastery Program

> Maîtrisez Kubernetes. Réussissez la CKA. Développez vos compétences Cloud Native.

Un programme complet de préparation pratique à la certification **Certified Kubernetes Administrator (CKA)**.

Ce repository propose des labs Kubernetes, des scénarios de troubleshooting, des exercices d'administration de clusters et des pratiques DevOps proches des environnements professionnels afin d'aider les ingénieurs à développer de solides compétences en administration Kubernetes.

---

# 🎯 Objectif

L'objectif de ce projet est de fournir un parcours d'apprentissage pratique et structuré destiné aux :

- Administrateurs Kubernetes
- Ingénieurs DevOps
- Ingénieurs Cloud
- Administrateurs systèmes
- Ingénieurs préparant la certification CKA

Le programme met l'accent sur les opérations Kubernetes réelles plutôt que sur des concepts uniquement théoriques.

---

# 🏗️ Parcours d'apprentissage

CKA Mastery Program

00 - Préparation de l'environnement
|
01 - Fondamentaux Kubernetes
|
02 - Maîtrise de kubectl
|
03 - Gestion des Workloads
|
04 - Scheduling Kubernetes
|
05 - Réseau Kubernetes
|
06 - Stockage Kubernetes
|
07 - Sécurité Kubernetes
|
08 - Administration de cluster
|
09 - Troubleshooting Kubernetes
|
10 - Examens blancs


---

# 📚 Modules

## 00 - Préparation de l'environnement

Construire un environnement laboratoire Kubernetes complet :

- Machines virtuelles avec Vagrant
- Installation d'un cluster avec kubeadm
- Runtime containerd
- Configuration CNI
- Configuration de kubectl


---

## 01 - Fondamentaux Kubernetes

Comprendre l'architecture Kubernetes :

- Composants du Control Plane
- Worker Nodes
- API Server
- Scheduler
- Controller Manager
- etcd
- kubelet
- Container Runtime


---

## 02 - Maîtrise de kubectl

Devenir efficace avec kubectl :

- Gestion des ressources Kubernetes
- Génération de fichiers YAML
- Inspection des ressources
- Consultation des logs
- Debugging
- Commandes de troubleshooting


---

## 03 - Gestion des Workloads

Gérer les workloads Kubernetes :

- Pods
- ReplicaSets
- Deployments
- DaemonSets
- StatefulSets
- Jobs
- CronJobs


---

## 04 - Scheduling Kubernetes

Maîtriser la planification des workloads :

- Labels et Selectors
- Node Selectors
- Node Affinity
- Pod Affinity
- Taints et Tolerations
- Priority Classes


---

## 05 - Réseau Kubernetes

Comprendre le réseau Kubernetes :

- Services
- ClusterIP
- NodePort
- LoadBalancer
- DNS
- CoreDNS
- Ingress
- NetworkPolicies


---

## 06 - Stockage Kubernetes

Gérer le stockage Kubernetes :

- Volumes
- Persistent Volumes (PV)
- Persistent Volume Claims (PVC)
- Storage Classes


---

## 07 - Sécurité Kubernetes

Sécuriser les clusters Kubernetes :

- Authentification
- Autorisation
- RBAC
- Service Accounts
- Security Contexts


---

## 08 - Administration de cluster

Administrer des clusters Kubernetes :

- kubeadm
- Sauvegarde et restauration d'etcd
- Mise à niveau du cluster
- Certificats
- Maintenance des Nodes


---

## 09 - Troubleshooting Kubernetes

Développer les compétences de diagnostic Kubernetes :

- Problèmes applicatifs
- Échecs de Pods
- Problèmes Nodes
- Problèmes réseau
- Problèmes de stockage


---

## 10 - Examens blancs

S'entraîner avec des scénarios réalistes :

- Exercices chronométrés
- Challenges de troubleshooting
- Simulations complètes de l'examen CKA

---

# 🧪 Philosophie des Labs

Chaque laboratoire suit une approche pratique :
LAB-XXX

├── Objectif
├── Scénario
├── Prérequis
├── Tâches
├── Résultat attendu
├── Indications
└── Solution



Exemple :

LAB-001

Créer un Kubernetes Pod.

Objectif :
Créer un Pod nginx dans un namespace dédié.

Compétences :

kubectl
namespaces
pods

Temps cible :
2 minutes


---

# 🖥️ Environnement de laboratoire

Environnement recommandé :
             Control Plane

               Ubuntu 22.04
               kubeadm
               containerd

                    |
                    |

          Worker Node 01

                    |

          Worker Node 02


---

## Ressources minimales

- CPU : 4 cœurs
- RAM : 16 Go
- Disque : 50 Go

---

# 🛠️ Technologies

- Kubernetes
- kubeadm
- kubectl
- containerd
- Linux
- YAML
- Helm
- Git
- Pratiques DevOps

---

# 👨‍💻 Auteur

**Sigmund Mayitoukou**

Senior DevOps & DevSecOps Engineer

CloudOps Engineering Lab

---

# ⭐ État du projet

🚧 Projet actuellement en développement actif.

De nouveaux labs Kubernetes, scénarios et exercices seront ajoutés régulièrement.

---

# 📌 Avertissement

Ce projet est une ressource d'apprentissage indépendante créée pour aider les ingénieurs à développer leurs compétences en administration Kubernetes.

Ce projet n'est pas affilié à la **Cloud Native Computing Foundation (CNCF)** ni à la **Linux Foundation**.