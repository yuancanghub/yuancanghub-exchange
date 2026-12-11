<!-- 来源：源仓HUB | https://yuancanghub.com -->
<template>
<div class="vh-100 contact-us-page">

    <div class="text-center pt-5">
        <h2 class="mt-5">{{$t('contact.contact')}}</h2>
        <div class="h6 mt-3">{{$t('contact.help')}}</div>
    </div>

    <div class="body">
        <div class="bg-panel container form-content rounded-sm mt-5 shadow py-4">
            <div class="row">
                <div class="col-8 border-right">
                    <form class="cont-body">
                        <div class="form-group">
                            <label>{{$t('contact.fullName')}}</label>
                            <input type="text" required v-model="consults.realname" :placeholder="$t('contact.enterFullName')" class="form-control" />
                        </div>
                        <div class="form-row">
                            <div class="form-group col-md-6">
                                <label>{{$t('contact.email')}}</label>
                                <input type="email" required v-model="consults.email" :placeholder="$t('contact.enterEmail')" class="form-control" />
                            </div>
                            <div class="form-group col-md-6">
                                <label for="inputPassword4">{{$t('contact.consultingService')}}</label>
                                <el-select v-model="consults.category_id" :placeholder="$t('contact.pleseSelect')">
                                    <el-option v-for="(item,index) in consultings" :key="index" :label="item.name" :value="item.id">

                                    </el-option>
                                </el-select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>{{$t('contact.info')}}</label>
                            <textarea required :placeholder="$t('contact.enterInfo')" class="form-control" v-model="consults.contents"></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary w-50 rounded-pill" @click.prevent="handle">{{$t('contact.submit')}}</button>
                    </form>
                </div>
                <div class="col-4">
                    <div class="py-2">
                        <div class="my-3">
                            {{$t('contact.contactInformation')}}:
                            <div class="">{{contacts.contact}}</div>
                        </div>
                        <div class="my-3">
                            <div class="label">{{$t('contact.routineConsultation')}}:</div>
                            <div class="">{{contacts.email}}</div>
                        </div>
                        <div class="my-3">
                            <div class="label">{{$t('contact.customerService')}}:</div>
                            <div class="">{{contacts.service}}</div>
                        </div>
                        <div class="my-3">
                            <div class="label">{{$t('contact.mediaCooperation')}}:</div>
                            <div class="">{{contacts.media}}</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</template>

<script>
import ContactUs from "@/api/contactUs";

export default {
    data() {
        return {
            consultings: [],
            consults: {
                realname: '',
                email: '',
                contents: '',
                category_id: '',
            },
            contacts : {
                email: "",
                service : "",
            }
        }
    },

    methods: {
        handle() {
            if (utils.validate('.cont-body')) {
                ContactUs.contactUs(this.consults).then(response => {
                    this.$message({
                        type: "success",

                        message: "提交成功，感谢您的关注！"
                    });
                    // 清空表单
                    this.consults = {
                        realname: '',
                        email: '',
                        contents: '',
                        category_id: '',
                    };
                }).catch(err => {});
            }
        }
    },
    created() {

        ContactUs.getConsultings().then(data => {
            this.consultings = data;
        }).catch(err => {

        });

        ContactUs.contact().then(data => {
            this.contacts = data;
        }).catch(err => {

        });

    }
};
</script>

<style lang="scss" scoped>
.vh-100{
    background: url("../../assets/img/bg/mask.png") no-repeat center center;
    background-size: cover;
    margin-top: -60px !important;
    margin-bottom: -3rem !important;
}
.bg-panel{
    background: #2B2B2B;
}
.btn-primary {
    color: #1E1800;
    border: none;
    background: #F6C927;
}
.form-control{
    background: #101010 !important;
}
/deep/ .el-input__inner{
    background: #101010 !important;
}
</style>
