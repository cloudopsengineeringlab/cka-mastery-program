# LAB-009 - Resource Discovery

## Objectif

Apprendre à découvrir les ressources Kubernetes disponibles dans un cluster et à utiliser les outils intégrés pour comprendre leur structure.

À la fin de ce lab, vous serez capable de :

- découvrir les ressources Kubernetes disponibles ;
- identifier les API Groups ;
- utiliser `kubectl explain` pour consulter le schéma des objets ;
- comprendre la structure YAML des ressources Kubernetes ;
- retrouver rapidement les informations nécessaires pendant une administration ou un examen CKA.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.

Vérifier :

```bash
kubectl get nodes
```

Résultat attendu :

```
NAME                  STATUS   ROLES
cka-control-plane     Ready    control-plane
cka-worker-01         Ready    <none>
cka-worker-02         Ready    <none>
```

---

# Contexte

Vous rejoignez une nouvelle équipe DevOps qui utilise Kubernetes.

L'équipe utilise plusieurs types de ressources :

- Pods ;
- Deployments ;
- Services ;
- ConfigMaps ;
- Secrets ;
- Jobs ;
- CronJobs.

Votre responsable vous demande :

> "Comment retrouver rapidement la documentation d'une ressource Kubernetes sans chercher sur Internet ?"

Votre mission est d'utiliser les outils natifs Kubernetes.

---

# Rappel : Kubernetes Resource Discovery

Kubernetes expose plusieurs commandes permettant de découvrir son API.

Les principales sont :

| Commande | Utilisation |
|---|---|
| kubectl api-resources | Liste les ressources disponibles |
| kubectl api-versions | Liste les versions API |
| kubectl explain | Documentation intégrée |
| kubectl get -o yaml | Voir la définition complète |

---

# Tasks

# Task 1 - Discover API Resources

Afficher toutes les ressources disponibles :

```bash
kubectl api-resources
```

Exemple :

```
NAME                    SHORTNAMES
pods                    po
services                svc
deployments             deploy
configmaps              cm
secrets
```

Observer :

- le nom de la ressource ;
- les raccourcis disponibles ;
- le groupe API associé.

---

# Task 2 - Use Resource Short Names

Kubernetes possède des raccourcis.

Exemples :

Pods :

```bash
kubectl get pods
```

ou :

```bash
kubectl get po
```

Services :

```bash
kubectl get services
```

ou :

```bash
kubectl get svc
```

Deployments :

```bash
kubectl get deployments
```

ou :

```bash
kubectl get deploy
```

---

# Task 3 - Explore API Groups

Afficher les versions API :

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

Comprendre :

## Core API

```
v1
```

Contient :

- Pods ;
- Services ;
- ConfigMaps ;
- Secrets.

---

## Apps API

```
apps/v1
```

Contient :

- Deployments ;
- ReplicaSets ;
- StatefulSets ;
- DaemonSets.

---

## Batch API

```
batch/v1
```

Contient :

- Jobs ;
- CronJobs.

---

# Task 4 - Explore Resource Documentation

La commande `kubectl explain` permet d'obtenir la documentation d'une ressource.

Afficher la documentation d'un Pod :

```bash
kubectl explain pod
```

---

Afficher la structure du Pod :

```bash
kubectl explain pod.spec
```

---

Afficher la définition des containers :

```bash
kubectl explain pod.spec.containers
```

---

Observer :

- les champs disponibles ;
- le type attendu ;
- les descriptions.

---

# Task 5 - Create YAML Using kubectl explain

Utiliser `kubectl explain` pour créer un manifeste YAML.

Consulter :

```bash
kubectl explain pod.spec.containers
```

Créer :

```
nginx.yaml
```

Avec :

```yaml
apiVersion: v1
kind: Pod

metadata:
  name: nginx-discovery

spec:
  containers:
  - name: nginx
    image: nginx
```

---

Créer la ressource :

```bash
kubectl apply -f nginx.yaml
```

Vérifier :

```bash
kubectl get pod nginx-discovery
```

---

# Task 6 - Inspect Resource YAML

Afficher la définition complète d'un Pod :

```bash
kubectl get pod nginx-discovery -o yaml
```

Observer :

- metadata ;
- spec ;
- status.

---

Comprendre :

## spec

Représente l'état désiré.

Exemple :

```yaml
containers:
- image: nginx
```

---

## status

Représente l'état actuel.

Exemple :

```yaml
phase: Running
```

---

# Task 7 - Discover Resource Namespaces

Certaines ressources sont liées à un namespace.

Afficher :

```bash
kubectl api-resources --namespaced=true
```

Exemples :

```
pods
services
deployments
configmaps
```

---

Afficher les ressources globales :

```bash
kubectl api-resources --namespaced=false
```

Exemples :

```
nodes
namespaces
persistentvolumes
```

---

# Task 8 - Cleanup

Supprimer le Pod créé :

```bash
kubectl delete pod nginx-discovery
```

Supprimer le fichier :

```bash
rm nginx.yaml
```

---

# Validation

Vous devez être capable de répondre aux questions suivantes.

---

## Question 1

Quelle commande affiche toutes les ressources Kubernetes disponibles ?

Réponse :

```bash
kubectl api-resources
```

---

## Question 2

Quelle commande permet de consulter la documentation d'un objet Kubernetes ?

Réponse :

```bash
kubectl explain
```

---

## Question 3

Quelle section YAML représente l'état désiré d'une ressource ?

Réponse :

```
spec
```

---

## Question 4

Quelle section YAML représente l'état actuel ?

Réponse :

```
status
```

---

# Challenge CKA

Situation :

Pendant l'examen CKA, vous devez créer rapidement un Deployment avec un champ YAML que vous ne connaissez pas.

Vous n'avez pas accès à Internet.

Quelle commande utilisez-vous ?

Réponse :

```bash
kubectl explain deployment
```

Puis :

```bash
kubectl explain deployment.spec
```

---

# Commandes utilisées

```bash
kubectl api-resources

kubectl api-versions

kubectl explain

kubectl get -o yaml

kubectl apply -f

kubectl api-resources --namespaced
```

---

# Summary

Dans ce lab, vous avez appris à découvrir Kubernetes par vous-même.

Vous savez maintenant :

- explorer les ressources disponibles ;
- comprendre les API Groups ;
- utiliser la documentation intégrée ;
- analyser la structure YAML des objets ;
- travailler efficacement sans dépendre d'une documentation externe.

Cette compétence est essentielle pour un administrateur Kubernetes et particulièrement utile pendant la certification CKA.