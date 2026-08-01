# Scripts

Add any automation you write here — e.g. a shell script that spins up the lab stack,
sends the test payloads with `curl`, or parses the ModSecurity audit log for rule IDs.

Suggested starting points:
- `setup-lab.sh` — installs Apache2, MariaDB, DVWA, ModSecurity, and the OWASP CRS end-to-end
- `run-tests.sh` — sends the benign, SQLi, XSS, and Command Injection requests and prints the HTTP response codes
- `parse-audit-log.py` — extracts matched rule IDs and timestamps from `modsec_audit.log`

Keep anything you actually ran here, even if rough — that's what shows this was real, hands-on work over the month rather than something written up after the fact.
