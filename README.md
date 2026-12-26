# AccuKnox DevOps Practical Assessment — Wisecow & Linux Automation

Complete solution for **Problem Statement 1** (Wisecow Dockerization, Kubernetes deployment with TLS, and GitHub Actions CI/CD) and **Problem Statement 2** (Linux System Health Monitoring & Application Health Checker scripts).

---

## Tools & Technologies Used
* **Containerization:** Docker (Ubuntu 22.04, `fortune-mod`, `fortunes`, `cowsay`, `netcat-openbsd`)
* **Orchestration & Networking:** Kubernetes (Minikube / Kind), Deployment, ClusterIP Service, NGINX Ingress Controller, OpenSSL (TLS Secret)
* **CI/CD:** GitHub Actions, Docker Hub
* **Automation & Scripting:** Bash (`curl`, `awk`, `top`, `free`, `df`, `ps`)

---

## How Reviewers Can Run & Test This Project

### 1. Clone the Repository
```bash
git clone [https://github.com/afeef96867-hub/accuknox-wisecow.git](https://github.com/afeef96867-hub/accuknox-wisecow.git)
cd accuknox-wisecow
```

### 2. Run Wisecow with Docker
```bash
docker build -t wisecow:latest .
docker run -d -p 4499:4499 --name wisecow wisecow:latest
curl http://localhost:4499
```

### 3. Deploy to Kubernetes with TLS
```bash
# Generate self-signed TLS certificate and Kubernetes secret
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout tls.key -out tls.crt \
  -subj "/CN=wisecow.local/O=wisecow"
kubectl create secret tls wisecow-tls --key tls.key --cert tls.crt

# Apply Deployment, Service, and Ingress manifests
kubectl apply -f k8s/
kubectl get pods,svc,ingress

# Map wisecow.local to your cluster IP in /etc/hosts, then test HTTPS
curl -k [https://wisecow.local](https://wisecow.local)
```

### 4. Run Problem Statement 2 Scripts
```bash
chmod +x scripts/system_health.sh scripts/app_health.sh

# System Health Monitor (CPU, Memory, Disk, Processes)
./scripts/system_health.sh

# Application Health Checker (HTTP UP/DOWN status)
./scripts/app_health.sh [https://wisecow.local](https://wisecow.local)
./scripts/app_health.sh http://localhost:9999
```

---

## Verified Outputs

task1

### Kubernetes Pods Status (`kubectl get pods`)
```text
NAME                                  READY   STATUS    RESTARTS   AGE
wisecow-deployment-7b9464bb74-6drql   1/1     Running   0          3m59s
wisecow-deployment-7b9464bb74-mxrx4   1/1     Running   0          4m5s
```

### Wisecow HTTPS Output (`curl -k https://wisecow.local`)
```text
<pre> _______________________________________
< You will have a very pleasant surprise >
 ---------------------------------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||</pre>
```
task 2
### System Health Monitoring Output (`./scripts/system_health.sh`)
```text
[2026-12-26 09:26:38] [INFO] Metrics -> CPU: 4% | Memory: 29% | Disk: 2% | Processes: 139
```

### Application Health Checker Output (`./scripts/app_health.sh`)
```text
[2026-12-26 09:27:12] [UP] [https://wisecow.local](https://wisecow.local) is functioning correctly (HTTP Status: 200)
[2026-12-26 09:27:13] [DOWN] http://localhost:9999 is unavailable or not responding (HTTP Status: 000)
```

### CI/CD Pipeline (`.github/workflows/ci-cd.yaml`)
* Every push to `main` automatically builds and pushes the Docker image to Docker Hub, spins up a **Kind** Kubernetes cluster, applies `k8s/`, and verifies the rollout.
* Live build and deployment logs are available in the **Actions** tab of this repository.
