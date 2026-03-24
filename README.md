# SSL/TLS Certificate Renewal Automation

Automated certificate lifecycle management system built on Windows Server 2022, simulating enterprise-grade tools like Venafi Trust Protection Platform.

## The Problem

In large enterprises managing thousands of SSL/TLS certificates manually, expired certificates cause:
- **Service outages** affecting business operations
- **Security vulnerabilities** and compliance failures
- **Audit risks** in regulated industries (pharma, finance, healthcare)

A single expired certificate can take down a critical internal application — and at scale, manual tracking is simply not viable.

## What This Does

- Scans all certificates on the machine automatically
- Flags certificates expiring within **30 days** (warning) and **7 days** (critical)
- Renews flagged certificates automatically without human intervention
- Deploys renewed certificates to IIS web server bindings
- Runs daily via Windows Task Scheduler — fully hands-off

## Tech Stack

| Tool | Role |
|------|------|
| Windows Server 2022 | Server environment |
| AD CS (Active Directory Certificate Services) | Internal Certificate Authority |
| IIS (Internet Information Services) | Endpoint web server |
| PowerShell | Automation engine |
| Windows Task Scheduler | Daily scheduling |
| Venafi TLS Protect Cloud | Enterprise certificate management (trial) |

## Enterprise Impact

At a company managing **1,000+ certificates** across internal applications:
- Eliminates manual tracking and renewal effort entirely
- Ensures **zero expiry incidents**
- Scales to any number of certificates with no additional manpower
- Directly supports **compliance and audit requirements** in regulated environments like pharma or finance

## Screenshots

### Get Certificates in Machine
![Get Certificate](assets/GetCerts.PNG)

### Renewal Script Output
![Renewal Output 1](assets/renew-cert-bulk.PNG)
![Renewal Output](assets/renew-cert-bulk2.PNG)

### Task Scheduler — Daily Automation
![Task Scheduler](assets/task-scheduler.PNG)

### IIS HTTPS Binding
![IIS Binding](assets/demosite-bindings.PNG)

### Venafi TLS Protect Cloud Dashboard
![Venafi Dashboard](assets/venafi-cloud-dashboard.PNG)

## Usage

```powershell
# Generate test certificates
.\scripts\generate-test-certs.ps1

# Run renewal check
.\scripts\renew-cert.ps1
```

## Note

This is a proof-of-concept built to demonstrate the core mechanics of enterprise certificate lifecycle automation. Production environments would additionally involve CA hierarchies, ITSM integrations, policy enforcement, and tools like Venafi TPP at full scale.