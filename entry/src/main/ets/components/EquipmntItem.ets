import { Device, devices, DeviceStatusColor, DeviceStatusList } from "../models/equipment"
import { stringAdd } from "../pages/EquipmentMonitor"

@Component
export struct EquipmentItem {
  @Prop EquipmentData: Device //接收外部组件参数名和类型
  @Prop EquipmentIndex: number
  @Prop FunctionUpdateEquipmentData: (idx: number) => void

  //@State deviceUI:Array<Device> = devices

  build() {
    Column() {
      //设备位置
      Row() {
        //Text("A区入口·井口")
        Text(this.EquipmentData.location)
          .fontWeight(FontWeight.Bold)
        //SymbolGlyph($r(this.EquipmentData.details?"sys.symbol.chevron_down":"sys.symbol.chevron_right")).fontWeight(FontWeight.Bold)
        SymbolGlyph($r("sys.symbol." + (this.EquipmentData.details ? "chevron_down" : "chevron_right")))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.EquipmentData.details = !this.EquipmentData.details  //单个对象，而非数组内的某个对象，所以会生效？
            // console.log(stringAdd(this.EquipmentData.id, this.EquipmentData.location))
            // if (this.EquipmentData.details) {
            //   console.log("关闭")
            // } else {
            //   console.log("展开")
            //   for (let i = 0; i < 6; i++) {
            //     console.log(this.EquipmentIndex.toString())
            //     // if(i!=this.EquipmentIndex){
            //     //   // this.deviceUI[i].details = true
            //     //
            //     // }
            //   }
            // }

            // this.FunctionUpdateEquipmentData(this.EquipmentIndex)
          })
      }
      .margin(5)
      .width("90%")
      .justifyContent(FlexAlign.SpaceBetween)

      Row() {
        //Text("0.25mg/m³")
        Text(this.EquipmentData.value)
          .width("50%")
          .fontWeight(FontWeight.Bold)
          .fontSize(25)
        SymbolGlyph($r("sys.symbol." + DeviceStatusList[this.EquipmentData.status]))
          .fontColor([DeviceStatusColor[this.EquipmentData.status]])
          .width("30%")
      }
      .width("90%")
      .margin({ top: 10 })

      Text("最后更新：" + this.EquipmentData.lastUpdated)
        .width("90%")
        .fontColor(Color.Gray)
        .margin({ top: 3, bottom: 10 })
        .textAlign(TextAlign.Start)

      //详细信息
      if (!this.EquipmentData.details) {
        Divider().margin({ top: 15, bottom: 15 }).color("#F3F4F6").width("90%").strokeWidth(1)
        Row() {
          Text("设备编号").width("50%").fontColor($r("app.color.character_main_color"))
          Text(this.EquipmentData.id).width("45%").fontColor($r("app.color.character_main_color"))
        }
        .width("90%")
        .justifyContent(FlexAlign.SpaceBetween)

        Row() {
          Text("传感器类型").width("50%").fontColor($r("app.color.character_main_color"))
          Text(this.EquipmentData.sensorType).width("45%").fontColor($r("app.color.character_main_color"))
        }
        .width("90%")
        .justifyContent(FlexAlign.SpaceBetween)
        .margin(8)

        Row() {
          Text("报警阈值").width("50%").fontColor($r("app.color.character_main_color"))
          Text(this.EquipmentData.alarmThreshold).width("45%").fontColor($r("app.color.character_main_color"))
        }
        .width("90%")
        .justifyContent(FlexAlign.SpaceBetween)

        //按钮
        Row() {
          Button("查看详情")
            .width("45%")
            .borderRadius(8)
          Button("编辑设置").fontColor("#5177ED")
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
  }
}