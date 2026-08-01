# LAB-002 - Explore Control Plane Components

## Objectif

Comprendre l'architecture du **Kubernetes Control Plane** et identifier le rôle des composants principaux qui assurent la gestion du cluster.

À la fin de ce lab, vous serez capable de :

- identifier les composants du Control Plane ;
- vérifier leur état ;
- consulter leurs informations ;
- expliquer leur rôle dans le fonctionnement de Kubernetes.

---

# Prérequis

Avant de commencer :

- Le cluster Kubernetes doit être opérationnel.
- Le fichier kubeconfig doit être configuré.
- Le module `00-environment-setup` doit être terminé.

Vérifier que le cluster fonctionne :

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

Votre équipe vient de déployer un nouveau cluster Kubernetes.

Avant de déployer des applications, vous devez vérifier que les composants internes du cluster sont opérationnels.

Votre mission est d'inspecter le **Control Plane** et d'identifier les composants responsables de la gestion du cluster.

---

# Rappel : Kubernetes Control Plane

Le Control Plane est le cerveau du cluster Kubernetes.

Il maintient l'état désiré du cluster et prend les décisions nécessaires pour que l'état réel corresponde à cet état désiré.

Les composants principaux sont :

| Composant | Rôle |
|---|---|
| kube-apiserver | Point d'entrée de toutes les opérations Kubernetes |
| etcd | Base de données distribuée contenant l'état du cluster |
| kube-scheduler | Sélectionne le node où un Pod doit être exécuté |
| kube-controller-manager | Exécute les controllers Kubernetes |

---

# Tasks

## Task 1 - Inspect kube-system namespace

Le namespace `kube-system` contient les composants internes de Kubernetes.

Afficher les pods système :

```bash
kubectl get pods -n kube-system
```

### Questions

1. Quels composants Kubernetes voyez-vous ?
2. Quels pods correspondent au Control Plane ?
3. Quels pods sont liés au networking ?

---

# Task 2 - Identify Control Plane components

Identifiez les composants suivants :

- kube-apiserver
- kube-controller-manager
- kube-scheduler
- etcd


Utilisez :

```bash
kubectl get pods -n kube-system
```

Vous devez retrouver des pods similaires :

```
kube-apiserver-cka-control-plane
kube-controller-manager-cka-control-plane
kube-scheduler-cka-control-plane
etcd-cka-control-plane
```

---

## Comprendre leur rôle

### kube-apiserver

Le kube-apiserver est l'interface principale avec Kubernetes.

Toutes les opérations passent par lui :

- kubectl commands ;
- API requests ;
- communication entre composants.

Exemple :

```bash
kubectl get pods
```

Cette commande communique avec le kube-apiserver.

---

### etcd

etcd stocke toutes les informations importantes du cluster :

- Nodes ;
- Pods ;
- Services ;
- Configurations ;
- Secrets.

C'est la source de vérité de Kubernetes.

---

### kube-scheduler

Le scheduler décide sur quel node un nouveau Pod sera exécuté.

Il prend en compte :

- ressources disponibles ;
- contraintes de scheduling ;
- labels ;
- affinity rules.

---

### kube-controller-manager

Il surveille l'état du cluster et effectue les actions nécessaires pour maintenir l'état désiré.

Exemple :

Un Deployment demande :

```
replicas: 3
```

Si seulement 2 Pods existent, le controller crée le troisième.

---

# Task 3 - Inspect kube-apiserver

Identifiez le pod kube-apiserver :

```bash
kubectl get pods -n kube-system | grep kube-apiserver
```

Afficher ses détails :

```bash
kubectl describe pod <kube-apiserver-pod> -n kube-system
```

Observez :

- Image utilisée ;
- Command arguments ;
- Ports ;
- Volumes ;
- Status.

---

# Task 4 - Inspect kube-scheduler logs

Identifier le scheduler :

```bash
kubectl get pods -n kube-system | grep scheduler
```

Afficher les logs :

```bash
kubectl logs <scheduler-pod> -n kube-system
```

Analyser :

- Les messages de démarrage ;
- Les informations de configuration.

---

# Task 5 - Verify Control Plane health

Vérifier que tous les composants sont Running :

```bash
kubectl get pods -n kube-system
```

Résultat attendu :

```
NAME                                      STATUS
kube-apiserver-xxx                        Running
kube-controller-manager-xxx               Running
kube-scheduler-xxx                        Running
etcd-xxx                                  Running
```

---

# Validation

Votre lab est validé si vous êtes capable de répondre aux questions suivantes :

### Question 1

Quel composant expose l'API Kubernetes ?

Réponse attendue :

```
kube-apiserver
```

---

### Question 2

Quel composant stocke l'état du cluster ?

Réponse attendue :

```
etcd
```

---

### Question 3

Quel composant décide où un Pod sera exécuté ?

Réponse attendue :

```
kube-scheduler
```

---

### Question 4

Quel composant maintient l'état désiré du cluster ?

Réponse attendue :

```
kube-controller-manager
```

---

# Challenge CKA

Situation :

Un administrateur constate que `kubectl get pods` ne fonctionne plus.

Question :

Quel composant Kubernetes doit-il vérifier en premier ?

Indice :

Tous les appels Kubernetes passent par ce composant.

Réponse :

```
kube-apiserver
```

---

# Commandes utilisées

```bash
kubectl get nodes

kubectl get pods -n kube-system

kubectl describe pod

kubectl logs
```

---

# Summary

Dans ce lab, vous avez découvert les composants fondamentaux du Kubernetes Control Plane.

Vous savez maintenant :

- identifier les composants internes Kubernetes ;
- vérifier leur état ;
- consulter leurs informations ;
- comprendre leur rôle dans l'architecture du cluster.

Ces connaissances sont essentielles pour l'administration Kubernetes et la préparation à la certification CKA.