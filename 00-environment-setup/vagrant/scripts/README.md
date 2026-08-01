# Kubernetes Installation Scripts

## Execution order

1. install-containerd.sh
2. install-kubernetes.sh
3. init-control-plane.sh
4. join-worker.sh


## Node execution

Control Plane:

- install-containerd.sh
- install-kubernetes.sh
- init-control-plane.sh


Workers:

- install-containerd.sh
- install-kubernetes.sh
- join-worker.sh


# Install Container Runtime

Kubernetes requires a container runtime to execute containers.

In this lab we use:

- containerd

The runtime must use the systemd cgroup driver because kubelet and container runtime need to share the same cgroup management approach.

---

## Why SystemdCgroup?

Kubernetes recommends using systemd as the cgroup driver when the host uses systemd.

Configuration:

```toml
SystemdCgroup = true

This avoids resource management issues between kubelet and containerd.


---

# Tester le script

Rendre exécutable :

```bash
chmod +x install-containerd.sh

Exécuter :

./install-containerd.sh

Validation

Après installation :

Vérifier le service

systemctl status containerd

Résultat attendu :

Active: active (running)


Vérifier la configuration

grep SystemdCgroup \
/etc/containerd/config.toml

Résultat :

SystemdCgroup = true

Vérifier containerd

containerd --version

Exemple :

containerd github.com/containerd/containerd 1.7.x