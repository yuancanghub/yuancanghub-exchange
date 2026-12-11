/* 来源：源仓HUB | https://yuancanghub.com */

const ExchangeOrder = () => import('@/views/order/exchange-order');
const OptionOrder = () => import('@/views/order/option-order');
const SwapOrder = () => import('@/views/order/swap-order');
const ForexOrder = () => import('@/views/order/forex-order');

export default [
    {
        name: "exchange-order",
        path: "/order/exchange", // 现货委托
        component: ExchangeOrder
    },
    {
        name: "option-order",
        path: "/order/option", // 期权订单
        component: OptionOrder
    }, {
        name: "swap-order",
        path: "/order/contract/swap",   // 永续合约
        component: SwapOrder
    },
    {
        name: "forex-order",
        path: "/order/contract/forex",   // 外汇合约
        component: ForexOrder
    },

]