/* 来源：源仓HUB | https://yuancanghub.com */

const ExchangeAssets = () => import('@/views/wallet/exchange-assets');
const OptionAssets = () => import('@/views/wallet/option-assets');
const ContractAssets = () => import('@/views/wallet/contract-assets');
const Transfer = () => import('@/views/wallet/transfer');
const Reward = () => import('@/views/wallet/reward');
const Funding = () => import('@/views/wallet/funding');
const Address = () => import('@/views/wallet/address');
const Otc = () => import('@/views/wallet/otc-assets');

export default [
    {
        name: "exchange-assets",
        path: "/wallet/assets/exchange", // 钱包资产页面
        component: ExchangeAssets
    },
    {
        name: "option-assets",
        path: "/wallet/assets/option", // 钱包资产页面
        component: OptionAssets
    },
    {
        name: "contract-assets",
        path: "/wallet/assets/contract", // 钱包资产页面
        component: ContractAssets
    },
    {
        name: "transfer",
        path: "/wallet/transfer", // 资金划转
        component: Transfer
    },{
        name: "reward",
        path: "/wallet/reward",   // 返佣页面
        component: Reward
    },
    {
        name: "funding",
        path: "/wallet/funding",   // 重值提币记录
        component: Funding
    },
    {
        name : "address",
        path : "/wallet/address", // 地址管理
        component : Address
    },
    {
        name : "otcAssets",
        path : "/wallet/otc", // 地址管理
        component : Otc
    }
]