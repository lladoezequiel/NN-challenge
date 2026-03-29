# 🔐 Using AWS ECR with Kubernetes imagePullSecret

## 🧠 Why this is needed

Kubernetes needs credentials to pull private images from ECR:

```text
ECR → private registry → requires auth
```

---

# 🔑 1. Create ECR Login Token

Run this:

```bash
aws ecr get-login-password \
  --region eu-west-1
```

---

# 🔐 2. Create Kubernetes Secret

```bash
kubectl create secret docker-registry ecr-secret \
  --namespace insurance-app \
  --docker-server=<AWS_ACCOUNT_ID>.dkr.ecr.eu-west-1.amazonaws.com \
  --docker-username=AWS \
  --docker-password=$(aws ecr get-login-password --region eu-west-1)
```

---

# 📦 3. Use Secret in Deployment

Add this to your deployment:

```yaml
spec:
  template:
    spec:
      imagePullSecrets:
        - name: ecr-secret
```

---

# ✅ Full Example (Deployment snippet)

```yaml
spec:
  template:
    spec:
      imagePullSecrets:
        - name: ecr-secret

      containers:
        - name: insurance-app
          image: <AWS_ACCOUNT_ID>.dkr.ecr.eu-west-1.amazonaws.com/insurance/springboot-secure-app@sha256:<IMAGE_DIGEST>
```

---

# 🔄 IMPORTANT (Token Expiration)

⚠️ ECR tokens expire every **12 hours**

👉 So you must refresh the secret regularly

---

# 🔁 Option A — Refresh manually

```bash
kubectl delete secret ecr-secret -n insurance-app

kubectl create secret docker-registry ecr-secret \
  --namespace insurance-app \
  --docker-server=<AWS_ACCOUNT_ID>.dkr.ecr.eu-west-1.amazonaws.com \
  --docker-username=AWS \
  --docker-password=$(aws ecr get-login-password --region eu-west-1)
```

---

# 🔁 Option B — Automate in pipeline (recommended)

Add step before deploy:

```bash
kubectl delete secret ecr-secret -n insurance-app || true

kubectl create secret docker-registry ecr-secret \
  --namespace insurance-app \
  --docker-server=$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com \
  --docker-username=AWS \
  --docker-password=$(aws ecr get-login-password --region $AWS_REGION)
```

---

# 🧠 Better Alternative (Production)

👉 **Do NOT use secrets at all**

Instead use:

* IAM Role for Service Accounts (IRSA)
* Node IAM Role with ECR pull access

Then Kubernetes pulls images **without secrets**

---

# 🔥 Interview Tip

> For demo environments, I use Kubernetes imagePullSecrets for ECR authentication. In production, I would use IAM roles (IRSA) to avoid managing expiring credentials.

---

# 🚀 Verify

```bash
kubectl get secrets -n insurance-app
kubectl describe pod -n insurance-app <pod>
```

Look for:

```text
Image pulled successfully
```

---
