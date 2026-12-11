<?php
// 来源：源仓HUB | https://yuancanghub.com

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});
Route::get('/kline', function () {
    return view('kline');
});
Route::get('/data', 'HomeController@data');

Route::any('test', 'TestController@home');
Route::view('ws', 'ws');
Route::post('hook_deploy', 'WebHook@deploy');
