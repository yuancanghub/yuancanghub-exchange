<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Libs\Ethtool;

class Callback
{
    function __invoke($error, $result)
    {
        if ($error) throw $error;
        $this->result = $result;
    }
}
