# MariaDB Secure Installation

After installing MariaDB, run the secure-installation utility:

```bash
sudo mariadb-secure-installation
```

Applied during this project:

- Enabled secure authentication for the root account
- Removed anonymous user accounts
- Disabled remote root login
- Removed the default test database

Verify the service is active:

```bash
sudo systemctl status mariadb
```

See `dvwa-db-setup.sql` for the DVWA-specific database, user, and privilege setup performed after this hardening step.
