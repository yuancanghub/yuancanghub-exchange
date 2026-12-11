<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Http\Controllers;

use Carbon\Carbon;
use Illuminate\Http\Request;

class WebHook extends Controller
{

    public function deploy(Request $request)
    {
        $path = base_path();
        $log_path = "{$path}/storage/logs/git.log";
        $time_string = "\"[" . Carbon::now()->toDateTimeString() . "]\"";

        $token = env('DEPLOY_WEBHOOK_TOKEN', '');
        abort_unless($token !== '' && hash_equals($token, (string) $request->input('token')), 403);
        shell_exec("echo {$time_string} >> {$log_path}"); //记录执行时间
        shell_exec("cd $path && git pull  >> {$log_path}"); //执行更新命令
        return json_encode(['code' => 1]);
    }
}
