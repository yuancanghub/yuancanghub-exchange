/* 来源：源仓HUB | https://yuancanghub.com */
import Vue from 'vue'
import VueRouter from 'vue-router'

import Home from '@/views/home'
const A = () => import('@/views/a');
const Market = () => import('@/views/market');
const Exchange = () => import('@/views/exchange');

import College from './college'
const Activity = () => import('@/views/activity');
const News = () => import('@/views/news');
const Setting = () => import('@/views/setting');

// 导入路由集合
import Wallet from './wallet'
import Profile from './profile'

import Order from './order'

const ContactUs = () => import('@/views/contactUs');

const SignIn = () => import('@/views/signIn');
const SignUp = () => import('@/views/signUp');
const Agent = () => import('@/views/signUp/agent');
// 期权
const Option = () => import('@/views/option');
const Secondcontract = () => import('@/views/secondcontract');
// 上币申请
const Application = () => import('@/views/application');

// 开始申购
const Purchase = () => import('@/views/purchase');

// 服务条款
const Service = () => import('@/views/server');
const ForgotPwd = () => import('@/views/forgotPwd');

// 合约
const Contract = () => import('@/views/contract');

// OTC
import Otc from "./otc";
// 公告
const Notice = () => import('@/views/notice');
const NoticeDetail = () => import('@/views/notice/detail');

Vue.use(VueRouter);

// 将多文件路由合并到一起
const routes = [{
        path: '/',
        redirect: '/home'
    },
    {
        name: 'home',
        path: '/home',
        component: Home
    }, {
        name: 'A',
        path: '/a',
        component: A
    }, {
        name: "exchange",
        path: "/exchange/:symbol?",
        component: Exchange
    }, {
        name: "market",
        path: "/market/:id?",
        component: Market,
    }, {
        name: "activity",
        path: "/activity",
        component: Activity
    }, {
        name: "news",
        path: "/news",
        component: News
    }, {
        name: "contactUs",
        path: "/contact-us",
        component: ContactUs
    }, {
        name: "setting",
        path: "/setting",
        component: Setting,
    },
    ...Wallet, ...Profile, ...Order, ...College,...Otc,
    {
        name: "signIn",
        path: "/sign-in",
        component: SignIn
    },
    {
        name: "signUp",
        path: "/sign-up",
        component: SignUp
    }, {
        name: "agent",
        path: "/Agent",
        component: Agent
    }, {
        name: "forgotPwd",
        path: "/forget-pwd",
        component: ForgotPwd
    },
    {
        name: "option",
        path: "/option",
        component: Option
    },
    {
        name: "secondcontract",
        path: "/secondcontract",
        component: Secondcontract
    },
    {
        name: "contract",
        path: "/contract",
        component: Contract
    },
    {
        name: "otc",
        path: "/otc",
        component: Otc
    },
    {
        name: "application",
        path: "/application",
        component: Application
    },
    {
        name: "purchase",
        path: "/purchase",
        component: Purchase
    }, {
        name: "server",
        path: "/service/:cid?",
        component: Service
    },
    {
        name: "notice",
        path: "/notice",
        component: Notice
    },
    {
        name: "noticeDetail",
        path: "/notice/:id",
        component: NoticeDetail,
        props:true
    }
]

const router = new VueRouter({
    routes
});

// 添加路由导航守卫 非登录状态禁止进入wallet

router.beforeEach((to, from, next) => {
    const auth = localStorage.getItem("auth");
    const pages = [`/wallet`, `/setting`, `/order`, `/profile`];

    let res = pages.some(item => to.path.startsWith(item));
    if (res && !auth) {

        next({
            path: '/sign-in'
        })


    } else next();
})

export default router;