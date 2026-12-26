cd /mnt/c/Users/HP/accuknox-wisecow

cat << 'EOF' > README.md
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


2. Run Wisecow with Docker
Bash
docker build -t wisecow:latest .
docker run -d -p 4499:4499 --name wisecow wisecow:latest
curl http://localhost:4499




3 Deploy to Kubernetes with TLS
Bash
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






4. Run Problem Statement 2 Scripts
Bash
chmod +x scripts/system_health.sh scripts/app_health.sh

# System Health Monitor (CPU, Memory, Disk, Processes)
./scripts/system_health.sh

# Application Health Checker (HTTP UP/DOWN status)
./scripts/app_health.sh [https://wisecow.local](https://wisecow.local)
./scripts/app_health.sh http://localhost:9999


Kubernetes Pods Status (kubectl get pods)

Wisecow HTTPS Output (curl -k https://wisecow.local)


ystem Health Monitoring Output (./scripts/system_health.sh)

Application Health Checker Output (./scripts/app_health.sh)


