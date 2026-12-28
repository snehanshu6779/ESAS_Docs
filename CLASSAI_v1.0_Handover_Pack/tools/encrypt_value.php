<?php
// Encrypts one value for app/Config/SecureDatabase.php / PayU.php / Email.php, using the same
// method as app/Libraries/SecureVault.php. Set VAULT_KEY and VAULT_METHOD to the values in
// app/Config/EncryptionKey.php, then:  echo the-value | php encrypt_value.php
$key = getenv('VAULT_KEY'); $method = getenv('VAULT_METHOD');
if (!$key || !$method) { fwrite(STDERR, "Set VAULT_KEY and VAULT_METHOD\n"); exit(1); }
$iv = substr(hash('sha256', $key), 0, 16);
echo base64_encode(openssl_encrypt(rtrim(stream_get_contents(STDIN), "\r\n"), $method, $key, 0, $iv)), "\n";
