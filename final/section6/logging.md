# IA 462 Section 6 - Centralized Logging and SIEM Design

## 1. Purpose

This document describes a centralized logging design for the IA 462 environment. It collects security events from the Ubuntu Linux host, Windows host, and hardened Docker application and forwards them to a centralized Security Information and Event Management (SIEM) platform.


A real SIEM deployment is not required for this project. This document describes the proposed architecture and monitoring configuration

## 2. Log Collection Architecture

```text
Ubuntu Linux Host --------\
                           \
Windows 10 Host -------------> Centralized SIEM
                           /       |
Docker Application -------/        |
                                   +-- Log ingestion
                                   +-- Event normalization
                                   +-- Correlation
                                   +-- Alerting
                                   +-- Security dashboards

## 3. Log Sources

The centralized logging design uses three primary sources:

### Ubuntu Linux Host
- Authentication and login activity
- SSH access attempts
- System service events
- System and kernel messages

### Windows 10 Host
- Windows Security event log
- Windows Defender events
- Windows Firewall events
- Sysmon process and network activity

### Docker Application
- Container startup and shutdown events
- Application access and error messages
- Container health-check results
- Docker runtime and security events


## 4. Log Collection and Forwarding

Each system forwards its security events to the centralized SIEM using an appropriate log collection method.

### Ubuntu Linux
- Collect system messages from /var/log/syslog.
- Collect authentication events from /var/log/auth.log.
- Monitor SSH login attempts and privilege escalation.
- Use a Linux log forwarding agent to transmit events securely.

### Windows 10
- Collect events from the Windows Security log.
- Collect Sysmon Operational events.
- Monitor Windows Defender and Firewall events.
- Use Windows Event Forwarding or a supported log agent.

### Docker Application
- Collect container standard output and error logs.
- Capture container lifecycle and health-check events.
- Forward Docker daemon and runtime security events.
- Include application errors and access activity.

### Secure Log Transmission
- Use encrypted transport such as TLS.
- Restrict access to log forwarding services.
- Synchronize system clocks using NTP.
- Preserve Original timestamps and source information


## 5. SIEM Monitoring and Detection

The SIEM platform analyzes collected events to identify suspicious activity and potential security incidents.

### Key Detection Scenarios

1. Multiple failed SSH login attempts followed by a successful login.
2. Repeated Windows authentication failures.
3. Unexpected administrator account creation.
4. Windows Defender detecting or quarantining malware.
5. Docker containers restarting unexpectedly.
6. Containers running with unexpected privileges.
7. Repeated application errors or unusual access patterns.

### Alert Severity

- Critical: Confirmed compromise or unauthorized privileged access.
- High: Suspicious authentication or security-control changes.
- Medium: Repeated failures or unexpected service behavior.
- Low: Informational events requiring routine review.

### Incident Response

When an alert is generated:
- Review the event details and affected system.
- Correlate related events across log sources.
- Preserve relevant logs for investigation
- Contain affected systems when necessary
- Document findings and corrective actions.


## 6. Log Retention and Review

Centralized logs must be retained and reviewed to support security monitoring, incident investigation, and compliance.

### Retention Policy
- Retain searchable security logs for at least 90 days.
- Archive important security events for up to one year.
- Protect archived logs from unauthorized modification or deletion.
- Restrict log access to authorized administrators.

### Review Schedule
- Critical and high-severity alerts: Review immediately.
- Security alerts: Review daily.
- Authentication and system activity: Review weekly.
- Log storage, forwarding, and collection health: Review monthly.

### Log Integrity
- Protect logs using access controls and file permissions.
- Use cryptographic hashes when preserving evidence.
- Record administrative access to centralized logs.
- Maintain synchronized timestamps across all systems.


## 7. Conclusion

The centralized logging and SIEM design provides a consistent approach for monitoring security events across the Ubuntu Linux host, Windows 10 host, and Docker application.

Centralized collection, secure forwarding, event correlation, alert prioritization, and defined retention policies improve visibility and support incident response.

Although a production SIEM platform was not deployed, this design establishes a foundation for future centralized security monitoring and detection engineering.

