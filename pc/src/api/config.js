/* 来源：源仓HUB | https://yuancanghub.com */
let app = {
    baseUrl:'/api/',
    wsUrl:'ws://localhost:2346',
}

if(process.env.NODE_ENV=='production'){
    app.wsUrl='ws://localhost:2346'
    app.baseUrl='http://localhost:8000/api/'
}

export default app;
