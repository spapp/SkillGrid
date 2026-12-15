---
id: php-password-hash
title: password_hash and password_verify
level: 3
minutes: 10
module: Part 5: Security and projects
---
Databases leak: a lost backup, a stolen laptop, an injection bug. If passwords are stored as plain text, every student account is exposed at once. PHP's **password_hash** and **password_verify** make safe storage a two-line job, and examiners check for them.

## Hashing versus encryption

| | Encryption | Password hashing |
|---|---|---|
| Can you get the original back? | Yes, with the key | No, one-way |
| Used for | Data you must read later | Passwords you only need to check |
| PHP functions | `openssl_encrypt` | `password_hash`, `password_verify` |

## What password_hash does

- `PASSWORD_DEFAULT` currently uses **bcrypt**. It generates a random **salt** automatically and stores it inside the hash string.
- Argon2id is used only if you ask for it with `PASSWORD_ARGON2ID` (and your PHP build supports it).
- The result starts with the algorithm and cost, for example `$2y$10$...` for bcrypt with cost 10 (the default before PHP 8.4) or `$2y$12$` (the default from 8.4).

```php
<?php
$plain = 'canteen2026';
$hash = password_hash($plain, PASSWORD_DEFAULT);
$ok = password_verify('canteen2026', $hash);
$bad = password_verify('wrong', $hash);
echo ($ok ? 'yes' : 'no') . ' ' . ($bad ? 'yes' : 'no') . "\n";
```

```output
yes no
```

## Same password, different hashes

```php
<?php
$a = password_hash('hostel123', PASSWORD_BCRYPT);
$b = password_hash('hostel123', PASSWORD_BCRYPT);
echo 'Same hash string? ' . ($a === $b ? 'yes' : 'no') . "\n";
echo 'Both verify? ' . (password_verify('hostel123', $a) && password_verify('hostel123', $b) ? 'yes' : 'no') . "\n";
echo 'Starts with $2y$: ' . (str_starts_with($a, '$2y$') ? 'yes' : 'no') . "\n";
echo 'Length: ' . strlen($a) . "\n";
$old = password_hash('hostel123', PASSWORD_BCRYPT, ['cost' => 10]);
echo 'Needs rehash at cost 12? ' . (password_needs_rehash($old, PASSWORD_BCRYPT, ['cost' => 12]) ? 'yes' : 'no') . "\n";
```

```output
Same hash string? no
Both verify? yes
Starts with $2y$: yes
Length: 60
Needs rehash at cost 12? yes
```

Step by step:

1. Each call picks a new random salt, so two hashes of the same password differ. Two students with the same password do not get matching rows.
2. `password_verify` reads the salt and cost out of the stored hash and recomputes, so you never store the salt separately.
3. A bcrypt hash is 60 characters. Use a `VARCHAR(255)` column so a future algorithm with a longer hash still fits.
4. `password_needs_rehash` tells you, at login, when to re-hash with stronger settings.

> warn: Common mistake: comparing hashes yourself, as in `password_hash($input, PASSWORD_DEFAULT) === $stored`. It is always false because the salt differs. Always use `password_verify($input, $stored)`.

> note: Never store `md5($pass)` or `sha1($pass)`. They are fast general-purpose hashes; attackers with a graphics card can try billions of guesses per second. bcrypt is slow on purpose.

?? Result of the first password_verify? | no | yes* | both yes | The correct password matches the hash.
?? Which column type should store the hash? | CHAR(32) | VARCHAR(255)* | INT | bcrypt is 60 characters; 255 leaves room for future algorithms.
?? What algorithm does PASSWORD_DEFAULT use today? | MD5 | bcrypt* | Argon2id always | Argon2id is used only with PASSWORD_ARGON2ID.

Q: Why not use MD5 for passwords?
A: MD5 is designed to be fast, so attackers can test billions of guesses per second, and unsalted MD5 hashes can be looked up in precomputed tables. bcrypt is deliberately slow and salted, and password_hash handles the salt for you.
T: Security
