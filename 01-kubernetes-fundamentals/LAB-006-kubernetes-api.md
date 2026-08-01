# LAB-006 - Using the Kubernetes API

## Objectif

Comprendre le fonctionnement du **Kubernetes API Server** et apprendre à interagir directement avec l'API Kubernetes.

À la fin de ce lab, vous serez capable de :

- comprendre le rôle du kube-apiserver ;
- identifier les API resources Kubernetes ;
- utiliser `kubectl api-resources` ;
- utiliser `kubectl proxy` ;
- effectuer des requêtes HTTP vers l'API Kubernetes ;
- comprendre la relation entre `kubectl` et l'API Kubernetes.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.
- Les labs précédents doivent être terminés.

Vérifier :

```bash
kubectl cluster-info
```

---

# Contexte

Votre équipe DevOps utilise Kubernetes pour héberger plusieurs applications.

Un développeur vous demande :

> "Comment `kubectl` arrive-t-il à récupérer les Pods quand j'exécute `kubectl get pods` ?"

Votre mission est d'explorer la communication entre le client Kubernetes et le cluster.

---

# Rappel : Kubernetes API Architecture

Kubernetes fonctionne autour d'une API déclarative.

Architecture :

```
              kubectl

                 |
                 |
          Kubernetes API

                 |
        ------------------

        etcd       Controllers
```

Le composant central est :

```
kube-apiserver
```

Il reçoit toutes les requêtes Kubernetes.

---

# Comment fonctionne kubectl ?

Quand vous exécutez :

```bash
kubectl get pods
```

Le processus est :

```
1. kubectl construit une requête API

2. kubectl contacte kube-apiserver

3. kube-apiserver consulte l'état du cluster

4. kube-apiserver retourne la réponse

5. kubectl affiche le résultat
```

---

# Tasks

# Task 1 - Explore API Server information

Afficher les informations du cluster :

```bash
kubectl cluster-info
```

Exemple :

```
Kubernetes control plane is running at https://192.168.56.10:6443
```

Le port par défaut de l'API Server Kubernetes est :

```
6443
```

---

# Task 2 - Explore API resources

Kubernetes expose différentes ressources via son API.

Afficher les ressources disponibles :

```bash
kubectl api-resources
```

Exemple :

```
NAME
pods
services
deployments
configmaps
secrets
nodes
namespaces
```

---

## Questions

1. Quelle ressource représente une application exécutée dans Kubernetes ?
2. Quelle ressource représente un service réseau ?
3. Quelle ressource représente une configuration ?

---

# Task 3 - Explore API versions

Afficher les versions API disponibles :

```bash
kubectl api-versions
```

Exemple :

```
v1
apps/v1
batch/v1
networking.k8s.io/v1
```

---

## Comprendre les API Groups

Kubernetes organise ses ressources par groupes.

Exemple :

Core API :

```
v1
```

Contient :

- Pods
- Services
- ConfigMaps
- Secrets

---

Apps API :

```
apps/v1
```

Contient :

- Deployments
- StatefulSets
- DaemonSets

---

# Task 4 - Start Kubernetes API proxy

`kubectl proxy` crée un tunnel local vers le Kubernetes API Server.

Lancer :

```bash
kubectl proxy
```

Résultat :

```
Starting to serve on 127.0.0.1:8001
```

Garder ce terminal ouvert.

---

Dans un deuxième terminal :

Tester l'API :

```bash
curl http://localhost:8001/version
```

Résultat :

```json
{
  "major": "1",
  "minor": "32"
}
```

---

# Task 5 - Explore Kubernetes API endpoints

Afficher les API disponibles :

```bash
curl http://localhost:8001/api
```

Résultat :

```json
{
  "versions": [
    "v1"
  ]
}
```

---

Afficher les ressources Core API :

```bash
curl http://localhost:8001/api/v1
```

---

Afficher les namespaces :

```bash
curl http://localhost:8001/api/v1/namespaces
```

---

# Task 6 - Compare kubectl and API calls

Afficher les namespaces avec kubectl :

```bash
kubectl get namespaces
```

Puis avec l'API :

```bash
curl http://localhost:8001/api/v1/namespaces
```

Question :

Les deux résultats proviennent-ils de la même source ?

Réponse :

Oui.

Les deux utilisent le Kubernetes API Server.

---

# Task 7 - Understand kubeconfig

Afficher la configuration Kubernetes utilisée :

```bash
kubectl config view
```

Observer :

- cluster ;
- server ;
- user ;
- context.

---

Afficher le contexte actuel :

```bash
kubectl config current-context
```

---

# Validation

Vous devez être capable de répondre aux questions suivantes.

---

## Question 1

Quel composant reçoit les commandes envoyées par kubectl ?

Réponse :

```
kube-apiserver
```

---

## Question 2

Quel port utilise généralement Kubernetes API Server ?

Réponse :

```
6443
```

---

## Question 3

Quelle commande affiche les ressources disponibles dans Kubernetes ?

Réponse :

```bash
kubectl api-resources
```

---

## Question 4

Quelle commande permet de communiquer directement avec l'API Kubernetes ?

Réponse :

```bash
kubectl proxy
```

---

# Challenge CKA

Situation :

Vous n'avez pas accès à `kubectl`, mais vous avez accès à l'API Kubernetes.

Vous devez récupérer la liste des namespaces.

Approche :

1. lancer un proxy API ;
2. utiliser une requête HTTP ;
3. récupérer les namespaces.

Commandes :

```bash
kubectl proxy
```

Puis :

```bash
curl http://localhost:8001/api/v1/namespaces
```

---

# Commandes utilisées

```bash
kubectl cluster-info

kubectl api-resources

kubectl api-versions

kubectl proxy

kubectl config view

curl
```

---

# Summary

Dans ce lab, vous avez découvert le fonctionnement interne de Kubernetes API.

Vous savez maintenant :

- comment `kubectl` communique avec Kubernetes ;
- le rôle du kube-apiserver ;
- comment Kubernetes expose ses ressources ;
- comment interroger directement l'API.

Cette compréhension est essentielle pour diagnostiquer les problèmes Kubernetes et comprendre l'architecture interne d'un cluster.