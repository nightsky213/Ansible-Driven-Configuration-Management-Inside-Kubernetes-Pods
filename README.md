
# Ansible-Driven Configuration Management Inside Kubernetes Pods

This project demonstrates how to manually install Ansible inside Kubernetes pods and use it to manage other application containers running within the same cluster.

## Key Concept

- A special pod runs Ansible inside the Kubernetes cluster.
- This pod can SSH or communicate with other pods/services to perform configuration and management tasks.
- No host-based Ansible, no external control nodes.

## Folder Structure

- `Dockerfile` - Creates an Ansible control pod
- `ansible-pod.yaml` - Kubernetes pod manifest for the Ansible pod
- `sample-app.yaml` - Sample app pod to be managed
- `README.md` - Instructions

---

## Usage

### Step 1: Build and Push Image (Locally or to Private Registry)

```bash
docker build -t ansible-pod:latest .
```

### Step 2: Deploy Ansible Pod and Sample App

```bash
kubectl apply -f sample-app.yaml
kubectl apply -f ansible-pod.yaml
```

### Step 3: Run Configuration Tasks

Exec into the Ansible pod and run playbooks against target pods (via SSH, API, or mounted volumes):

```bash
kubectl exec -it ansible-pod -- /bin/bash
ansible-playbook -i inventory playbook.yml
```

---

## Notes

- For communication between pods, use `kubectl exec`, shared volumes, or service DNS names.
- For SSH, you need to create users inside containers and share SSH keys securely.

## Author

Vibhava Ni
