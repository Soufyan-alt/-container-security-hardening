# Container Hardening & Vulnerability Remediation Report

This document outlines the security analysis, automated detection, and hardening strategies applied to secure our containerized environment.

## 1. What is the Security Vulnerability?
The project addresses the critical risk of **Vulnerable Base Images** and **Software Component Vulnerabilities (CVEs)** inside Docker containers.
* **The Risk:** Utilizing un-hardened or outdated base images (such as standard legacy language runtimes) bundles unnecessary OS utilities, tools (like `apk`, `apt`), and outdated libraries. If an attacker gains initial access, they can leverage these utilities or exploit known operating system vulnerabilities to compromise the host kernel or perform lateral movement within the production infrastructure.

## 2. Automated Detection (Container Scanning)
To identify vulnerabilities automatically before runtime, we integrated **Trivy** (a comprehensive and versatile security scanner for containers). 

Trivy inspects the application package dependencies and the underlying OS packages against the global CVE databases. 

### 🛡️ Automated Scan Analysis
During the initial scan of the vulnerable target image (`node:16-alpine`), Trivy successfully uncovered multiple active software threats, tracking specific package flaw identifiers including:
* **Path Traversal Vulnerabilities:** Found inside core archiving utilities (e.g., `node-tar` via `CVE-2026-29786` and `tar` via `CVE-2026-31802`).
* **Denial of Service (DoS):** Discovered within underlying packet handling and processing utilities.

## 3. How it is Remediated (Container Hardening)
To fully mitigate the discovered vulnerabilities and reduce our attack surface to the absolute minimum, we implemented a two-fold hardening strategy:

1. **Multi-Stage Builds:** We separated the build environment from the execution environment. Dependencies and building tools are isolated strictly within the first stage (`node:20-alpine AS builder`).
2. **Google Distroless Migration:** The compiled application artifacts are transferred into a production-ready **Google Distroless Image** (`gcr.io/distroless/nodejs20`). 
   * **Why Distroless?** Distroless images contain only your application and its runtime dependencies. They do not contain package managers, shells (`bash`, `sh`), or any other programs you would expect to find in a standard Linux distribution.
3. **The Result:** All **CRITICAL** and **HIGH** severity OS-level vulnerabilities were completely eliminated from the production deployment stage.
