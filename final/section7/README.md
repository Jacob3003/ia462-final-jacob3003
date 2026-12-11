# Section7 - Open-Source Project Integration

This section contains the reference copy of my semester-long Docker and open-source security project.

## Integrated Security Tool

This project integrates Trivy, an open-source vulnerability scanner, to inspect the Docker image created for this project.

## Project Location

The complete Trivy subproject is located in:

final/section7/opensource-project/

See the README in that directory for installation requirements, execution instructions, integration with Section 5, scan evidence, and integration challenges.

## Evidence

The subproject includes:
- Trivy scan script
- Saved vulnerability scan report
- Screenshots of installation, image inspection, vulnerability scanning, and script execution

## Pipeline Integration

Trivy performs vulnerability scanning before the image-signing and verification activities documented in Section 5.

The scan is currently run manually. Automatic CI/CD enforcement is a future improvement.
