
# IA 462 Section 6 - Threat Hunting

## 1. Purpose

Threat hunting is a proactive security activity used to identify suspicious behavior that may not trigger an existing security alert. The goal is to examine system activity, authentication records, process execution, and network connections to identify indicators of compromise.

This document describes two threat-hunting techniques for the IA 462 lab environment. The techniques use the Ubuntu Linux host and Windows 10 host configured in the earlier project sections.

These are proposed hunting procedures. The commands and queries are intended for investigation and should be run against the appropriate host when performing a hunt.

## 2. Hunt One - Suspicious Authentication and Account Activity

### Objective

Identify possible brute-force attempts, unauthorized account creation, and unexpected successful logins on Linux and Windows systems.

### MITRE ATT&CK References

- T1110 - Brute Force
- T1078 - Valid Accounts
- T1136.001 - Create Account: Local Account

### Data Sources

**Ubuntu Linux**
- `/var/log/auth.log`
- SSH authentication records
- Local account information
- PAM authentication events

**Windows 10**
- Windows Security event log
- Event ID 4624 - Successful logon
- Event ID 4625 - Failed logon
- Event ID 4720 - User account created

### Linux Hunting Commands

Review recent authentication activity:

```bash
sudo grep -Ei "failed password|invalid user|accepted publickey|session opened" /var/log/auth.log | tail -100
```

Review recent account information:

```bash
getent passwd
```

Review recent failed SSH authentication attempts:

```bash
sudo grep -i "failed password" /var/log/auth.log | tail -50
```

### Windows Hunting Query

Run the following in elevated PowerShell to review successful and failed logons:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624,4625
    StartTime = (Get-Date).AddDays(-7)
} | Select-Object TimeCreated, Id, ProviderName, Message |
Format-List
```

Search for local account creation events:

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4720
    StartTime = (Get-Date).AddDays(-7)
} | Select-Object TimeCreated, Id, Message |
Format-List
```

### Suspicious Indicators

- Repeated failed authentication attempts.
- Successful logins following numerous failures.
- Logins from unfamiliar source addresses.
- Unexpected local user account creation.
- Account activity outside normal administrative practices.

### Investigation and Response

1. Identify the affected account and host.
2. Review the timestamps and source addresses associated with the events.
3. Determine whether the activity matches an authorized administrative action.
4. Preserve relevant authentication logs.
5. If unauthorized access is suspected, disable or restrict the affected account and investigate the system.
6. Document findings and recommend additional authentication controls.

## 3. Hunt Two - Suspicious Process Execution and Persistence

### Objective

Identify suspicious command execution, PowerShell activity, scheduled task creation, and other activity that could indicate an attacker attempting to maintain access to a system.

### MITRE ATT&CK References

- T1059.001 - PowerShell
- T1059.004 - Unix Shell
- T1053.005 - Scheduled Task
- T1547.001 - Registry Run Keys / Startup Folder

### Data Sources

**Windows 10**
- Sysmon Operational event log
- Windows Security event log
- PowerShell operational event log
- Process creation and scheduled task activity

**Ubuntu Linux**
- Authentication logs
- Shell history, when available
- Process activity
- Scheduled cron jobs

### Windows Hunting Commands

Review Sysmon process creation events (Event ID 1):

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Sysmon/Operational'
    Id = 1
    StartTime = (Get-Date).AddDays(-7)
} | Select-Object TimeCreated, Id, Message |
Format-List
```

Review PowerShell script-block logging (Event ID 4104):

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-PowerShell/Operational'
    Id = 4104
    StartTime = (Get-Date).AddDays(-7)
} | Select-Object TimeCreated, Id, Message |
Format-List
```

Review scheduled tasks:

```powershell
Get-ScheduledTask |
Select-Object TaskName, TaskPath, State |
Format-Table -AutoSize
```

### Linux Hunting Commands

Review running processes:

```bash
ps aux --sort=-%cpu | head -20
```

Review scheduled cron jobs:

```bash
sudo ls -la /etc/cron.d/
sudo crontab -l
```

Review system-wide scheduled services:

```bash
systemctl list-timers --all
```

### Suspicious Indicators

- Encoded or obfuscated PowerShell commands.
- Unexpected PowerShell or shell execution.
- Processes launched from unusual directories.
- Newly created or modified scheduled tasks.
- Unexpected cron jobs or systemd timers.
- Unusual process activity that does not match normal system operations.

### Investigation and Response

1. Identify the suspicious process, command line, and parent process.
2. Review associated Sysmon and PowerShell events.
3. Check whether the process or scheduled task was authorized.
4. Preserve relevant event logs and configuration information.
5. Isolate an affected system if malicious activity is confirmed.
6. Remove unauthorized persistence mechanisms after preserving evidence.
7. Document the investigation and recommend additional monitoring.

## 4. Tools and Security Controls

The following project controls support these threat hunts:

| Security Tool or Control | Hunting Purpose |
|---|---|
| Linux SSH hardening | Helps identify unauthorized remote access attempts. |
| PAM faillock | Limits repeated authentication failures. |
| Linux authentication logs | Records authentication activity. |
| Microsoft Defender | Provides antivirus and real-time protection. |
| Windows Security auditing | Records account and authentication events. |
| Sysmon | Records process creation and system activity. |
| Sigma detection rules | Provides reusable detection logic for suspicious activity. |

## 5. Limitations

Threat hunting depends on available logs, enabled audit policies, and sufficient log retention. Missing events, incomplete command-line logging, and deleted or modified logs can limit an investigation.

A suspicious event does not automatically prove malicious activity. Investigators should correlate multiple data sources and verify whether activity was authorized before taking action.

## 6. Conclusion

These two threat-hunting techniques provide a proactive approach to identifying suspicious authentication, account creation, process execution, and persistence activity.

Combining Linux authentication logs, Windows Security events, Sysmon telemetry, and existing security controls improves visibility across the IA 462 lab environment. Regular hunting and correlation of these records can help identify threats that may not be detected by individual security alerts.
