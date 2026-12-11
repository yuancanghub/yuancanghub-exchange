<!-- 来源：源仓HUB | https://yuancanghub.com -->
<template>
  <div class="opt-box">
    <div class="markets-pair-list">
      <ul class="nav nav-pills" id="pills-tab" role="tablist">
        <li class="nav-item">
          <a
            class="nav-link active"
            data-toggle="pill"
            href="#tab1"
            role="tab"
            aria-selected="false"
          >{{$t('contract.secondcontract')}}</a>
        </li>
        
      </ul>
      <div class="tab-content">
        <div class="tab-pane fade show active" id="tab1" role="tabpanel">
          <div class="time-box fn-12 text-nowrap mb-2">
            <div class="item d-flex justify-content-between py-2">
              <div class="col">{{$t('contract.openamount')}}</div>              
            </div>
            <div class="item d-flex justify-content-between py-2">
              <div class="col">
                  <input
                    required
                    v-model="form.amount"
                    :placeholder="$t('contract.openamount')"
                    class="form-control"
                  />
              </div>              
            </div>
            <div class="item d-flex justify-content-between py-2">
              <div class="col">{{$t('contract.opentime')}}</div>              
            </div>
            <div class="item d-flex justify-content-between py-2">
              <div class="col">
                  <input
                    required
                    v-model="form.second"
                    class="form-control"
                  />
              </div>
            </div>
            <div class="item">
              <ul class="market-trade-list col">
                  <li v-for="(item,index) in secondprogress" @click="sliderChange(item,index)" :class="sliderActive==index?'active':''">
                    {{item}}
                  </li>
              </ul>
            </div>
            <div class="item d-flex justify-content-between py-2">
                <ul class="list-group list-group-flush w-100">
                  <li class="list-group-item justify-content-between">
                    <span class="">{{$t('contract.price')}}</span>
                    <span class="d-inline-block float-right">{{newprice}}</span></li>
                  <li class="list-group-item">
                    <span class="">{{$t('contract.balance')}}(USDT)</span>
                    <span class="d-inline-block float-right">{{balance}}</span></li>
                  <li class="list-group-item"><span class="float-left list-inline">{{$t('contract.profitrate')}}</span>
                    <span class="d-inline-block float-right">{{ form.profit_rate}}%</span></li>
                </ul>
            </div>
            <div class="item d-flex justify-content-between py-2">
              <div class="col">
                  <button
                    type="button"
                    class="sub btn-success btn btn-sm form-control"
                    @click="secondbuy(1)"
                  >{{$t('contract.buyup')}}</button>
              </div>
            </div>
            <div class="item d-flex justify-content-between py-2">
              <div class="col">
                  <button
                    type="button"
                    class="sub btn-danger btn btn-sm form-control"
                    @click="secondbuy(2)"
                  >{{$t('contract.buydown')}}</button>
              </div>
            </div>
          </div>
        </div>        
      </div>
    </div>
  </div>
