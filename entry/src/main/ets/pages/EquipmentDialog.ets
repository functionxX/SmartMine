import { HMRouter, HMRouterMgr } from '@hadss/hmrouter'
import { Device } from '../models/equipment'

enum statusList{
  'normal' = 0,
  'warning' = 1,
  'caution' = 2
}

@HMRouter({ pageUrl: 'EquipmentDialog', dialog: true })
@Component


export struct EquipmentDialog {
  detailData:Device =   {
    "id": "01-1",
    "location": "A区入口·井口",
    "value": "0.25 mg/m³",
    "status": "normal",
    "lastUpdated": "16:30",
    "sensorType": "粉尘",
    "alarmThreshold": "0.8 mg/m³",
    "details": true
  }

  status:string[] = ['正常','警告','故障']




  aboutToAppear(): void {
    let param = HMRouterMgr.getCurrentParam() as Device
    this.detailData = param
    console.error(this.detailData.status)
  }

  build() {
    Column() {
      Column() {
        Text('编辑设置').fontSize(20).margin(10)

        Column() {
          Row(){
            TextPicker({range:this.status,selected:statusList[this.detailData.status]})
          }



        }
        .height('70%')
        .border({ color: Color.Green })

        Row() {
          Button('确认提交').fontColor(Color.Blue).backgroundColor('#ffffff')
            .border({color:'#5177ed',width:1})

          Button('取消编辑').onClick(()=>{
            //HMRouterMgr.pop({pageUrl:'EquipmentMonitor3'})//Monitor就是上一跳，无需指定，否则
            //[HMRouter ERROR]ERR_POP_INVALID 40002003 Pop failed, invalid page - {}

            HMRouterMgr.pop()  //如果上一级有参数传递过来，则回显示srcPageParam
          }).fontColor('#ea7650').backgroundColor('#ffffff')
            .border({color:'#5177ed',width:1})
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceEvenly)

      }
      .height('40%')
      .border({ radius: 10, color: Color.Gray })
      .shadow({ radius: 10, color: '#d8d8d8' })
      .backgroundColor('#fff')
    }
    .width('90%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
