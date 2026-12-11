<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class UserAuth extends Model
{
    //用户认证

    protected $primaryKey = 'id';
    protected $table = 'user_auth';
    protected $guarded = [];

    protected $appends = ['primary_status_text', 'status_text'];

    protected $attributes = [
        'status' => 0,
    ];

    const STATUS_UNAUTH = 0;
    const STATUS_WAIT = 1;
    const STATUS_AUTH = 2;
    const STATUS_REJECT = 3;

    public static $statusMap = [
        self::STATUS_UNAUTH => '高级未认证',
        self::STATUS_WAIT => '待审核',
        self::STATUS_AUTH => '已通过',
        self::STATUS_REJECT => '已驳回',
    ];

    public static $primaryStatusMap = [
        0 => '初级未认证',
        1 => '初级认证通过',
    ];

    public function getStatusTextAttribute()
    {
        return self::$statusMap[$this->status];
    }

    public function getPrimaryStatusTextAttribute()
    {
        return self::$primaryStatusMap[$this->primary_status];
    }

    public function getFrontImgAttribute($value)
    {
        return $this->imageUrl($value);
    }

    public function getBackImgAttribute($value)
    {
        return $this->imageUrl($value);
    }

    public function getHandImgAttribute($value)
    {
        return $this->imageUrl($value);
    }

    protected function imageUrl($value)
    {
        if (blank($value)) {
            return '';
        }

        $disk = Storage::disk('public');
        $path = $value;
        if (Str::contains($value, '//')) {
            $url = parse_url($value);
            $storage = parse_url($disk->url(''));
            $prefix = rtrim($storage['path'] ?? '', '/').'/';
            if (strcasecmp($url['host'] ?? '', $storage['host'] ?? '') !== 0 || !Str::startsWith($url['path'] ?? '', $prefix)) {
                return getFullPath($value);
            }
            $path = substr($url['path'], strlen($prefix));
        }

        return $disk->exists($path) ? getFullPath($value) : '';
    }

    public function user()
    {
        return $this->belongsTo(User::class, 'user_id', 'user_id');
    }
}
