<?php
// 来源：源仓HUB | https://yuancanghub.com

namespace App\Admin\Repositories;

use App\Models\Translate as Model;
use Dcat\Admin\Repositories\EloquentRepository;

class Translate extends EloquentRepository
{
    /**
     * Model.
     *
     * @var string
     */
    protected $eloquentClass = Model::class;
}
