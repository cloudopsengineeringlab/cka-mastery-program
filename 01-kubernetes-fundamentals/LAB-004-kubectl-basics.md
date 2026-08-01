# LAB-004 - Explore Kubernetes Namespaces

## Objectif

Comprendre le rôle des **Kubernetes Namespaces** et apprendre à les utiliser pour organiser les ressources d'un cluster.

À la fin de ce lab, vous serez capable de :

- lister les namespaces existants ;
- comprendre l'utilité des namespaces ;
- créer et supprimer un namespace ;
- déployer des ressources dans un namespace spécifique ;
- utiliser `kubectl` avec l'option `-n`.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.

Vérifier le cluster :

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

Votre équipe utilise un cluster Kubernetes partagé par plusieurs applications.

Afin d'éviter que toutes les ressources soient mélangées, vous devez organiser le cluster avec des **Namespaces**.

Votre mission est d'explorer les namespaces existants et de créer un espace dédié pour une nouvelle application.

---

# Rappel : Kubernetes Namespace

Un Namespace permet de créer une séparation logique dans un cluster Kubernetes.

Il permet d'organiser :

- Pods ;
- Deployments ;
- Services ;
- ConfigMaps ;
- Secrets ;
- autres ressources Kubernetes.

Exemple :

```
Cluster Kubernetes

├── namespace: development
│       ├── Pods
│       ├── Services
│       └── Deployments
│
├── namespace: production
│       ├── Pods
│       ├── Services
│       └── Deployments
│
└── namespace: kube-system
        ├── CoreDNS
        ├── Calico
        └── Kubernetes components
```

---

# Namespaces par défaut

Après installation d'un cluster Kubernetes, plusieurs namespaces existent déjà.

Les principaux sont :

| Namespace | Utilisation |
|---|---|
| default | Namespace utilisé par défaut |
| kube-system | Composants internes Kubernetes |
| kube-public | Ressources publiques accessibles |
| kube-node-lease | Gestion des heartbeat des nodes |

---

# Tasks

## Task 1 - List namespaces

Afficher tous les namespaces :

```bash
kubectl get namespaces
```

ou :

```bash
kubectl get ns
```

Résultat attendu :

```
NAME              STATUS
default           Active
kube-system       Active
kube-public       Active
kube-node-lease   Active
```

---

# Task 2 - Explore kube-system namespace

Afficher les ressources du namespace système :

```bash
kubectl get pods -n kube-system
```

Observer :

- kube-apiserver ;
- kube-scheduler ;
- CoreDNS ;
- Calico ;
- kube-proxy.

---

# Task 3 - Create a namespace

Créer un namespace pour une application de test :

```bash
kubectl create namespace development
```

Vérifier :

```bash
kubectl get ns
```

Résultat attendu :

```
development     Active
```

---

# Task 4 - Deploy a Pod in a namespace

Créer un Pod nginx dans le namespace `development`.

```bash
kubectl run nginx \
--image=nginx \
--namespace=development
```

Vérifier :

```bash
kubectl get pods -n development
```

Résultat attendu :

```
NAME    READY   STATUS
nginx   1/1     Running
```

---

# Task 5 - Compare namespaces

Afficher les Pods du namespace par défaut :

```bash
kubectl get pods
```

Puis :

```bash
kubectl get pods -n development
```

Question :

Pourquoi le Pod nginx n'apparaît-il pas dans la première commande ?

---

# Task 6 - Set default namespace for kubectl

Par défaut :

```bash
kubectl get pods
```

utilise :

```
namespace/default
```

Changer temporairement le namespace courant :

```bash
kubectl config set-context \
--current \
--namespace=development
```

Maintenant :

```bash
kubectl get pods
```

affiche directement les ressources du namespace development.

---

# Task 7 - Delete resources

Supprimer le Pod :

```bash
kubectl delete pod nginx -n development
```

Supprimer le namespace :

```bash
kubectl delete namespace development
```

Vérifier :

```bash
kubectl get ns
```

---

# Validation

Votre lab est validé si vous savez répondre aux questions suivantes.

---

## Question 1

Quel namespace contient les composants Kubernetes internes ?

Réponse :

```
kube-system
```

---

## Question 2

Quelle commande permet d'afficher les Pods d'un namespace spécifique ?

Réponse :

```bash
kubectl get pods -n <namespace>
```

---

## Question 3

Si vous créez un Pod sans préciser de namespace, où sera-t-il créé ?

Réponse :

```
default namespace
```

---

## Question 4

Pourquoi utiliser plusieurs namespaces ?

Réponse :

Pour organiser et isoler les ressources Kubernetes entre différentes applications ou équipes.

---

# Challenge CKA

Situation :

Vous êtes administrateur Kubernetes.

Une équipe de développement demande un espace isolé pour déployer une nouvelle application.

Vous devez :

1. créer un namespace `dev-team`;
2. déployer un Pod nginx dedans;
3. vérifier que le Pod appartient bien à ce namespace.

Commandes attendues :

```bash
kubectl create namespace dev-team

kubectl run nginx \
--image=nginx \
-n dev-team

kubectl get pods -n dev-team
```

---

# Commandes utilisées

```bash
kubectl get ns

kubectl create namespace

kubectl get pods -n

kubectl run

kubectl delete namespace

kubectl config set-context
```

---

# Summary

Dans ce lab, vous avez appris à utiliser les Kubernetes Namespaces.

Vous savez maintenant :

- identifier les namespaces existants ;
- organiser les ressources Kubernetes ;
- déployer dans un namespace spécifique ;
- utiliser `kubectl` avec plusieurs contextes.

Les namespaces sont une notion essentielle pour l'administration Kubernetes et apparaissent régulièrement dans les tâches de la certification CKA.