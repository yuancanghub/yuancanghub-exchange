/* 来源：源仓HUB | https://yuancanghub.com */
const Index = () => import("@/views/otc/index");
const detail = () => import("@/views/otc/detail");
const order = () => import("@/views/otc/order");
const ad = () => import("@/views/otc/ad");
const pays = () => import("@/views/otc/pays");
export default [{
        path: '/otc',
        redirect: '/otc/index'
    }, {
        name: "otc",
        path: "/otc/index",
        component: Index
    },
    {
        name: "otcDetail",
        path: "/otc/detail",
        component: detail
    },
    {
        name: "otcOrder",
        path: "/otc/order",
        component: order
    },
    {
        name: "otcAd",
        path: "/otc/ad",
        component: ad
    },
    {
        name: "otcPays",
        path: "/otc/pays",
        component: pays
    }
]