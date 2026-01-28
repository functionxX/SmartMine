import { HMRouterMgr } from "@hadss/hmrouter"
import { Device, devices, DeviceStatusColor, DeviceStatusList } from "../models/equipment"

@Component
export struct EquipmentItem3 {
  @Prop EquipmentData1: Device[] //接收外部组件参数名和类型

  aboutToAppear(): void {
    console.error('equipmentitem3')
  }

  build() {
    Column() {
      ForEach(this.EquipmentData1,(EquipmentData:Device,index:number)=>{
          Column(){
            //设备位置
            Row() {
              //Text("A区入口·井口")
              Text(EquipmentData.location)
                .fontWeight(FontWeight.Bold)
              SymbolGlyph($r("sys.symbol." + (EquipmentData.details ? "chevron_down" : "chevron_right")))
                .fontWeight(FontWeight.Bold)
                .onClick(() => {
                  EquipmentData.details = !EquipmentData.details
                  console.log("111")
                  this.EquipmentData1 = [...this.EquipmentData1];  //重新赋值数组，因为内部属性变化不会触发UI更新
                  console.log("打开success")

                  //关闭其他展开
                  for(let i = 0;i < this.EquipmentData1.length;i++){
                    i!=index?this.EquipmentData1[i].details = true:false
                  }
                })
            }
            .margin(5)
            .width("90%")
            .justifyContent(FlexAlign.SpaceBetween)

            Row() {
              //Text("0.25mg/m³")
              Text(EquipmentData.value)
                .width("50%")
                .fontWeight(FontWeight.Bold)
                .fontSize(25)
              SymbolGlyph($r("sys.symbol." + DeviceStatusList[EquipmentData.status]))
                .fontColor([DeviceStatusColor[EquipmentData.status]])
                .width("30%")
            }
            .width("90%")
            .margin({ top: 10 })

            Text("最后更新：" + EquipmentData.lastUpdated)
              .width("90%")
              .fontColor(Color.Gray)
              .margin({ top: 3, bottom: 10 })
              .textAlign(TextAlign.Start)

            //详细信息
            if (!EquipmentData.details) {

              Divider().margin({ top: 15, bottom: 15 }).color("#F3F4F6").width("90%").strokeWidth(1)
              Row() {
                Text("设备编号").width("50%").fontColor($r("app.color.character_main_color"))
                Text(EquipmentData.id).width("45%").fontColor($r("app.color.character_main_color"))
              }
              .width("90%")
              .justifyContent(FlexAlign.SpaceBetween)

              Row() {
                Text("传感器类型").width("50%").fontColor($r("app.color.character_main_color"))
                Text(EquipmentData.sensorType).width("45%").fontColor($r("app.color.character_main_color"))
              }
              .width("90%")
              .justifyContent(FlexAlign.SpaceBetween)
              .margin(8)

              Row() {
                Text("报警阈值").width("50%").fontColor($r("app.color.character_main_color"))
                Text(EquipmentData.alarmThreshold).width("45%").fontColor($r("app.color.character_main_color"))
              }
              .width("90%")
              .justifyContent(FlexAlign.SpaceBetween)

              //按钮
              Row() {
                Button("查看详情")
                  .width("45%")
                  .borderRadius(8)
                  .onClick(()=>{
                    console.error(EquipmentData.location)
                    HMRouterMgr.push({pageUrl:'EquipmentDetail', param:this.EquipmentData1[index]})

                    //HMRouterMgr.push({pageUrl:'EquipmentDetail', param:EquipmentData}) //在后面的
                    //UI显示中打印B区运输通道·中部 后 接着打印undefined  UI不显示
                  })

                Button("编辑设置").fontColor("#5177ED").onClick(()=>{
                  HMRouterMgr.push({
                    pageUrl:'EquipmentDialog',
                    param:EquipmentData
                  })
                })
                  .width("45%")
                  .border({ color: "#5177ED", radius: 8, width: 1 })
                  .backgroundColor("#FFFFFF")
              }
              .width("90%")
              .margin(10)
              .justifyContent(FlexAlign.SpaceBetween)
            }

          }
          .width("90%")
          .margin(10)
          .shadow({ radius: 20, color: "#d8d8d8" })
          .border({ radius: 10 })
      })

    }
  }
}