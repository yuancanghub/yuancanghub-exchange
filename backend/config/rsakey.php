<?php
// 来源：源仓HUB | https://yuancanghub.com
// Configure your own PEM files outside the public document root.
return [
    'public_key' => env('RSA_PUBLIC_KEY_PATH') ? file_get_contents(env('RSA_PUBLIC_KEY_PATH')) : '',
    'private_key' => env('RSA_PRIVATE_KEY_PATH') ? file_get_contents(env('RSA_PRIVATE_KEY_PATH')) : '',
    'legal_public_key' => env('LEGAL_RSA_PUBLIC_KEY_PATH') ? file_get_contents(env('LEGAL_RSA_PUBLIC_KEY_PATH')) : '',
    'legal_private_key' => env('LEGAL_RSA_PRIVATE_KEY_PATH') ? file_get_contents(env('LEGAL_RSA_PRIVATE_KEY_PATH')) : '',
    'legal_firm_identity' => env('LEGAL_FIRM_IDENTITY', ''),
];
