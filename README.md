# 🚀 Secure CI/CD Pipeline for Spring Boot on AWS EKS

## 📌 Overview

This project demonstrates a **secure, end-to-end CI/CD pipeline** for deploying a Spring Boot application to Amazon EKS using modern DevSecOps practices.

It includes:

* Build and containerization
* Vulnerability scanning
* Image signing
* Secure image deployment using digests
* Helm-based Kubernetes deployment
* Self-hosted Azure DevOps agent

---

## 🏗️ Architecture

```
Developer → Git Push → Azure DevOps Pipeline → Docker Build → ECR
                                                ↓
                                           Trivy Scan
                                                ↓
                                           Cosign Sign
                                                ↓
                                            Helm Deploy
                                                ↓
                                             AWS EKS
```

---

## ⚙️ Tech Stack

* CI/CD: Azure DevOps Pipelines
* Containerization: Docker
* Registry: AWS ECR
* Orchestration: Kubernetes (EKS)
* Packaging: Helm
* Security:

  * Trivy (vulnerability scanning)
  * Cosign (image signing)
* Runtime: Spring Boot (Java 17)

---

## 🔐 Security Features

### ✅ Image Scanning

* Uses Trivy to scan:

  * OS packages
  * Java dependencies (JAR)
* Fails pipeline on critical vulnerabilities

---

### ✅ Image Signing

* Uses Cosign with private key
* Signs images stored in ECR

```bash
cosign sign --key cosign.key <image>
```

---

### ✅ Immutable Deployments

* Uses image **digest** instead of tag:

```
image: repo/app@sha256:abc123...
```

Benefits:

* Prevents image tampering
* Guarantees reproducibility
* Enables secure rollbacks

---

## 🔁 CI/CD Pipeline Stages

### 1. Build

* Maven build
* Produces `app.jar`

---

### 2. Docker Build

```bash
docker build -t app .
```

---

### 3. Scan (Trivy)

```bash
trivy image app
```

---

### 4. Push to ECR

```bash
docker push <aws_account>.dkr.ecr.<region>.amazonaws.com/app
```

---

### 5. Sign Image (Cosign)

```bash
cosign sign --key cosign.key <image>
```

---

### 6. Deploy with Helm

```bash
helm upgrade --install insurance-app \
  --namespace insurance-app \
  --set image.repository=<repo> \
  --set image.digest=<digest>
```

---

## 🐳 Docker Configuration

```dockerfile
FROM eclipse-temurin:17-jdk

WORKDIR /app
COPY target/*.jar app.jar

ENTRYPOINT ["java","--add-opens=java.base/java.io=ALL-UNNAMED","-jar","app.jar"]
```

---

## ☸️ Kubernetes Deployment

* Managed with Helm
* Uses:

  * Deployment
  * Service
* Configurable via `values.yaml`

---

## 🧠 Key Design Decisions

### 🔹 Use of Commit SHA as Image Tag

* Ensures traceability
* Maps image directly to source code

---

### 🔹 Use of Image Digest

* Prevents mutable tags
* Guarantees exact image is deployed

---

### 🔹 Self-hosted Agent

* Full control over environment
* Pre-installed tools (Docker, AWS CLI, kubectl)



