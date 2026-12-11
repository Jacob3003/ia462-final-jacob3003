# Trivy Integration Challenges and Solutions

## 1. Identifying the Correct Docker Image

Challenge: An initial Docker build attempt failed because a Dockerfile was not present at the repository root.

Solution: The existing locally available image, ia462-hardened-app:1.0, was used for the Trivy integration instead.

## 2. Vulnerability Database Availability

Challenge: Trivy requires access to its vulnerability database to perform vulnerability checks. Downloading or updating this database requires network access.

Solution: Network access was available, allowing Trivy to download the vulnerability database and continue scanning.

## 3. Making Scans Repeatable

Challenge: Manually entering long scan commands can lead to inconsistent options and report locations.

Solution: A reusable script named scan-image.sh was created. It accepts an image name, runs Trivy, and saves the report in the project's evidence directory.

## 4. Reviewing Vulnerability Severity

Challenge: The scan produced findings with different severity levels.

Solution: The scan was configured to focus on HIGH and CRITICAL findings. The recorded scan identified 56 HIGH findings and 0 CRITICAL findings in the tested image.

## 5. Connecting Scanning with Image Signing

Challenge: Vulnerability scanning and image signing provide different security protections. A signed image is not necessarily vulnerability-free.

Solution: Trivy is used as a vulnerability-review step before the Section 5 Cosign signing and verification process. Separate evidence is retained for both activities.

## 6. Current Integration Limitation

The scan is currently launched manually using the provided shell script. It is not yet an automatic CI/CD pipeline gate.

A future improvement would be to run Trivy during the build workflow and define a policy for handling HIGH and CRITICAL findings before release.

## Conclusion

The Trivy integration demonstrates how an open-source security tool can strengthen a container security workflow. Trivy provides vulnerability visibility, while the Section 5 Cosign process provides separate image-signing and verification evidence.
