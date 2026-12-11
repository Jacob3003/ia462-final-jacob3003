# IA462 Final Project
## Advanced Operating ity and Administration

This repository contains my final project demonstrating Linux and Windows
host hardening, Docker security, container verification, image signing,
threat hunting, and open-source security tool integration.

## Project Sections

### Section 1 - Linux Host Hardening
Linux security configuration, SSH hardening, PAM authentication controls,
umask configuration, and Lynis audit evidence.

### Section 2 - Windows Baseline and Event Log Analysis
Microsoft Defender, Windows Firewall, SMBv1 security settings, Sysmon,
Windows event logs, and detection rules.

### Section 3 - Docker Hardened Build
Hardened Dockerfile, non-root execution, seccomp, and daemon security
configuration.

### Section 4 - Docker Runtime Security
Container inspection, Docker Bench results, runtime verification,
and security findings.

### Section 5 - Container Image Signing
Cosign image signing, image digest evidence, and signature verification.

### Section 6 - Threat Hunting and Incident Response
Threat-hunting queries, Sigma detection rules, attack matrix,
logging documentation, and incident response procedures.

### Section 7 - Open-Source Security Integration
Trivy vulnerability scanning, scan script, vulnerability report,
screenshots, and integration challenges.

## Repository Structure

All final project deliverables are organized under the `final/` directory.
Each section contains its corresponding configuration files, documentation,
and supporting evidence.

## Open-Source Integration

The project integrates Trivy to scan the hardened Docker image for known
vulnerabilities. The scan is performed before the image-signing and
verification activities documented in Section 5.

## Purpose

This project demonstrates practical operating system security,
container hardening, monitoring, vulnerability assessment,
and secure software delivery practices.
