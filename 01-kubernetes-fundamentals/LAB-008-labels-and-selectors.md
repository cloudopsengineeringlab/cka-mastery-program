# LAB-008 - Labels and Selectors

## Objectif

Comprendre le fonctionnement des **Labels** et des **Selectors** dans Kubernetes et apprendre à les utiliser pour organiser et sélectionner les ressources.

À la fin de ce lab, vous serez capable de :

- ajouter des labels à des ressources Kubernetes ;
- rechercher des ressources avec des labels ;
- comprendre la relation entre Labels et Selectors ;
- utiliser des selectors dans les commandes `kubectl` ;
- comprendre leur rôle dans les Deployments et Services.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.

Vérifier :

```bash
kubectl get nodes
```

---

# Contexte

Votre équipe DevOps utilise un cluster Kubernetes partagé par plusieurs applications.

Plusieurs applications sont déployées :

```
frontend
backend
database
monitoring
```

Avec plusieurs dizaines de Pods, il devient difficile de les identifier.

Votre responsable vous demande de mettre en place une méthode d'organisation.

Vous allez utiliser les **Labels Kubernetes**.

---

# Rappel : Labels Kubernetes

Un Label est une paire clé/valeur attachée à une ressource Kubernetes.

Format :

```yaml
key: value
```

Exemple :

```yaml
app: nginx
environment: production
team: platform
```

Les Labels permettent de :

- organiser les ressources ;
- filtrer les objets ;
- créer des relations entre ressources.

---

# Exemple

Un Pod :

```yaml
metadata:
  name: nginx
  labels:
    app: nginx
    environment: production
```

Ce Pod possède deux labels :

```
app=nginx

environment=production
```

---

# Selectors Kubernetes

Un Selector permet de rechercher des ressources ayant certains labels.

Exemple :

```
app=nginx
```

Signifie :

> Sélectionner toutes les ressources possédant le label app avec la valeur nginx.

---

# Tasks

# Task 1 - Create a Pod with Labels

Créer un Pod nginx avec des labels :

```bash
kubectl run nginx-label \
--image=nginx \
--labels="app=nginx,environment=test"
```

Vérifier :

```bash
kubectl get pod nginx-label --show-labels
```

Résultat attendu :

```
NAME          LABELS

nginx-label   app=nginx,environment=test
```

---

# Task 2 - Add Labels to an Existing Resource

Ajouter un label :

```bash
kubectl label pod nginx-label team=platform
```

Vérifier :

```bash
kubectl get pod nginx-label --show-labels
```

Résultat :

```
app=nginx
environment=test
team=platform
```

---

# Task 3 - Filter Resources Using Labels

Afficher uniquement les Pods ayant :

```
app=nginx
```

Commande :

```bash
kubectl get pods \
-l app=nginx
```

Résultat :

```
nginx-label
```

---

Afficher les Pods avec :

```
environment=test
```

```bash
kubectl get pods \
-l environment=test
```

---

# Task 4 - Multiple Label Selectors

Il est possible d'utiliser plusieurs critères.

Exemple :

```bash
kubectl get pods \
-l app=nginx,environment=test
```

Cette commande retourne uniquement les Pods ayant :

```
app=nginx

ET

environment=test
```

---

# Task 5 - Explore Node Labels

Les Nodes Kubernetes possèdent également des Labels.

Afficher les labels des Nodes :

```bash
kubectl get nodes --show-labels
```

Exemple :

```
kubernetes.io/hostname=cka-worker-01
node-role.kubernetes.io/control-plane=
```

---

# Task 6 - Add a Label to a Node

Ajouter un label à un Worker Node :

```bash
kubectl label node cka-worker-01 \
disk=ssd
```

Vérifier :

```bash
kubectl get nodes \
--show-labels
```

---

# Task 7 - Use Label Selector with Nodes

Rechercher les Nodes possédant :

```
disk=ssd
```

Commande :

```bash
kubectl get nodes \
-l disk=ssd
```

Résultat attendu :

```
cka-worker-01
```

---

# Task 8 - Understand Labels in Deployments

Créer un Deployment :

```bash
kubectl create deployment nginx-deploy \
--image=nginx
```

Afficher les labels :

```bash
kubectl get deployment nginx-deploy \
--show-labels
```

Afficher le ReplicaSet :

```bash
kubectl get replicasets \
--show-labels
```

Observer la relation :

```
Deployment

     |
     |
 ReplicaSet

     |
     |
    Pods
```

Les Labels permettent au Deployment d'identifier les Pods qu'il doit gérer.

---

# Task 9 - Cleanup

Supprimer les ressources créées :

```bash
kubectl delete pod nginx-label
```

Supprimer le Deployment :

```bash
kubectl delete deployment nginx-deploy
```

Retirer le label du Node :

```bash
kubectl label node cka-worker-01 disk-
```

---

# Validation

Vous devez être capable de répondre aux questions suivantes.

---

## Question 1

Qu'est-ce qu'un Label Kubernetes ?

Réponse :

Une paire clé/valeur attachée à une ressource Kubernetes permettant son organisation et son identification.

---

## Question 2

Quelle commande permet de filtrer avec un label ?

Réponse :

```bash
kubectl get <resource> -l key=value
```

---

## Question 3

Quel composant utilise les labels pour identifier les Pods ?

Réponse :

- Services
- Deployments
- ReplicaSets

---

## Question 4

Les Nodes Kubernetes possèdent-ils des labels ?

Réponse :

Oui.

---

# Challenge CKA

Situation :

Vous avez 50 Pods dans votre cluster.

Vous devez trouver uniquement les Pods :

```
app=frontend
environment=production
```

Commande :

```bash
kubectl get pods \
-l app=frontend,environment=production
```

---

# Commandes utilisées

```bash
kubectl get --show-labels

kubectl label

kubectl get -l

kubectl create deployment

kubectl delete
```

---

# Summary

Dans ce lab, vous avez appris à utiliser les Labels et Selectors Kubernetes.

Vous savez maintenant :

- organiser les ressources Kubernetes ;
- filtrer les objets ;
- comprendre comment Kubernetes relie les ressources ;
- utiliser les Labels dans les scénarios d'administration.

Les Labels et Selectors sont une base essentielle pour comprendre les Services, Deployments et le Scheduling Kubernetes.