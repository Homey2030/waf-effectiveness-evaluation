# Evaluating WAF Rule Effectiveness Against Common Attacks

**Blue Team — Defensive Security Project**
A practical evaluation of ModSecurity and the OWASP Core Rule Set (CRS), tested against SQL Injection, Cross-Site Scripting, and OS Command Injection using DVWA as the target application.

**Author:** Homey Samuel Kweku Asamoah
**Index Number:** FCM.41.018.149.23
**Course:** CY375 — Network Monitoring, Security and Auditing
**Institution:** University of Mines and Technology, Tarkwa

---

## Summary

This project builds an isolated lab (Kali Linux / VMware) running Apache2, MariaDB, and Damn Vulnerable Web Application (DVWA), fronted by ModSecurity and the OWASP Core Rule Set. Three attack categories — SQL Injection, XSS, and Command Injection — were tested against the WAF, alongside a benign control request, to measure real detection and blocking effectiveness rather than relying on vendor claims.

**Result:** 3/3 attacks detected and blocked (100% detection/blocking rate in this test set), with the benign request unaffected. Full methodology, results, and analysis are in the final report.

## Tools Used

| Tool | Purpose |
|---|---|
| Kali Linux (VMware) | Lab host / attacker console |
| Apache2 | Web server |
| MariaDB | Database server |
| DVWA | Intentionally vulnerable target application |
| ModSecurity v2 | WAF engine (Apache module) |
| OWASP Core Rule Set (CRS) | WAF detection rules |

## Repository Structure

```
waf-effectiveness-evaluation/
├── README.md
├── .gitignore
├── docs/
│   └── WAF_Effectiveness_Report.pdf   ← final report (PDF copy)
├── configs/
│   ├── dvwa-db-setup.sql              ← DVWA database provisioning
│   ├── mariadb-secure-installation.md ← MariaDB hardening steps
│   └── modsecurity-crs-setup.md       ← ModSecurity + OWASP CRS setup
├── scripts/                           ← setup / automation scripts
└── evidence/
    └── screenshots/                   ← figures referenced in the report
```

## How to Run / Reproduce

1. Provision a Kali Linux VM (VMware or similar) with Apache2 and MariaDB installed.
2. Run the database setup in `configs/dvwa-db-setup.sql` to create the DVWA database, user, and privileges.
3. Follow `configs/mariadb-secure-installation.md` to harden the MariaDB installation.
4. Clone [DVWA](https://github.com/digininja/DVWA) into the Apache web root and complete first-run setup, pointing it at the database created in step 2. Set DVWA's security level to **low**.
5. Follow `configs/modsecurity-crs-setup.md` to install ModSecurity, enable the `security2` module, and integrate the OWASP Core Rule Set.
6. Verify the setup:
   ```bash
   apache2ctl -M | grep security      # expect: security2_module (shared)
   sudo apache2ctl configtest         # expect: Syntax OK
   ```
7. Submit the test payloads (see the final report, Chapter 5, for the exact payloads used for SQL Injection, XSS, and Command Injection) and check `/var/log/apache2/modsec_audit.log` for the matching rule IDs and blocked responses.

## Evidence

Screenshots referenced as Figures 1–16 in the report are in `evidence/screenshots/`, in the same order they appear in the report (Apache config → MariaDB → DVWA deployment → ModSecurity/CRS install → attack test results and audit logs).

## Report

The full report — including the literature review, methodology, lab architecture diagram, implementation steps, results, MITRE ATT&CK / OWASP Top 10 mapping, and recommendations — is in [`docs/WAF_Effectiveness_Report.pdf`](docs/WAF_Effectiveness_Report.pdf).

## Notes

All testing was performed against a local, isolated lab instance only. No external, third-party, or production system was targeted. Credentials used in the configuration files are lab-only placeholder values.
