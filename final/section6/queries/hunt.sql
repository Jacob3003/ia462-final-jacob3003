-- IA 462 Section 6 - Linux osquery threat-hunting queries

-- Hunt 1: Review local user accounts
SELECT uid, gid, username, description, directory, shell
FROM users
ORDER BY uid;

-- Hunt 2: Review SSH authorized key metadata
-- Does not display the actual private or public key material.
SELECT uid, algorithm, options, comment, key_file
FROM authorized_keys;

-- Hunt 3: Identify SUID binaries
SELECT path, username, groupname, permissions
FROM suid_bin
ORDER BY path;

-- Hunt 4: Review listening network ports
SELECT pid, port, protocol, address, path
FROM listening_ports
ORDER BY port;

-- Hunt 5: Review logged-in users
SELECT type, user, tty, host, time, pid
FROM logged_in_users;

-- Hunt 6: Review loaded kernel modules
SELECT name, size, used_by, status, address
FROM kernel_modules
ORDER BY name;

-- Hunt 7: Collect SHA-256 hashes of selected system binaries
SELECT path, sha256
FROM hash
WHERE path IN (
    '/usr/bin/sudo',
    '/usr/bin/passwd',
    '/usr/bin/su',
    '/usr/bin/ssh'
);
