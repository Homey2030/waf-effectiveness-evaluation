# ModSecurity + OWASP Core Rule Set Setup

## 1. Install and enable ModSecurity

ModSecurity ships as the Apache `security2` module. After installation, verify it loaded:

```bash
apache2ctl -M | grep security
# Expected: security2_module (shared)
```

## 2. Install the OWASP Core Rule Set

```bash
sudo apt install modsecurity-crs -y
```

This provides detection rule groups for, among other categories:

- SQL Injection — `REQUEST-942-APPLICATION-ATTACK-SQLI.conf`
- Cross-Site Scripting (XSS) — `REQUEST-941-APPLICATION-ATTACK-XSS.conf`
- Remote Command Execution / Command Injection — `REQUEST-932-APPLICATION-ATTACK-RCE.conf`
- Local/Remote File Inclusion

## 3. Include the CRS in the ModSecurity configuration

Ensure the CRS setup and rule files are included from your ModSecurity config (typically `/etc/modsecurity/modsecurity.conf` and the CRS `crs-setup.conf` / rule includes under `/usr/share/modsecurity-crs/`).

## 4. Validate the configuration

```bash
sudo apachectl -t
# Expected: Syntax OK
sudo systemctl reload apache2
```

## 5. Confirm blocking behaviour

Submit a known-bad test payload (see the final report, Chapter 5, for exact payloads) and confirm:

- The application returns `HTTP 403 Forbidden`
- The corresponding rule ID appears in `/var/log/apache2/modsec_audit.log`

## Rule IDs observed during testing

| Attack | Rule ID(s) |
|---|---|
| SQL Injection | 942100 |
| XSS | 941100, 941110, 941160 |
| Command Injection | 932100, 932160 |
