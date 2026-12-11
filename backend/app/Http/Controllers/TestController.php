<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class TestController extends Controller
{

    public function home(Request $request)
    {
        echo 2;die;
    }
}
