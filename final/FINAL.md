IA 462 Final Capstone - Security Architecture, Threat Model, and Cource-Wide Review

Reproduce

git clone https://github.com/Jacob3003/ia462-final-jacob3003.git
cd ia462-final-jacob3003
./final/bootstrap.sh
docker build -t ia462-final:reproduce -f final/section3/Dockerfile final/
./final/section3/run-hardened.sh

The project is designed to be cloned and built on a clean Ubuntu host with Docker installed.

Prerequisites

-Ubuntu Linux Host
-Git
-Docker Engine
-Network access to retrieve required base images and dependencies

Clone the repository

git clone https://github.com/Jacob3003/ia462-final-jacob3003.git
cd ia462-final-jacob3003

Build the Docker application

docker build -t ia462-final:reproduce -f final/section3/Dockerfile final/

Run the hardened container

./final/section3/run-hardened.sh

The expected result is a running container using the project's hardened runtime configuration. The grader should verify that the application is reachable using the port and access instructions defined by the project.

Reproducibility verification: The clean-host build and run commands must be tested before final submission. The final/bootstrap.sh setup script must also be included if required setup steps are necessary. Do not report reproducibility as verified until the commands have been tested on a clean environment.


1.Executive Summary
The expected result is a running container using the project's hardened runtime configuration. The grader should verify that the application is reachable using the port and access instructions defined by the project.

Reproducibility verification: The clean-host build and run commands must be tested before final submission. The final/bootstrap.sh setup script must also be included if required setup steps are necessary. Do not report reproducibility as verified until the commands have been tested on a clean environment.

2.Course-Wide Threat Model

The following table identifies ten threats relevant to a small or mid-sized organization operating Linux and Windows systems, Docker containers, and a public software repository.

| # | Threat | Affected Platform | Potential Impact | Relevant Security Controls |
|---|---|---|---|---|
| 1 | Brute-force authentication attacks | Linux and Windows | Unauthorized access through repeated login attempts | PAM faillock, Windows Security auditing, SSH hardening |
| 2 | Abuse of valid accounts or stolen credentials | Linux and Windows | Unauthorized access using legitimate credentials | SSH key authentication, root login disabled, account auditing |
| 3 | Unauthorized account creation | Windows | Creation of accounts that could provide persistent access | Windows Security Event ID 4720, account monitoring |
| 4 | Malicious PowerShell execution | Windows | Execution of unauthorized commands or scripts | Sysmon monitoring, PowerShell logging, Microsoft Defender |
| 5 | Unauthorized Unix shell activity | Linux | Execution of commands to access or modify system resources | SSH restrictions, authentication logs, Lynis auditing |
| 6 | Unauthorized scheduled tasks or cron jobs | Windows and Linux | Persistence through automatically executed commands | Sysmon monitoring, scheduled-task review, cron and systemd timer inspection |
| 7 | Registry-based startup persistence | Windows | Malicious programs executing automatically during startup or login | Sysmon monitoring and registry activity review |
| 8 | Vulnerable or malicious software dependencies | Docker and software repository | Introduction of vulnerable or untrusted software | Dependency review, image verification, vulnerability scanning |
| 9 | Container privilege escalation or excessive permissions | Docker | Unauthorized access to container or host resources | Non-root execution, dropped capabilities, read-only filesystem, seccomp |
| 10 | Log deletion or tampering | Linux, Windows, and Docker | Loss of evidence and reduced ability to detect suspicious activity | System logging, Sysmon, Windows Security logs, protected log storage |

Threat Model Limitations

These controls reduce the likelihood or impact of the listed threats, but they do not guarantee prevention. For example, Sysmon and Sigma rules depend on event collection and correct detection logic. Vulnerability scanners only identify known issues in the databases and components they inspect. Image signatures help establish image integrity and provenance, but do not prove that an image is free from vulnerabilities.

The organization should regularly review alerts, update detection rules, patch vulnerable software, and test security controls.


3.Cross-Platform Hardening Matrix

The project uses different security mechanisms across Linux, Windows, and Docker. Each platform has its own security model, but the same goals apply: restrict access, reduce privileges, monitor activity, and protect system integrity.

Security area

Linux host

Windows host

Docker container

Kernel model

Linux kernel provides process isolation, permissions, namespaces, and security modules.

Windows NT kernel provides process isolation, access tokens, security descriptors, and kernel-enforced access controls.

Containers share the host kernel while using namespaces, cgroups, and other isolation mechanisms.

Discretionary access control (DAC)

Unix ownership and permission bits control access to files and directories. The project documents a restrictive umask.

NTFS permissions and access control lists regulate access to files and system resources.

Container filesystem ownership and user permissions help restrict application access.
Mandatory access control (MAC)

AppArmor or SELinux can restrict application behavior beyond standard file permissions.

