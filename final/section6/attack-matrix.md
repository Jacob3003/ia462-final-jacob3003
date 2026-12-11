IA 462 Section 6 - MITRE ATT&CK Threat Matrix

1.Purpose

This document maps selected MITRE ATT&CK techniques to the IA 462 lab environment. The purpose is to identify potential attack behaviors, describe available detection methods, document existing security controls, and identify residual risks.

The environment includes an Ubuntu Linux host, a Windows 10 host, and a hardened Docker application.

The techniques below represent potential threats to the environment. They are not claims that every technique was executed or observed during testing.

2. MITRE ATT&CK Technique Mapping

| ATT&CK ID | Technique | Platform | Detection Method | Existing Security Control |
|---|---|---|---|---|
| T1059.001 | PowerShell | Windows | Sysmon process creation events and PowerShell script-block logging | Sysmon monitoring, Microsoft Defender, Sigma rules |
| T1059.004 | Unix Shell | Linux | Review shell activity, authentication logs, and process activity | SSH hardening, Linux permissions, Lynis auditing |
| T1110 | Brute Force | Linux / Windows | Repeated authentication failures | PAM faillock, Windows Security auditing |
| T1078 | Valid Accounts | Linux / Windows | Unexpected successful logins and unusual account activity | SSH key authentication, root login disabled, account auditing |
| T1136.001 | Create Account: Local Account | Windows | Security Event ID 4720 | Windows Security auditing and Sigma detection |
| T1053.005 | Scheduled Task/Job: Scheduled Task | Windows | Task creation and modification events | Sysmon monitoring and Windows event logging |
| T1547.001 | Boot or Logon Autostart Execution: Registry Run Keys / Startup Folder | Windows | Registry modification | No dedicated registry autorun control documented; Sysmon monitoring provides visibility |

3.Detection and Monitoring Sources

The following sources support detection across the lab environment:

Ubuntu Linux
-Authentication events in /var/log/auth.log.
-System activity in /var/log/syslog.
-SSH access attempts and authentication failures.
-Lynis security audit findings.
-Review of user accounts and permissions.

Windows 10
-Windows Security event log.
-Sysmon Operational event log.
-PowerShell Operational event log.
-Microsoft Defender detections.
-Windows Firewall activity.

Docker
-Container startup and shutdown logs.
-Docker daemon configuration.
-Container inspection results.
-Runtime security settings.
-Seccomp and capability restrictions.

4.Existing Security Controls

The project implements several controls that help reduce the risks associated with the mapped techniques:

1.Linux SSH hardening disables root login and password-based SSH authentication.
2.PAM faillock configuration limits repeated authentication failures.
3.Linux file permissions and umask settings reduce unauthorized access.
4.Microsoft Defender provides antivirus and real-time protection.
5.Windows Firewall restricts unsolicited inbound traffic.
6.SMBv1 is disabled.
7.Sysmon collects process and system activity.
8.Sigma rules provide examples of suspicious Windows activity detection.
9.Docker containers run as a non-root user.
10.Docker runtime restrictions include a read-only filesystem, dropped capabilities, and no-new-privileges.
11.A custom seccomp profile restricts selected system calls.
12.Cosign signing and verification evidence supports container artifact integrity.

5.Residual Risks and Limitations

Security controls reduce risk but do not eliminate every attack possibility.

Residual Risk

Potential Impact

Recommended Improvement

Compromised legitimate credentials

Unauthorized access using valid accounts

Enforce multifactor authentication and monitor unusual logins

Sophisticated PowerShell abuse

Malicious activity may resemble legitimate administration

Improve script-block monitoring and alert correlation

Undetected Linux shell activity

Attackers may operate through legitimate commands

Centralize audit and authentication logs

Unauthorized scheduled tasks

Persistence after initial compromise

Monitor task creation and configuration changes

Container vulnerabilities

Container compromise or attempted escape

Regularly scan images and update dependencies

Log deletion or tampering

Loss of forensic evidence

Forward logs to protected centralized storage

Limited automated alert correlation

Related events may not be recognized quickly

Deploy and configure a SIEM platform

6.MITRE ATT&CK Reference

The technique identifiers and names in this document follow the MITRE ATT&CK Enterprise knowledge base.

Reference: https://attack.mitre.org/

7.Conclusion

This matrix connects potential attack techniques to the security controls implemented in the IA 462 environment. It identifies where Linux hardening, Windows monitoring, Docker runtime restrictions, and security auditing provide defensive coverage.

The matrix also identifies residual risks and recommends additional controls for improving detection and response.

A production deployment should continuously update its ATT&CK mappings as threats, system configurations, and defensive capabilities change.

