# LAB-010 - Kubernetes Fundamentals Challenge

## Objectif

Valider les connaissances fondamentales Kubernetes acquises dans le module 01 à travers un scénario pratique inspiré de la certification **Certified Kubernetes Administrator (CKA)**.

À la fin de ce challenge, vous serez capable de :

- inspecter un cluster Kubernetes ;
- analyser l'état des composants ;
- manipuler les namespaces ;
- utiliser les labels et selectors ;
- créer et diagnostiquer des ressources Kubernetes ;
- utiliser efficacement `kubectl`.

---

# Prérequis

Avant de commencer :

- Un cluster Kubernetes fonctionnel ;
- `kubectl` configuré ;
- Les labs LAB-001 à LAB-009 terminés.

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

# Scénario

Vous êtes administrateur Kubernetes dans une entreprise qui vient de mettre en place un nouveau cluster.

Une équipe de développement souhaite déployer une nouvelle application appelée :

```
payment-api
```

Votre mission est de préparer l'environnement, déployer l'application et effectuer quelques vérifications.

---

# Challenge 1 - Cluster Verification

## Objectif

Vérifier que le cluster Kubernetes est opérationnel.

---

## Task

Afficher les Nodes :

```bash
kubectl get nodes
```

Afficher les informations détaillées :

```bash
kubectl get nodes -o wide
```

---

## Validation attendue

Tous les Nodes doivent être :

```
STATUS: Ready
```

---

# Challenge 2 - Namespace Management

## Objectif

Créer un environnement isolé pour l'application.

Créer le namespace :

```
payment-prod
```

---

## Task

Créer le namespace :

```bash
kubectl create namespace payment-prod
```

Vérifier :

```bash
kubectl get namespaces
```

---

## Validation attendue

Le namespace doit apparaître :

```
payment-prod    Active
```

---

# Challenge 3 - Deploy Application

## Objectif

Déployer une application dans le namespace créé.

Créer un Deployment :

Nom :

```
payment-api
```

Image :

```
nginx
```

Réplicas :

```
3
```

---

## Task

Créer le Deployment :

```bash
kubectl create deployment payment-api \
--image=nginx \
--replicas=3 \
-n payment-prod
```

---

Vérifier :

```bash
kubectl get deployments -n payment-prod
```

---

Vérifier les Pods :

```bash
kubectl get pods -n payment-prod
```

---

## Validation attendue

Résultat :

```
NAME           READY
payment-api    3/3
```

---

# Challenge 4 - Labels Investigation

## Objectif

Identifier les Pods appartenant à l'application.

Afficher les labels :

```bash
kubectl get pods \
-n payment-prod \
--show-labels
```

---

Trouver les Pods avec :

```
app=payment-api
```

Commande :

```bash
kubectl get pods \
-n payment-prod \
-l app=payment-api
```

---

## Validation attendue

Les trois Pods doivent apparaître.

---

# Challenge 5 - Application Troubleshooting

## Situation

Un utilisateur signale que l'application ne fonctionne pas.

Vous devez effectuer un diagnostic.

---

## Étape 1

Vérifier l'état des Pods :

```bash
kubectl get pods \
-n payment-prod
```

---

## Étape 2

Analyser un Pod :

```bash
kubectl describe pod <pod-name> \
-n payment-prod
```

---

## Étape 3

Consulter les logs :

```bash
kubectl logs <pod-name> \
-n payment-prod
```

---

## Objectif

Identifier :

- erreurs de démarrage ;
- problèmes d'image ;
- problèmes réseau ;
- événements Kubernetes.

---

# Challenge 6 - Service Exposure

## Objectif

Exposer l'application avec un Service.

Créer un Service :

Type :

```
ClusterIP
```

Port :

```
80
```

---

## Task

Créer le Service :

```bash
kubectl expose deployment payment-api \
--name=payment-service \
--port=80 \
-n payment-prod
```

---

Vérifier :

```bash
kubectl get svc \
-n payment-prod
```

---

# Challenge 7 - Resource Inspection

## Objectif

Analyser toutes les ressources de l'application.

Afficher :

```bash
kubectl get all \
-n payment-prod
```

---

Vous devez identifier :

- Deployment ;
- ReplicaSet ;
- Pods ;
- Service.

---

# Challenge 8 - Cleanup

Supprimer l'environnement complet.

Commande :

```bash
kubectl delete namespace payment-prod
```

Vérifier :

```bash
kubectl get namespaces
```

---

# Validation Finale

Vous devez être capable d'expliquer :

---

## Question 1

Quel composant reçoit les commandes kubectl ?

Réponse :

```
kube-apiserver
```

---

## Question 2

Quel composant exécute les conteneurs sur un Worker Node ?

Réponse :

```
container runtime
```

---

## Question 3

Quelle ressource représente la plus petite unité Kubernetes ?

Réponse :

```
Pod
```

---

## Question 4

Quelle commande permet de diagnostiquer un problème sur un Pod ?

Réponse :

```bash
kubectl describe pod
```

---

## Question 5

Quelle commande permet d'obtenir les événements Kubernetes ?

Réponse :

```bash
kubectl get events
```

---

# CKA Simulation Scenario

## Situation

Vous arrivez sur un cluster Kubernetes inconnu.

Vous devez rapidement :

1. vérifier les Nodes ;
2. identifier les composants système ;
3. trouver les applications déployées ;
4. analyser un problème éventuel.

---

## Workflow recommandé

### 1. Vérifier le cluster

```bash
kubectl get nodes
```

---

### 2. Explorer les namespaces

```bash
kubectl get ns
```

---

### 3. Explorer les workloads

```bash
kubectl get pods -A
```

---

### 4. Examiner les événements

```bash
kubectl get events -A
```

---

### 5. Inspecter les ressources

```bash
kubectl describe <resource>
```

---

# Commandes essentielles du module

```bash
kubectl get

kubectl describe

kubectl logs

kubectl exec

kubectl apply

kubectl delete

kubectl explain

kubectl api-resources

kubectl get events
```

---

# Summary

Félicitations !

Vous avez terminé le module :

# Module 01 - Kubernetes Fundamentals

Vous avez appris :

✅ Architecture Kubernetes  
✅ Control Plane components  
✅ Worker Node components  
✅ Namespaces  
✅ kubectl  
✅ Kubernetes API  
✅ Resource discovery  
✅ Labels & Selectors  
✅ Cluster troubleshooting basics  

Vous possédez maintenant les bases nécessaires pour commencer l'administration réelle d'un cluster Kubernetes.

Prochaine étape :

# Module 02 - Kubernetes Workloads

Dans ce module, nous étudierons :

- Pods en profondeur ;
- ReplicaSets ;
- Deployments ;
- DaemonSets ;
- StatefulSets ;
- Jobs ;
- CronJobs ;
- Scheduling Kubernetes.