import {HMRouter, HMRouterMgr} from '@hadss/hmrouter'
import { Device } from '../models/equipment'


@Component
@HMRouter({pageUrl:'EquipmentDetail'})
export struct EquipmentDetail {
  @State detailData:Device|null = null  //联合类型

  aboutToAppear(): void {
    let param = HMRouterMgr.getCurrentParam() as Device
    this.detailData = param
    console.error(this.detailData.location)
  }

  build() {
    Column(){
      Column(){
        Text('设备详情')
        Text(this.detailData?.location).fontColor(Color.Black)  //为什么不可以在传递参数过来的组件EquipmentItem3中使用
        //每次遍历的变量EquipmentData显示
      }
      .height('60%').backgroundColor('#d8d8d8')
    }
    .justifyContent(FlexAlign.Center)
    .height('100%')
  }
}