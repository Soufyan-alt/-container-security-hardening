# Container Security & Hardening with Trivy & Distroless

An advanced DevSecOps project focused on securing Docker containers. This project demonstrates how to detect critical vulnerabilities (CVEs) in outdated base images and remediate them using Google Distroless images and multi-stage builds.

## 🛠️ Tech Stack & Tools

Technologies and tools used in this project:

### 💻 Operating Systems
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
<br>
![Ubuntu](https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)

### ☁️ Virtualization & Containers
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

### 🛡️ Container Security Tools
![Trivy](https://img.shields.io/badge/Trivy-AquaSecurity-blue?style=for-the-badge&logo=security)
<br>
![Google Distroless](https://img.shields.io/badge/Google_Distroless-Logos-gray?style=for-the-badge&logo=google)

---

## 🚀 How This Demonstrates My Skills (Before vs. After)

1. **The Vulnerable State:** Initially, we built a container using an outdated base image (`node:16-alpine`), which triggered multiple **CRITICAL** and **HIGH** CVE warnings during the **Trivy** scan.
2. **The Hardened State:** We remediated the risks by implementing a **Multi-stage Build** and migrating the production environment to **Google's Distroless Node.js Image**, which strips away unnecessary OS packages (like package managers and shells), effectively lowering the attack surface.
