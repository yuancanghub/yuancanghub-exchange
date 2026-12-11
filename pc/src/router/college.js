/* 来源：源仓HUB | https://yuancanghub.com */

const Index = () => import('@/views/college');
const Detail = () => import('@/views/college/detail');
const List = () => import('@/views/college/list');

export default [
    {
        name: "college",
        path: "/college", // 博客首页
        component: Index
    },
    {
        name: "college-list",
        path: "/college/list/:cid", // 博客列表页
        component: List
    },
    {
        name: "college-detail",
        path: "/college/detail/:cid?/:aid?", // 博客详情页
        component: Detail
    }
]