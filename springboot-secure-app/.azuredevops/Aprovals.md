# 🔐 Deployment Approvals in CI/CD (Azure DevOps)

## 📌 Overview

This project implements **manual approval gates** in the CI/CD pipeline to ensure that deployments are controlled, secure, and compliant with best practices.

Approvals are enforced using **Environments** in Azure DevOps.

---

## 🎯 Objective

Prevent automatic deployments to critical environments by requiring **human validation** before execution.

```text
Build → Scan → Push → APPROVAL → Deploy
```

---

## ⚙️ How It Works

### 1. Deployment Job with Environment

The pipeline defines a deployment job linked to an environment:

```yaml
- deployment: DeployToDev
  displayName: Deploy to Dev
  environment: dev
  strategy:
    runOnce:
      deploy:
        steps:
          - script: kubectl apply -f k8s/
```

---

### 2. Configure Approval in Azure DevOps

Navigate to:

```text
Pipelines → Environments → dev → Approvals & checks
```

Then:

* Add one or more **Approvers**
* Save configuration

---

## ⏸️ Pipeline Behavior

When the pipeline reaches the deployment stage:

```text
✔ Build completed
✔ Security scan passed
✔ Image pushed
⏸ Waiting for approval...
```

After approval:

```text
✔ Deployment starts
✔ Application updated in Kubernetes
```

---

## 🔐 Benefits

### ✅ Security

* Prevents unverified code from reaching environments
* Ensures only approved changes are deployed

---

### ✅ Governance

* Introduces human oversight
* Enables team-based validation

---

### ✅ Compliance

* Required for regulated environments (finance, insurance, healthcare)
* Supports auditability

---

## 🧠 Design Considerations

* Approval is configured **outside YAML** (in Azure DevOps UI)
* Keeps pipeline logic clean and flexible
* Allows different rules per environment (dev, staging, prod)

---

## 🚀 Example Flow

```text
Developer pushes code
        ↓
Pipeline builds and scans image
        ↓
Image is pushed to ECR
        ↓
Pipeline pauses for approval
        ↓
Approved by authorized user
        ↓
Deployment to Kubernetes (EKS)
```

---

## 💬 Interview Explanation

> We implemented manual approval gates using Azure DevOps Environments. Each deployment stage requires explicit approval before execution, ensuring controlled releases and improving security and compliance.

---

## 🔮 Possible Enhancements

* Multi-stage approvals (Dev → Staging → Production)
* Automated gates (e.g., vulnerability threshold checks)
* Integration with change management systems
* Role-based approval policies

---

## ✅ Summary

* Approval gates control deployment flow
* Prevent unintended releases
* Improve security and governance
* Easily configured using Azure DevOps Environments

---
