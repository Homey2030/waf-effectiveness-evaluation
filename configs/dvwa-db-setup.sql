-- DVWA database provisioning
-- Lab-only credentials. Replace 'dvwa123' with your own local value —
-- never reuse this password outside an isolated lab environment.

CREATE DATABASE dvwa;

CREATE USER 'dvwa'@'localhost'
IDENTIFIED BY 'dvwa123';

GRANT ALL PRIVILEGES
ON dvwa.*
TO 'dvwa'@'localhost';

FLUSH PRIVILEGES;
