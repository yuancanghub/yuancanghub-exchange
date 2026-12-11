<!-- 来源：源仓HUB | https://yuancanghub.com -->
<template>
  <div class="markets-pair-list">
    <ul class="nav nav-pills" id="pills-tab" role="tablist">
      <li class="nav-item">
        <a
          class="nav-link active"
          data-toggle="pill"
          href="#tabBottom1"
          role="tab"
          aria-selected="false"
        >{{$t('contract.intransaction')}}</a>
      </li>
      <li class="nav-item">
        <a
          class="nav-link"
          data-toggle="pill"
          href="#tabBottom2"
          role="tab"
          @click="load2"
          aria-selected="false"
        >{{$t('contract.closedposition')}}</a>
      </li>
    </ul>
    <div class="tab-content">
      <div class="tab-pane fade show active" id="tabBottom1" role="tabpanel">
        <table class="table">
          <thead>
            <tr class="text-nowrap">
              <th>{{$t('contract.pair')}}</th>
              <th>{{$t('contract.type')}}</th>
              <th>{{$t('contract.openamount')}}</th>
              <th>{{$t('contract.buyprice')}}</th>
              <th>{{$t('contract.estimated')}}</th>
              <th>{{$t('contract.countdown')}}</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="item in list1" :key="item.order_no">
              <td>{{item.pair}} {{item.seconds}}s</td>
              <td>
                  <span v-if="item.side==1">{{$t("contract.buyup")}}</span>
                  <span v-if="item.side==0">{{$t("contract.buydown")}}</span>
              </td>
              <td>{{item.amount}}</td>
              <td>{{item.orderprice}}</td>
              <td>{{item.result}}</td>
              <td>{{item.countdown_text}}</td>
            </tr>
            <tr v-if="!list1.length">
              <td colspan="9">
                <no-record/>
              </td>
            </tr>
          </tbody>
        </table>
        <div class="d-flex justify-content-center mt-3">
          
        </div>
      </div>
      <div class="tab-pane fade show" id="tabBottom2" role="tabpanel">
        <table class="table">
          <thead>
            <tr class="text-nowrap">
              <th>{{$t('contract.pair')}}</th>
              <th>{{$t('contract.type')}}</th>
              <th>{{$t('contract.openamount')}}</th>
              <th>{{$t('contract.buyprice')}}</th>
              <th>{{$t('contract.final')}}</th>
              <th>{{$t('contract.estimated')}}</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="item in list2" :key="item.id">
              <td>{{item.pair}} {{item.seconds}}s</td>
              <td>
                  <span v-if="item.side==1">{{$t("contract.buyup")}}</span>
                  <span v-if="item.side==0">{{$t("contract.buydown")}}</span>
              </td>
              <td>{{item.amount}}</td>
              <td>{{item.orderprice}}</td>
              <td>{{item.closeprice}}</td>
              <td>{{item.profit}}</td>
              
            </tr>
            <tr v-if="!list2.length">
              <td colspan="9">
                <no-record/>
              </td>
            </tr>
          </tbody>
        </table>
        <div class="d-flex justify-content-center mt-3">
          
        </div>
      </div>
    </div>
  </div>
</template>
<script>
import Option from "@/api/option";
import Contract from "@/api/contract";
export default {
  props: {
    activeCoin: {
      default: {},
      required: false,
      type: Object
    }
  },
  data() {
    return {
      status: 1,
      //
      page1: 1,
      detail1: {},
      list1: [],
      //
      page2: 1,
      list2: [],
      detail2: {},
      ttlsecond: 0
    };
  },
 computed: {
    isLogin() {
      return Boolean(localStorage.token);
    }
  },
  watch: {
    activeCoin(n, o) {
      // console.log(n.pair_time_name,o.pair_time_name)
      if (n.pair_time_name != o.pair_time_name) {
        this.isLogin&&this.reloadData();
      }
    }
  },
  methods: {
    reloadData(buyinglist) {
      if(!buyinglist==[]) {
        //this.resLoad1();
        this.list1 = buyinglist
        this.ttlsecond = buyinglist[0].seconds
        let tik = setInterval(() => {
          let mi = parseInt(this.ttlsecond/60%60)
          let se = parseInt(this.ttlsecond%60)
          let countdown = mi + ":" + se
          this.list1[0].countdown_text = countdown
          this.$forceUpdate()
          this.ttlsecond--;
          if (this.ttlsecond === 0) {
              clearInterval(tik)
          }
        }, 1000);
      } else {
        this.resLoad2();
      }
    },
    TimeOutLoad(){
      setTimeout(()=>{
        this.load1()
      },3000)
    },
    // --
    changePage1(idx) {
      this.page1 = idx;
      this.load1();
    },
    resLoad1() {
      this.page1 = 1;
      this.load1();
    },
    load1() {
      this.getOptionHistoryOrders(1, this.page1, res => {
        this.list1 = res.data;
        this.detail1 = res;
      });
    },
    // --
    changePage2(idx) {
      this.page2 = idx;
      this.load1();
    },
    resLoad2() {
      this.page2 = 1;
      this.load2();
    },
    load2() {
      /*this.getOptionHistoryOrders(2, this.page2, res => {
        this.list2 = res.data;
        this.detail2 = res;
      });*/
      Contract.getHistorysc().then((res) => {
        this.list2 = res.data
        //this.$forceUpdate()
      });
    },
    // --
    getOptionHistoryOrders(status, page, call) {
      let data = {
        page: page,
        status: status,
        pair_id: this.activeCoin.pair_id,
        time_id: this.activeCoin.time_id
      };
      Option.getOptionHistoryOrders(data)
        .then(res => {
          call && call(res);
        })
        .catch(err => {});
    }
  },
  created() {}
};
</script>
<style>
    .option-page .page-bottom{background:none;}
</style>
