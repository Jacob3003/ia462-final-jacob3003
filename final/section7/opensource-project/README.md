# Open-Source Security Tool Integration: Trivy

## Project Overview

This project integrates Trivy, an open-source vulnerability scanner, into the IA462 Docker security project. Trivy scans container images for known vulnerabilities in operating-system packages and application dependencies.

## Why Trivy Was Selected

Trivy was selected because it provides practical vulnerability scanning for Docker images and produces readable reports that help identify security issues before deployment.

## Requirements

- Docker Engine
- Trivy vulnerability scanner
- A locally available Docker image
- Network access when Trivy needs to download its vulnerability database

## Tested Docker Image

ia462-hardened-app:1.0

## How to Run

From the repository root, execute:

    bash final/section7/opensource-project/scan-image.sh ia462-hardened-app:1.0

The script saves its report to:

    final/section7/opensource-project/evidence/trivy-scan.txt

## Evidence

The screenshots directory contains evidence of Trivy installation, image inspection, vulnerability scanning, and scan-script execution.

The evidence directory contains the saved vulnerability report.

The recorded scan identified 56 HIGH vulnerabilities and 0 CRITICAL vulnerabilities in the tested Debian 13.8 image. These findings should be reviewed and addressed where applicable.

## Integration with Section 5

The intended security workflow is:

1. Build the hardened Docker image.
2. Scan the image using Trivy.
3. Review and remediate applicable vulnerability findings.
4. Use the Section 5 Cosign process to sign and verify the image.
5. Retain the scan and signing evidence.

Trivy is currently run manually through the supplied script. It is not yet an automatically triggered CI/CD pipeline stage.

## Limitations

A vulnerability scan identifies known vulnerabilities but does not guarantee that an image is completely secure. Results should be reviewed regularly as packages and vulnerability databases change.

## Forking

This subproject is stored in the IA462 GitHub repository and can be copied or forked along with the repository, subject to the repository's visibility and licensing.
