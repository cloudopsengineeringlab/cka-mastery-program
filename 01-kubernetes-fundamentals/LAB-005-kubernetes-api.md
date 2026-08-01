# LAB-005 - kubectl Basics

## Objectif

Maîtriser les commandes essentielles de `kubectl` pour interagir avec un cluster Kubernetes.

À la fin de ce lab, vous serez capable de :

- explorer les ressources Kubernetes ;
- afficher les détails d'une ressource ;
- créer et supprimer des ressources ;
- utiliser les fichiers YAML avec `kubectl apply` ;
- rechercher la documentation d'une ressource ;
- diagnostiquer rapidement un problème.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.
- Les labs précédents doivent être terminés.

Vérifier la connexion au cluster :

```bash
kubectl cluster-info
```

Résultat attendu :

```
Kubernetes control plane is running at https://...
CoreDNS is running at https://...
```

---

# Contexte

Vous êtes administrateur Kubernetes dans une équipe DevOps.

Votre quotidien consiste à :

- vérifier l'état du cluster ;
- créer des ressources ;
- analyser des erreurs ;
- modifier des configurations.

La maîtrise de `kubectl` est donc essentielle.

---

# Rappel : kubectl

`kubectl` est le client en ligne de commande permettant de communiquer avec le Kubernetes API Server.

Architecture :

```
kubectl
   |
   |
kube-apiserver
   |
   |
Kubernetes Cluster
```

Chaque commande envoyée avec `kubectl` est transformée en requête API Kubernetes.

---

# Syntaxe générale

La structure d'une commande kubectl est :

```bash
kubectl <command> <resource> <name> <options>
```

Exemple :

```bash
kubectl get pod nginx -n development
```

Décomposition :

```
kubectl
 |
 get          -> action
 |
 pod          -> resource type
 |
 nginx        -> resource name
 |
 -n           -> namespace option
```

---

# Tasks

# Task 1 - Explore cluster information

Afficher les informations du cluster :

```bash
kubectl cluster-info
```

Afficher la version Kubernetes :

```bash
kubectl version
```

Version client uniquement :

```bash
kubectl version --client
```

---

# Task 2 - List Kubernetes resources

Afficher les nodes :

```bash
kubectl get nodes
```

Afficher les namespaces :

```bash
kubectl get namespaces
```

Afficher les Pods du namespace courant :

```bash
kubectl get pods
```

Afficher tous les Pods du cluster :

```bash
kubectl get pods -A
```

ou :

```bash
kubectl get pods --all-namespaces
```

---

# Task 3 - Get detailed information

La commande `get` affiche une vue courte.

Pour plus de détails, utiliser :

```bash
kubectl describe
```

Exemple :

```bash
kubectl describe node cka-worker-01
```

Afficher les détails d'un Pod :

```bash
kubectl describe pod <pod-name>
```

Observer :

- Events ;
- Status ;
- Containers ;
- Images ;
- Conditions.

---

# Task 4 - Create a Pod using kubectl

Créer un Pod nginx :

```bash
kubectl run nginx \
--image=nginx
```

Vérifier :

```bash
kubectl get pods
```

Résultat attendu :

```
NAME     READY   STATUS
nginx    1/1     Running
```

---

# Task 5 - View Pod logs

Afficher les logs d'un Pod :

```bash
kubectl logs nginx
```

Les logs permettent d'analyser le comportement d'une application.

---

# Task 6 - Execute commands inside a container

Entrer dans un container :

```bash
kubectl exec -it nginx -- bash
```

Tester :

```bash
hostname
```

Sortir :

```bash
exit
```

---

# Task 7 - Delete resources

Supprimer un Pod :

```bash
kubectl delete pod nginx
```

Vérifier :

```bash
kubectl get pods
```

---

# Task 8 - Use kubectl explain

Kubernetes possède une documentation intégrée.

Afficher la documentation d'un Pod :

```bash
kubectl explain pod
```

Afficher les champs disponibles :

```bash
kubectl explain pod.spec
```

Exemple :

```bash
kubectl explain pod.spec.containers
```

Cette commande est très utile pendant la CKA.

---

# Task 9 - Work with YAML manifests

Créer un fichier :

```
nginx-pod.yaml
```

Contenu :

```yaml
apiVersion: v1
kind: Pod

metadata:
  name: nginx-yaml

spec:
  containers:
  - name: nginx
    image: nginx
```

Créer la ressource :

```bash
kubectl apply -f nginx-pod.yaml
```

Vérifier :

```bash
kubectl get pod nginx-yaml
```

Supprimer :

```bash
kubectl delete -f nginx-pod.yaml
```

---

# Validation

Vous devez être capable d'expliquer :

## Question 1

Quelle commande permet de voir les ressources Kubernetes ?

Réponse :

```bash
kubectl get
```

---

## Question 2

Quelle commande affiche les détails et les événements d'une ressource ?

Réponse :

```bash
kubectl describe
```

---

## Question 3

Quelle commande permet d'appliquer un fichier YAML ?

Réponse :

```bash
kubectl apply -f
```

---

## Question 4

Quelle commande permet d'obtenir la documentation d'une ressource Kubernetes ?

Réponse :

```bash
kubectl explain
```

---

# Challenge CKA

Situation :

Un Pod nginx est en erreur.

Vous devez effectuer un diagnostic rapide.

Trouver :

1. l'état du Pod ;
2. les événements associés ;
3. les logs de l'application.

Commandes attendues :

```bash
kubectl get pod nginx

kubectl describe pod nginx

kubectl logs nginx
```

---

# Commandes essentielles à retenir

```bash
kubectl get

kubectl describe

kubectl create

kubectl apply

kubectl delete

kubectl logs

kubectl exec

kubectl explain
```

---

# Summary

Dans ce lab, vous avez appris les commandes fondamentales de `kubectl`.

Vous savez maintenant :

- explorer un cluster Kubernetes ;
- créer et supprimer des ressources ;
- analyser les erreurs ;
- utiliser les manifests YAML ;
- rechercher rapidement la documentation Kubernetes.

La maîtrise de `kubectl` est une compétence essentielle pour tout administrateur Kubernetes et constitue une base indispensable pour réussir la certification CKA.