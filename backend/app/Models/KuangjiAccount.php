<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class KuangjiAccount extends Model
{
    //

    protected $table = 'kuangji_account';
    protected $primaryKey = 'id';
    protected $guarded = [];

    public function user()
    {
        return $this->belongsTo(User::class, 'user_id', 'user_id');
    }
}
