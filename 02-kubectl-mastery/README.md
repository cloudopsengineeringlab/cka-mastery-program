# 02 - Maîtrise de kubectl

## Présentation

Ce module développe la maîtrise de `kubectl`, l'outil en ligne de commande utilisé pour administrer les clusters Kubernetes.

`kubectl` permet aux administrateurs Kubernetes d'interagir avec le **Kubernetes API Server** afin de créer, modifier, inspecter et supprimer des ressources Kubernetes.

Dans un environnement professionnel, la majorité des opérations Kubernetes quotidiennes sont réalisées avec `kubectl` :

- déploiement d'applications ;
- inspection des ressources ;
- analyse des problèmes ;
- modification de configurations ;
- maintenance du cluster.

La certification **Certified Kubernetes Administrator (CKA)** nécessite une excellente maîtrise de `kubectl`, car les tâches de l'examen sont principalement réalisées depuis un terminal Kubernetes.

L'objectif de ce module est de développer les automatismes nécessaires pour administrer rapidement et efficacement un cluster Kubernetes.

---

# Objectifs d'apprentissage

À la fin de ce module, vous serez capable de :

- Comprendre la structure d'une commande `kubectl`.
- Gérer les contextes Kubernetes et les fichiers kubeconfig.
- Naviguer efficacement dans un cluster Kubernetes.
- Utiliser les commandes principales de gestion des ressources.
- Créer des ressources Kubernetes avec des commandes impératives.
- Générer des manifests YAML rapidement.
- Lire et modifier des fichiers YAML Kubernetes.
- Inspecter l'état des ressources Kubernetes.
- Consulter les logs des applications.
- Exécuter des commandes dans des containers.
- Diagnostiquer des problèmes avec les outils kubectl.
- Utiliser les techniques de rapidité nécessaires pour l'examen CKA.

---

# Concepts abordés

Ce module couvre les compétences essentielles suivantes :

---

# 1. Fondamentaux kubectl

Comprendre le fonctionnement de kubectl :

- Structure d'une commande kubectl
- Communication avec le Kubernetes API Server
- Configuration kubeconfig
- Contextes Kubernetes
- Namespaces par défaut

Commandes :

```bash
kubectl config view

kubectl config get-contexts

kubectl config use-context
```

2. Gestion des ressources Kubernetes

Créer et manipuler les ressources :

Pods
Deployments
Services
Namespaces
ConfigMaps
Secrets

Commandes :

```bash
kubectl get

kubectl describe

kubectl explain

kubectl api-resources

kubectl api-versions
```

Formats de sortie :

```bash
-o wide

-o yaml

-o json
```

4. Manipulation YAML

Créer et gérer des manifests Kubernetes :

Génération YAML
Structure des manifests
Modification des ressources
Application de configurations

Techniques CKA :

```bash

kubectl create deployment nginx \
--image=nginx \
--dry-run=client \
-o yaml

```

5. Debugging Kubernetes

Diagnostiquer les problèmes :

Lecture des logs
Exécution de commandes dans les containers
Analyse des événements
Inspection des ressources

Commandes :

```bash

kubectl logs

kubectl exec

kubectl describe

kubectl get events

kubectl port-forward

```

6. Techniques CKA

Optimiser la rapidité pendant l'examen :

Resource shortcuts
Alias kubectl
Génération YAML rapide
Recherche avec labels
Utilisation efficace de la documentation intégrée

Exemples :

```bash
kubectl get pods

kubectl get po

kubectl get pods -A

kubectl get pods -o wide

```

Learning Path

02 - kubectl Mastery

|
|
├── LAB-011 - kubectl Command Fundamentals
|
├── LAB-012 - Resource Inspection
|
├── LAB-013 - Creating Resources with kubectl
|
├── LAB-014 - YAML Manifest Management
|
├── LAB-015 - kubectl Debugging Techniques
|
├── LAB-016 - kubectl CKA Speed Techniques
|
└── LAB-017 - kubectl Mastery Challenge


Philosophie des Labs

Chaque laboratoire suit une approche pratique :

LAB-XXX

├── Objectif
├── Scénario
├── Prérequis
├── Concepts
├── Tasks
├── Résultat attendu
├── Challenge CKA
└── Summary

Chaque lab est basé sur des situations proches d'un environnement Kubernetes réel.

Environnement

Les labs utilisent :

. Kubernetes Cluster installé avec kubeadm
. kubectl configuré
. Linux Terminal
. YAML manifests

Environnement recommandé :

Control Plane

Ubuntu 22.04
kubeadm
containerd

        |
        |

Worker Nodes



CKA Exam Focus

Ce module prépare directement aux tâches suivantes de l'examen CKA :

✅ Création rapide de ressources Kubernetes
✅ Inspection des workloads
✅ Analyse des erreurs
✅ Modification de manifests YAML
✅ Utilisation efficace du terminal Kubernetes
✅ Diagnostic d'incidents

Compétences acquises

À la fin du module, vous serez capable de :

✅ Administrer un cluster Kubernetes efficacement avec kubectl
✅ Créer rapidement des ressources Kubernetes
✅ Générer et modifier des manifests YAML
✅ Inspecter et comprendre l'état du cluster
✅ Diagnostiquer les problèmes applicatifs
✅ Être plus rapide et autonome pendant l'examen CKA

Prochain module

Après ce module :

Module 03 - Gestion des Workloads Kubernetes

Vous apprendrez à gérer les objets Kubernetes responsables de l'exécution des applications :

Pods
ReplicaSets
Deployments
DaemonSets
StatefulSets
Jobs
CronJobs