Windows Defender Application Control or AppLocker can restrict which applications are permitted to run.

Seccomp and, where configured, AppArmor or SELinux profiles restrict system calls and container behavior.

Auditing and monitoring

Linux logs, authentication records, Lynis, and osquery provide system visibility.

Windows Security logs, Microsoft Defender, and Sysmon provide endpoint visibility.

Docker logs, container inspection, runtime verification, and security scanning provide container visibility.
Hardening standard

Restrictive SSH settings, PAM faillock, file permissions, service review, and Lynis auditing.

Defender protection, Windows Firewall, SMBv1 disabled, audit policy, and Sysmon monitoring.

Multi-stage builds, digest-pinned images, non-root execution, read-only filesystems, capability restrictions, seccomp, and resource limits.

Privileged-process risk

Root privileges can allow unrestricted system changes. Administrative access should be limited and monitored.

Administrator and SYSTEM privileges can provide broad access to the operating system.

A process running as root inside a container can increase the impact of a container compromise, especially when combined with excessive capabilities or host access.

Supply-chain risk

Untrusted packages, scripts, and repositories can introduce malicious or vulnerable software.

Untrusted installers, scripts, and updates can introduce malicious software.

Vulnerable base images, application dependencies, build actions, and unsigned or unverified images can compromise deployments.

Defense-in-Depth Strategy

The project applies security at several layers:

Host security: Restrict authentication, privileges, services, and access to operating-system resources.

Endpoint security: Use Microsoft Defender, Windows Firewall, audit events, and Sysmon to improve visibility and protection.

Container security: Reduce the container's privileges, restrict its resources, and limit filesystem and system-call access.

Supply-chain security: Scan dependencies and images, review changes, and use image signing and verification.

Continuous security operations: Collect relevant events, investigate suspicious activity, and document incident-response procedures.

These layers are intended to complement one another. A failure in one control should not automatically result in unrestricted access to the entire environment.


4.Course Learning-Objective Mapping

1. Enterprise patch and policy management for Docker containers
   - Demonstrated in Sections 3 and 4 through Docker hardening, container security settings, and enterprise security policies.

2. Windows and Linux best practices against supply-chain attacks
   - Demonstrated in Sections 1, 2, and 5 through Linux hardening, Windows security controls, and supply-chain protections.

3. Supply-chain security across Windows, Linux, and Docker
   - Demonstrated in Sections 1, 2, 3, and 5 through host security, container hardening, image signing, and vulnerability scanning.

4. Software Bill of Materials (SBOM)
   - Demonstrated in Section 5 through the generated CycloneDX SBOM file (sbom.cyclonedx.json), which documents software components identified in the Docker image.

5. Vulnerability management using CI/CD
   - Demonstrated in Sections 5 and 7 through vulnerability scanning, dependency auditing, and GitHub Actions.

6. Dependency pinning, version control, and hashing
   - Demonstrated in Sections 3, 5, and 7 through digest-pinned images, Git version control, and image signing and verification.

7. Third-party security scanners in GitHub CI/CD
   - Demonstrated in Sections 5 and 7 through Trivy, scan scripts, and GitHub Actions.

These project sections show how I applied the course objectives through practical security configuration, testing, and documentation. It did help that I already had some coding under me.



5.What I Would Build Next

If this project were deployed in a production environment, I would prioritize the following improvements:

1. Expand automated security testing

I would expand the CI/CD pipeline so that 1.every pull request receives vulnerability scanning, dependency auditing, secret scanning, infrastructure/configuration checks, and policy validation. Builds that fail critical security requirements should not be promoted.

2. Deploy centralized logging and alerting

I would connect Linux, Windows, and Docker logs to a centralized SIEM platform. This would make it easier to correlate authentication events, suspicious PowerShell activity, container changes, and application behavior. Alerts would be prioritized by severity and potential business impact.

3. Strengthen enterprise access controls

I would implement centralized identity management, least-privilege administration, multi-factor authentication, managed local administrator credentials, and more comprehensive application-control policies.

4. Improve container runtime protection

I would evaluate rootless Docker, enforce image-signing verification before deployment, and apply additional runtime monitoring. Container images would be rebuilt regularly to incorporate security updates and reduce known vulnerabilities.

5. Establish continuous security validation

I would schedule regular vulnerability assessments, configuration reviews, incident-response exercises, and recove


Conclusion

This IA 462 capstone brings together operating-system security, endpoint monitoring, container hardening, enterprise policy, supply-chain protection, and continuous security operations.

The project demonstrates that effective security requires more than a single hardened configuration. It requires layered controls, reliable monitoring, secure software development practices, documented response procedures, and regular validation.

The most important lesson from this project is that security is an ongoing process. Systems, applications, dependencies, and threats change over time. Organizations must continually review their configurations, monitor their environments, and improve their security controls to maintain a defensible security posture.

