IA 462 Section6 - Incident Response Playbook

1.Incident Overview

Scenario: Suspicious PowerShell activity on the Windows 10 host.

This playbook describes how an administrator would investigate and respond to suspicious PowerShell activity, such as encoded commands, unauthorized account creation, or unexpected administrative activity.

The objective is to identify the activity, contain the affected host, remove the cause, restore normal operations, and document lessons learned.

2.Preparation

Before an incident occurs, administrators should ensure that:
-Windows Defender and Windows Firewall are enabled.
-Sysmon is installed and collecting events.
-Windows Security auditing is enabled.
-Security and Sysmon logs are retained.
-Authorized administrators have access to incident response tools.
-Important evidence is stored securely.

Useful PowerShell commands:

Get-MpComputerStatus
Get-NetFirewallProfile
Get-Service Sysmon64
Get-WinEvent -ListLog Microsoft-Windows-Sysmon/Operational

These commands verify Defender, firewall profiles, Sysmon service status, and the availability of the Sysmon event log.

3.Detection and Analysis

The incident may be detected through suspicious PowerShell process creation, encoded commands, repeated authentication failures, or unexpected account creation.

Review recent process creation events:

Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1
} -MaxEvents 100

Search Windows Security events for account creation:

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4720
} -MaxEvents 50

Review PowerShell script-block logging events:

Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-PowerShell/Operational'
    Id = 4104
} -MaxEvents 50

The administrator should identify the affected account, process, timestamp, command line, and related events. Suspicious findings should be documented before making changes.

4.Containment

If malicious activity is confirmed, the administrator should isolate the affected host from the network when appropriate and coordinate with the incident response team.

Identify suspicious processes:

Get-Process powershell
Get-Process pwsh

Review active network connections:

Get-NetTCPConnection | Where-Object {
    $_.State -eq 'Established'
}

If a specific malicious process is confirmed, record its details and terminate it using its verified process ID:

Stop-Process -Id <confirmed-process-id> -Force

Do not terminate processes based only on their names. Preserve relevant logs and evidence before making changes whenever possible.

5.Eradication

After containment, administrators should remove the confirmed cause of the incident.

Actions may include:
-Remove unauthorized accounts after preserving relevant evidence.
-Remove malicious scheduled tasks or startup entries.
-Quarantine confirmed malicious files using approved security tools.
-Reset compromised credentials.
-Apply missing security updates.
-Run a Microsoft Defender scan.

Example commands:

Get-ScheduledTask
Get-MpThreatDetection
Start-MpScan -ScanType FullScan

Account removal or other destructive remediation should only occur after the account has been confirmed as unauthorized and evidence has been preserved.

6.Recovery

After eradication:
-Restore affected systems from a known-good state if necessary.
-Confirm Defender and firewall protection are enabled.
-Verify Sysmon is running.
-Confirm legitimate user accounts and services operate normally.
-Monitor logs for recurring suspicious activity.
-Document the recovery process.

Verification commands:

Get-MpComputerStatus
Get-NetFirewallProfile
Get-Service Sysmon64

The system should not return to normal production use until administrators are satisfied that the threat has been removed and security controls are functioning.

7.Lessons Learned

Following the incident, administrators should:
-Review how the suspicious PowerShell activity occurred.
-Determine whether existing security controls detected it promptly.
-Improve PowerShell logging and command-line auditing.
-Update Sigma detection rules when necessary.
-Review account permissions and administrative access.
-Update incident response procedures.
-Document findings and corrective actions.

8.Conclusion

This playbook provides a structured response to suspicious PowerShell activity on the Windows 10 host. Following preparation, detection and analysis, containment, eradication, and recovery helps administrators respond consistently while preserving evidence and reducing the likelihood of repeat incidents.

The playbook complements the Windows hardening, Sysmon monitoring, and Sigma detection work documented in Section 2 of this project.

