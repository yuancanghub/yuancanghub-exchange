/* 来源：源仓HUB | https://yuancanghub.com */

const Profile = () => import('@/views/profile');
const ResetPwd = () => import('@/views/profile/reset-pwd');
const Certification = () => import('@/views/profile/certification');
const Invite = () => import('@/views/profile/invite');
const LoginHistory = () => import('@/views/profile/login-history');

export default [
    {
        name: "profile",
        path: "/profile/index", // 默认账号页面
        component: Profile
    },
    {
        name: "resetPwd",
        path: "/profile/reset-pwd", // 重置密码
        component: ResetPwd
    }, {
        name: "certification",
        path: "/profile/certification",   // 实名认证
        component: Certification
    },
    {
        name: "invite",
        path: "/profile/invite",   // 邀请好友
        component: Invite
    },
    {
        name: "loginHistory",
        path: "/profile/login-history",   // 登录历史
        component: LoginHistory
    },

]