</template>
<script>
import Option from "@/api/option";
import Contract from "@/api/contract";
import utils from "../../utils";
export default {
  props: {
    activeCoin: {
      default: {},
      type: Object,
      required: false
    },
    newprice: {
        type: Number,
        require: false
    }
  },
  data() {
    return {
      current_scene: {},
      next_scene: {},
      // 看涨
      up_odds: [],
      up: "",
      upCoin: {},
      upAmount: "",
      // 看平
      draw_odds: [],
      draw: "",
      drawCoin: {},
      drawAmount: "",
      // 看跌
      down_odds: [],
      down: "",
      downCoin: {},
      downAmount: "",
      // 可交易币种
      coinList: [],
      // 交割记录
      page: 1,
      list: [],
      form: {
        second: 30,
        secondid: 7,
        buyprice: "",
        min_amount: "",
        side: 1,
        symbolid: 1,
        oid: 0,
        amount: ""
      },
      secondconfig: [],
      secondprogress: [],
      sliderActive:-1,
      balance: 0,
      cntdwn: 0,
      ttlsecond: 0,
      tikruning: false,
      tikrate: 100,
      circletext: "00:00",
      balance: 0
    };
  },
  watch: {
    // 监听选择的币种
    activeCoin(n,o) {
      if (!n.pair_id) return;
      if (n.pair_time_name == o.pair_time_name) return;
      this.sceneDetail();
      this.getOddsList();
      this.resGetSceneResultList();
    }
  },
  computed: {
    activeUp() {
      return this.up_odds.find(item => item.uuid == this.up) || {};
    },
    activeDown() {
      return this.down_odds.find(item => item.uuid == this.down) || {};
    },
    activeDraw() {
      return this.draw_odds.find(item => item.uuid == this.draw) || {};
    }
  },
  methods: {
    secondbuy(side){
        if(this.form.amount < this.form.min_amount) {
          this.$message(this.$t("otc.a9")+":"+this.form.min_amount);
          return;
        }
        if(this.tikruning === true) {
          //this.$toast("已有一个合约进行中...");
          this.$message(this.$t("runing"));
          return;
        }
        this.$confirm(
          `${this.$t('contract.openamount')}:${this.form.amount}\n${this.$t('contract.opentime')}:${
            this.form.second}${this.$t('common.confirmBtn')}?`
        ).then(res => {
          if(side==1) {
              this.form.side = 1;
          } else {
              this.form.side = 0;
          }
          
          this.ttlsecond = this.form.second;
          this.form.buyprice = this.newprice;
          
          Contract.secondContractinit(this.form).then((res) => {
              
              this.form.oid = res.oid;
              let sidetext = this.form.side==1?this.$t('contract.m1'):this.$t('contract.m2');
              let nowtime = new Date().Format('yyyy-MM-dd hh:mm:ss');
              this.listCurrent = [{
                  'seconds':this.form.second,
                  'pair':this.activeCoin.pair_name,
                  'side':this.form.side,
                  'orderprice':this.form.buyprice,
                  'result':'--',
                  'amount':this.form.amount
              }];
              
              this.$emit('buy-success', this.listCurrent);
          });
          this.tikruning = true;
          let tik = setInterval(() => {
            let mi = parseInt(this.ttlsecond/60%60);
            let se = parseInt(this.ttlsecond%60);
            let countdown = mi + ":" + se;
            this.cntdwn = countdown;
            this.circletext = this.cntdwn;
            this.ttlsecond--;
            if (this.ttlsecond === 0) {
                clearInterval(tik);
                this.tikruning = false;
                this.form.close_price = this.activeCoin.begin_price;
                Contract.secondContract(this.form).then((res) => {
                    this.form.oid = 0;
                    this.listCurrent = [];
                    //this.getHistorysc();
                    this.$emit('buy-success',[]);
                });
            }
          }, 1000);
        }).catch(res => {});
    },
    getSecondconf(){
        Contract.getSecondconfig().then((res) => {
            if (res) {                
                this.secondconfig = res;
                this.form.profit_rate = this.secondconfig[0].profit_rate;
                this.form.min_amount = this.secondconfig[0].min_amount;
                this.form.secondid =this.secondconfig[0].id;
                this.form.symbolid = this.activeCoin.pair_id;
                this.secondprogress = [];
                res.forEach((se)=>{
                    this.secondprogress.push(se.seconds);
                });
                
                //this.$forceUpdate();
            }
        });
    },
    sliderChange(n,i) {
      this.form.second = this.secondprogress[i]
      this.form.secondid = this.secondconfig[i].id
      this.form.profit_rate = this.secondconfig[i].profit_rate
      this.form.min_amount = this.secondconfig[i].min_amount
      this.sliderActive=i
    },
    resTimer() {
      setTimeout(() => {
        this.sceneDetail();
        this.getOddsList();
      }, 1000);
    },
    // 获取数据
    sceneDetail() {
      this.form.symbolid = this.activeCoin.pair_id;
      let data = {
        pair_id: this.activeCoin.pair_id,
        time_id: this.activeCoin.time_id
      };
      Option.sceneDetail(data)
        .then(res => {
          this.current_scene = res.current_scene;
          this.next_scene = res.next_scene;
        })
        .catch(err => {});
    },
    // 获取赔率
    getOddsList() {
      let data = {
        pair_id: this.activeCoin.pair_id,
        time_id: this.activeCoin.time_id
      };
      Option.getOddsList(data).then(res => {
        this.up_odds = res.up_odds;
        this.down_odds = res.down_odds;
        this.draw_odds = res.draw_odds;
        // 默认选中第一个
        this.up = this.up_odds[0].uuid;
        this.down = this.down_odds[0].uuid;
        this.draw = this.draw_odds[0].uuid;
      });
    },
    // 获取期权交易币种
    getBetCoinList() {
      Option.getBetCoinList()
        .then(res => {
          this.coinList = res;
          this.upCoin = this.coinList[0] || {};
          this.drawCoin = this.coinList[0] || {};
          this.downCoin = this.coinList[0] || {};
          this.checkCoin(this.upCoin);
        })
        .catch(err => {});
    },
    // 选中交易币种 (需要登录)
    checkCoin(item) {
      let data = {
        coin_id: item.coin_id
      };
      if (!localStorage.getItem("token")) return;
      Option.getUserCoinBalance(data)
        .then(res => {
          //this.$set(item, "balance", res.usable_balance);
          this.balance = res.usable_balance
        })
        .catch(err => {});
    },
    // 购买期权 [数量，币种id，赔率id,dom筛选器,交易币种obj]
    betScene(bet_amount, bet_coin_id, odds_uuid, domName, checkCoin) {
      let data = {
        bet_amount,
        bet_coin_id,
        odds_uuid,
        scene_id: this.next_scene.scene_id
      };
      if (utils.validate(domName)) {
        Option.betScene(data)
          .then(res => {
            if (res) {
              this.$message.success(this.$t('option.buySuccess'));
              this.upAmount = "";
              this.drawAmount = "";
              this.downAmount = "";
              this.$emit('buy-success')
              this.checkCoin(checkCoin);
            }
          })
          .catch(err => {});
      }
    },
    // 获取预计收益
    expected(num1, num2) {
      if (!num1 || !num2) return "0";
      return utils.multiple(num1, num2);
    },
    // 刷新纪录
    resGetSceneResultList() {
      this.page = 1;
      this.getSceneResultList();
    },
    getSceneResultList() {
      let data = {
        pair_id: this.activeCoin.pair_id,
        time_id: this.activeCoin.time_id,
        page: this.page
      };

      Option.getSceneResultList(data)
        .then(res => {
          if (res.current_page == 1) this.list = [];
          this.list = [...this.list, ...res.data];
        })
        .catch(err => {});
    }
  },
  created() {
    this.getBetCoinList();
    this.getSecondconf();
    this.sliderActive=0;
  }
};
Date.prototype.Format = function (format) {
   var args = {
	   "M+": this.getMonth() + 1,
	   "d+": this.getDate(),
	   "h+": this.getHours(),
	   "m+": this.getMinutes(),
	   "s+": this.getSeconds(),
	   "q+": Math.floor((this.getMonth() + 3) / 3),  //quarter
	   "S": this.getMilliseconds()
   };
   if (/(y+)/.test(format))
	   format = format.replace(RegExp.$1, (this.getFullYear() + "").substr(4 - RegExp.$1.length));
   for (var i in args) {
	   var n = args[i];
	   if (new RegExp("(" + i + ")").test(format))
		   format = format.replace(RegExp.$1, RegExp.$1.length == 1 ? n : ("00" + n).substr(("" + n).length));
   }
   return format;
};
</script>
<style
>
.market-trade-list {
    margin-bottom: 23px;
}
.market-trade-list li {
    display: inline-block;
    margin-right: 7px;
    margin-bottom: 0px;
}
.dark-app .form-control{
    color: #efefef
}
.dark-app .market-trade-list li.active {
    background-color: #0f7121;
}
.dark-app .market-trade-list li{
    background-color: #141e2c;
    padding: 3px 15px;
}
.list-group-item{padding:none}
</style>
