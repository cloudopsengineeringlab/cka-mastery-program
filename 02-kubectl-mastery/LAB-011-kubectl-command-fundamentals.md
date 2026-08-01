# LAB-011 - kubectl Command Fundamentals

## Objectif

Comprendre la structure de base des commandes `kubectl` et apprendre à utiliser les commandes essentielles pour interagir avec un cluster Kubernetes.

À la fin de ce lab, vous serez capable de :

- Comprendre le fonctionnement de `kubectl`.
- Utiliser la structure générale d'une commande Kubernetes.
- Vérifier la configuration du cluster.
- Naviguer entre les namespaces.
- Lister et manipuler les ressources Kubernetes.
- Utiliser les raccourcis de ressources.
- Créer et supprimer rapidement des ressources.

---

# Prérequis

Avant de commencer :

- Un cluster Kubernetes opérationnel.
- `kubectl` installé.
- Un contexte Kubernetes configuré.

Vérifier :

```bash
kubectl version
```

Résultat attendu :

Client Version: v1.x.x
Server Version: v1.x.x

Contexte

Vous venez d'intégrer une nouvelle équipe DevOps.

Votre première mission consiste à prendre en main un cluster Kubernetes existant.

Avant de déployer des applications, vous devez être capable de :

identifier le cluster utilisé ;
connaître les namespaces disponibles ;
explorer les ressources ;
créer et supprimer des objets Kubernetes.
Partie 1 - Comprendre kubectl
Structure d'une commande kubectl

Une commande Kubernetes suit généralement cette structure :

kubectl <action> <resource> <name> <options>

Exemple :

```bash
kubectl get pods

```
Décomposition :

kubectl
 |
 +-- get        → action
 |
 +-- pods       → resource

 Autre exemple :

 kubectl delete pod nginx

 Décomposition :

delete
 |
pod
 |
nginx

Task 1 - Vérifier la connexion au cluster

Afficher les informations du cluster :

```bash
kubectl cluster-info

```

Résultat attendu :

Kubernetes control plane is running at https://...

Afficher la version Kubernetes :

```bash
kubectl version

```

Task 2 - Explorer la configuration kubectl

Afficher la configuration actuelle :

```bash
kubectl config view

```

Observer :

cluster utilisé ;
serveur API ;
utilisateur ;
contexte.

Afficher les contextes disponibles :

```bash
kubectl config get-contexts

```

Exemple :

CURRENT   NAME
*         kubeadm-cluster

Afficher le contexte actif :

```bash
kubectl config current-context

```

Task 3 - Explorer les namespaces

Afficher les namespaces :

```bash
kubectl get namespaces

```

Raccourci :

```bash
kubectl get ns

```

Afficher les ressources dans un namespace spécifique :

```bash
kubectl get pods -n kube-system

```
Changer temporairement de namespace :

```bash
kubectl config set-context --current \
--namespace=<namespace>
```

Task 4 - Découvrir les ressources Kubernetes

Afficher les ressources disponibles :

```bash
kubectl api-resources
```

Exemple :

pods
services
deployments
configmaps
secrets

Afficher les raccourcis disponibles :

Exemple :

Pods :

```bash
kubectl get pods
```

Étape 2 : Afficher uniquement les ressources namespaced

Commande :

```bash
kubectl api-resources --namespaced=true
```

Étape 3 : Afficher les ressources globales du cluster

Commande :

```bash
kubectl api-resources --namespaced=false
```

Task 5 - Utiliser kubectl get
Objectif

Afficher l'état des ressources Kubernetes.

Étape 1 : Afficher les Pods

Commande :

```bash
kubectl get pods
```

Étape 2 : Afficher les Pods dans tous les namespaces

Commande :

```bash
kubectl get pods -A
```

ou :

```bash
kubectl get pods --all-namespaces
```

Étape 3 : Afficher plus d'informations

Commande :

```bash
kubectl get pods -o wide
```

Informations supplémentaires :

Adresse IP du Pod.
Node associé.
Informations réseau.


Task 6 - Utiliser les raccourcis kubectl
Objectif

Utiliser les raccourcis permettant de gagner du temps.

Pods

Commande complète :

```bash
kubectl get pods
```

Raccourci :
```bash 
kubectl get po
```

Services

Commande complète :
```bash
kubectl get services
```

Raccourci:

```bash
kubectl get svc
```

Deployments

Commande complète:

```bash
kubectl get deployments
```

Raccourci :

```bash
kubectl get deploy
```

Task 7 - Créer une ressource avec kubectl
Objectif

Créer rapidement une ressource Kubernetes.

Créer un Pod nginx :

```bash
kubectl run nginx-test --image=nginx
```

Vérifier :
```bash
kubectl get pods
```

Résultat attendu :

NAME          READY   STATUS
nginx-test    1/1     Running

Afficher les détails du Pod :

```bash
kubectl describe pod nginx-test
```

Observer :

Image utilisée.
Node sélectionné.
Events Kubernetes.

Task 8 - Supprimer une ressource

Supprimer le Pod créé :

```bash
kubectl delete pod nginx-test
```

Vérifier :

```bash
kubectl get pods
```

Task 9 - Utiliser l'aide kubectl

Afficher l'aide générale :

```bash
kubectl help
```

Afficher l'aide d'une commande :

```bash
kubectl run --help
```

Exemple :
```bash
kubectl create --help
```

Challenge CKA
Situation

Vous arrivez sur un cluster Kubernetes inconnu.

Votre responsable vous demande de récupérer rapidement les informations suivantes :

Quel cluster utilisez-vous ?
Quelle version Kubernetes est installée ?
Quels namespaces existent ?
Quels Pods fonctionnent actuellement ?
Solution
Identifier le cluster

```bash
kubectl cluster-info
```

Vérifier la version

```bash
kubectl version
```

Afficher les namespaces

```bash
kubectl get ns
```

Voir tous les Pods

```bash
kubectl get pods -A
```

Commandes essentielles

```bash
kubectl version

kubectl cluster-info

kubectl config view

kubectl config get-contexts

kubectl config current-context

kubectl get

kubectl describe

kubectl run

kubectl delete

kubectl api-resources
```

CKA Tips

Pendant l'examen CKA :

Utilisez les raccourcis (po, svc, deploy).
Utilisez -A pour chercher dans tous les namespaces.
Utilisez -o wide pour obtenir rapidement plus d'informations.
Utilisez --help lorsque vous oubliez une option.
Maîtrisez kubectl get avant de passer aux commandes avancées.


Summary

Dans ce lab, vous avez appris les bases essentielles de kubectl.

Vous savez maintenant :

communiquer avec un cluster Kubernetes ;
comprendre la configuration kubectl ;
gérer les namespaces ;
explorer les ressources Kubernetes ;
utiliser les raccourcis kubectl ;
créer et supprimer rapidement des ressources.

Ces compétences constituent la base de la maîtrise de Kubernetes et seront utilisées dans les prochains labs du programme CKA Mastery Program.