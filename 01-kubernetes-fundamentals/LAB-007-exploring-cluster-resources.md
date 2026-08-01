# LAB-007 - Exploring Cluster Resources

## Objectif

Apprendre à explorer et analyser les différentes ressources présentes dans un cluster Kubernetes.

À la fin de ce lab, vous serez capable de :

- identifier les ressources principales d'un cluster Kubernetes ;
- utiliser `kubectl` pour explorer les objets Kubernetes ;
- analyser l'état des Pods ;
- inspecter les Events Kubernetes ;
- comprendre les relations entre les différentes ressources.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- `kubectl` doit être configuré.
- Les labs précédents doivent être terminés.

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

Vous êtes administrateur Kubernetes dans une équipe DevOps.

Une application vient d'être déployée sur le cluster.

Votre responsable vous demande un état des lieux :

- Quels Nodes sont disponibles ?
- Quels Pods fonctionnent ?
- Quels Services existent ?
- Y a-t-il des erreurs dans le cluster ?

Votre mission est d'utiliser `kubectl` pour analyser l'environnement.

---

# Rappel : Kubernetes Resources

Un cluster Kubernetes contient plusieurs types de ressources.

Les principales sont :

| Ressource | Rôle |
|---|---|
| Node | Machine qui exécute les workloads |
| Pod | Plus petite unité d'exécution Kubernetes |
| Deployment | Gère le cycle de vie des Pods |
| Service | Expose une application réseau |
| Namespace | Organise les ressources |
| ConfigMap | Stocke des configurations |
| Secret | Stocke des données sensibles |
| Event | Historique des événements Kubernetes |

---

# Tasks

# Task 1 - Explore Nodes

Afficher les Nodes :

```bash
kubectl get nodes
```

Afficher plus d'informations :

```bash
kubectl get nodes -o wide
```

Observer :

- IP des Nodes ;
- version Kubernetes ;
- rôle ;
- état.

---

Afficher les détails d'un Node :

```bash
kubectl describe node cka-worker-01
```

Analyser :

## Conditions

Exemple :

```
Ready            True
MemoryPressure   False
DiskPressure     False
PIDPressure      False
```

---

## Capacity

Exemple :

```
cpu: 2
memory: 4Gi
pods: 110
```

Ces valeurs représentent les ressources disponibles sur le Node.

---

# Task 2 - Explore Pods

Afficher les Pods :

```bash
kubectl get pods
```

Afficher les Pods de tous les namespaces :

```bash
kubectl get pods -A
```

---

Afficher plus d'informations :

```bash
kubectl get pods -o wide
```

Observer :

- Node où tourne le Pod ;
- adresse IP du Pod ;
- état.

---

# Task 3 - Analyze Pod status

Créer un Pod de test :

```bash
kubectl run nginx-test \
--image=nginx
```

Vérifier :

```bash
kubectl get pod nginx-test
```

Résultat attendu :

```
NAME          READY   STATUS
nginx-test    1/1     Running
```

---

Afficher les détails :

```bash
kubectl describe pod nginx-test
```

Observer :

- Events ;
- Container status ;
- Image utilisée ;
- Node assigné.

---

# Task 4 - Explore Services

Afficher les Services :

```bash
kubectl get services
```

ou :

```bash
kubectl get svc
```

Afficher tous les Services :

```bash
kubectl get svc -A
```

---

Afficher les détails :

```bash
kubectl describe svc kubernetes
```

Observer :

- ClusterIP ;
- Ports ;
- Endpoints.

---

# Task 5 - Explore Deployments

Afficher les Deployments :

```bash
kubectl get deployments
```

Créer un Deployment nginx :

```bash
kubectl create deployment nginx-app \
--image=nginx
```

Vérifier :

```bash
kubectl get deployments
```

Résultat attendu :

```
NAME        READY
nginx-app   1/1
```

---

Afficher les détails :

```bash
kubectl describe deployment nginx-app
```

Observer :

- replicas ;
- strategy ;
- events.

---

# Task 6 - Explore Events

Les Events permettent de comprendre ce qui se passe dans le cluster.

Afficher les événements :

```bash
kubectl get events
```

Afficher par ordre chronologique :

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

Observer :

- création de Pods ;
- scheduling ;
- erreurs ;
- problèmes réseau.

---

# Task 7 - Explore resource relationships

Kubernetes utilise une relation entre les objets.

Exemple :

```
Deployment

      |
      |
 ReplicaSet

      |
      |
    Pod

      |
      |
Container
```

Afficher les ressources :

```bash
kubectl get all
```

Observer :

- Deployment ;
- ReplicaSet ;
- Pod ;
- Service.

---

# Task 8 - Cleanup

Supprimer les ressources créées :

```bash
kubectl delete pod nginx-test
```

```bash
kubectl delete deployment nginx-app
```

Vérifier :

```bash
kubectl get all
```

---

# Validation

Vous devez être capable de répondre aux questions suivantes.

---

## Question 1

Quelle commande permet d'afficher toutes les ressources principales d'un namespace ?

Réponse :

```bash
kubectl get all
```

---

## Question 2

Quelle commande permet de comprendre pourquoi un Pod ne démarre pas ?

Réponse :

```bash
kubectl describe pod <pod-name>
```

---

## Question 3

Quel objet Kubernetes crée et maintient les Pods ?

Réponse :

```
Deployment
```

---

## Question 4

Où trouver l'historique des actions effectuées dans le cluster ?

Réponse :

```
Events
```

---

# Challenge CKA

Situation :

Un utilisateur vous informe que son application ne fonctionne plus.

Vous devez réaliser un diagnostic rapide.

Procédure :

1. Vérifier les Nodes :

```bash
kubectl get nodes
```

2. Vérifier les Pods :

```bash
kubectl get pods -A
```

3. Examiner les événements :

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

4. Inspecter le Pod problématique :

```bash
kubectl describe pod <pod-name>
```

---

# Commandes utilisées

```bash
kubectl get

kubectl describe

kubectl create deployment

kubectl get events

kubectl get all

kubectl delete
```

---

# Summary

Dans ce lab, vous avez appris à explorer les ressources principales d'un cluster Kubernetes.

Vous savez maintenant :

- inspecter les Nodes ;
- analyser les Pods ;
- explorer les Services ;
- comprendre les Deployments ;
- utiliser les Events pour diagnostiquer les problèmes.

Ces compétences constituent la base du troubleshooting Kubernetes et sont indispensables pour réussir la certification CKA.