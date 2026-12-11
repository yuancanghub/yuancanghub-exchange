/* 来源：源仓HUB | https://yuancanghub.com */
export default {

    install(Vue, options) {
        let isProduct = process.env.NODE_ENV == 'production' ? true : false;
        Vue.prototype.Globals = {
            Status: {
                // 充提记录
                Funding: {
                    PENDING: 0, // 审核中
                    SUCCESS: 1, // 成功
                    FAIL: 2, // 失败
                },
                Transfer : {
                    SUCCESS : 1,
                    FAIL : 2,
                }
            },
            mobileUrl:'http://localhost:8080',
            Server: {
                Path: {
                    // API: isProduct ? `http://localhost:8000/api/` : `/api/`,
                    BASE:isProduct?`http://localhost:8000`:`http://localhost:8000`,
                    API: isProduct ? `http://localhost:8000/api/` : `/api/`,
                    // WS: isProduct ? `ws://localhost:2346` : `ws://localhost:2346`,
                    // WS1: isProduct ? `ws://localhost:2348` : `ws://localhost:2348`,
                    WS: isProduct ? `ws://localhost:2346` : `ws://localhost:2346`,
                    WS1: isProduct ? `ws://localhost:2348` : `ws://localhost:2348`,
                }
            }
        };

    }

}
