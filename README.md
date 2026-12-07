# DevSecOps CI/CD Pipelines — Multi-Stage IaC Automation

![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)
![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-0078D7?style=for-the-badge&logo=azure-devops&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)

Reusable, trunk-based **DevSecOps CI/CD Pipeline Templates** for Terraform & Cloud Infrastructure, implementing automated validation, SAST/IaC security scanning, FinOps cost estimation, gated production deployment, and scheduled drift detection.

---

## Pipeline Architecture

```mermaid
flowchart LR
    Commit["Trunk Push / PR"] --> Validate["Stage 1: Format & Validate"]
    Validate --> Security["Stage 2: Security Scan (tfsec / Checkov)"]
    Security --> Cost["Stage 3: Cost Estimation (Infracost)"]
    Cost --> Approval{"Manual Approval Gate"}
    Approval -->|Approved| Apply["Stage 4: Terraform Apply"]
    Apply --> Drift["Stage 5: Scheduled Drift Detection"]
```

---

## Repository Structure

```text
devsecops-cicd-pipelines/
├── .github/
│   └── workflows/
│       └── terraform-devsecops.yml
├── azure-pipelines/
│   └── azure-pipelines-iac.yml
├── scripts/
│   └── validate-and-scan.ps1
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

```powershell
# Run local pre-commit validation & security scan
./scripts/validate-and-scan.ps1 -WorkingDir "./environments/nonprod"
```
