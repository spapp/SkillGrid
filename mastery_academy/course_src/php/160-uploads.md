---
id: php-file-upload
title: File uploads — concepts
level: 3
minutes: 11
module: Part 5: Security and projects
---
Scholarship forms need a marksheet PDF, hostel forms need a photo. File upload is a common project feature, and a careless one lets an attacker upload a PHP script and run it on your server. Learn the safe checklist once and reuse it.

## How an upload reaches PHP

1. The form has `method="post"` and `enctype="multipart/form-data"`, with `<input type="file" name="doc">`.
2. PHP saves the file to a temporary path and fills `$_FILES['doc']`.
3. Your script checks it and moves it with `move_uploaded_file()`. If you do not move it, PHP deletes the temp file when the request ends.

| `$_FILES['doc'][...]` | Comes from | Trust it? |
|---|---|---|
| `name` | The user's computer (original file name) | No |
| `type` | The browser's guess of the MIME type | No |
| `size` | Bytes PHP actually received | Yes |
| `tmp_name` | PHP's temporary path on the server | Yes |
| `error` | PHP (`UPLOAD_ERR_OK` is 0) | Yes |

Both the extension in `name` and the `type` value are **sent by the client**, so an attacker can fake them. Check the real content instead.

## Validate size and error (simulated)

```php
<?php
$file = [
    'name' => 'marksheet.pdf',
    'size' => 800_000,
    'error' => UPLOAD_ERR_OK,
];
$max = 2_000_000;
if ($file['error'] !== UPLOAD_ERR_OK) {
    echo "Upload error\n";
} elseif ($file['size'] > $max) {
    echo "Too large\n";
} else {
    echo "OK " . $file['name'] . "\n";
}
```

```output
OK marksheet.pdf
```

`800_000` uses PHP 7.4+ digit separators; it is simply 800000, which is under the 2000000-byte (about 2 MB) limit.

## Check the real MIME type and pick a safe name

This sample creates two temp files: a genuine PNG header, and a PHP script renamed to `photo.png` with a faked `type`. `finfo_file()` reads the bytes, not the name.

```php
<?php
$allowed = ['image/png' => 'png', 'image/jpeg' => 'jpg', 'application/pdf' => 'pdf'];
$finfo = new finfo(FILEINFO_MIME_TYPE);

$real = tempnam(sys_get_temp_dir(), 'up');
file_put_contents($real, "\x89PNG\r\n\x1a\n" . "\0\0\0\rIHDR" . "\0\0\0\x01\0\0\0\x01\x08\x02\0\0\0");
$fake = tempnam(sys_get_temp_dir(), 'up');
file_put_contents($fake, "<?php echo 'hacked';");

$uploads = [
    ['name' => 'hostel-photo.png', 'type' => 'image/png', 'tmp_name' => $real],
    ['name' => 'photo.png', 'type' => 'image/png', 'tmp_name' => $fake],
];
foreach ($uploads as $u) {
    $mime = $finfo->file($u['tmp_name']);
    if (!isset($allowed[$mime])) {
        echo $u['name'] . ": rejected, real type $mime\n";
        continue;
    }
    $safeName = bin2hex(random_bytes(16)) . '.' . $allowed[$mime];
    echo $u['name'] . ': accepted as ' . strlen($safeName) . "-char random name ending ." . $allowed[$mime] . "\n";
}
unlink($real);
unlink($fake);
```

```output
hostel-photo.png: accepted as 36-char random name ending .png
photo.png: rejected, real type text/x-php
```

`bin2hex(random_bytes(16))` gives 32 hex characters, plus `.png` makes 36. The extension comes from **your** allow-list, never from the user's file name.

## Safe upload checklist

1. `error` is `UPLOAD_ERR_OK` and `size` is within your limit (also set `upload_max_filesize` in php.ini).
2. Real MIME type from `finfo_file()` is in an allow-list.
3. Generate a random file name with your own extension.
4. Move with `move_uploaded_file($tmp, '/var/college-uploads/' . $safeName)`, a folder **outside the web root** (outside `htdocs`), and serve files through a PHP script that checks login.

> warn: Common mistake: trusting the extension or `$_FILES['doc']['type']`. Both come from the client. Check the real MIME type with `finfo_file()`, generate a random filename, and store uploads outside the web root.

> tip: If you must keep files inside `htdocs` for a lab, add a rule that stops PHP from running in that folder (for Apache, `php_flag engine off` in an `.htaccess` file in the uploads folder, where your host allows it).

?? Does the size check pass for 800_000 bytes? | Too large | OK marksheet.pdf* | Error | 800000 is less than 2000000.
?? What does UPLOAD_ERR_OK mean? | A virus was found | The upload succeeded* | Network error | It is error code 0.
?? Which $_FILES fields come from the client and cannot be trusted? | size and error | name and type* | tmp_name only | Use finfo to read the real type.

Q: What is $_FILES['doc']['tmp_name']?
A: The temporary path where PHP stored the uploaded file on the server. Your script must check it and move it with move_uploaded_file() to a permanent folder, or PHP deletes it when the request ends.
T: Uploads
