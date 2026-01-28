import { EquipmentItem1 } from '../components/EquipmntItem1'
import { TopNav } from '../components/TopNav'
import { Device, devices } from '../models/equipment'

function numAdd(num1: number, num2: number): number {
  return num1 + num2
}

export function stringAdd (string1: string, string2: string):string {
  return string1 + string2
}


@Entry
@Component
struct EquipmentMonitor1 {

  @State deviceUI: Array<Device> = [
    {
      "id": "01-1",
      "location": "A区入口·井口",
      "value": "0.25 mg/m³",
      "status": "normal",
      "lastUpdated": "16:30",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    },
    {
      "id": "01-2",
      "location": "B区运输通道·中部",
      "value": "0.12 mg/m³",
      "status": "normal",
      "lastUpdated": "16:25",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    },
    {
      "id": "01-3",
      "location": "C区采掘面·东侧",
      "value": "1.05 mg/m³",
      "status": "warning",
      "lastUpdated": "16:20",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    },
    {
      "id": "01-4",
      "location": "D区通风井·底部",
      "value": "0.45 mg/m³",
      "status": "caution",
      "lastUpdated": "16:15",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    },
    {
      "id": "01-5",
      "location": "E区休息室·入口",
      "value": "0.08 mg/m³",
      "status": "normal",
      "lastUpdated": "16:10",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    },
    {
      "id": "01-6",
      "location": "F区仓库·西北角",
      "value": "0.92 mg/m³",
      "status": "warning",
      "lastUpdated": "16:05",
      "sensorType": "粉尘",
      "alarmThreshold": "0.8 mg/m³",
      "details": true
    }
  ]

  // 新增回调函数
  toggleDetails(index: number) {
    this.deviceUI[index].details = !this.deviceUI[index].details;
    this.deviceUI = [...this.deviceUI]; // 触发响应式更新（创建新数组）
  }


  build() {
    Scroll() {
      Column() {
        //TopNav()

        // ForEach(this.deviceUI, (item: Device, index: number) => {
        //   EquipmentItem1({
        //     EquipmentData: item, EquipmentIndex: index,
        //   })
        // })
        EquipmentItem1({EquipmentData1:this.deviceUI})
        // EquipmentItem1({
        //   EquipmentData1: this.deviceUI,
        //   onToggleDetails: (index):void => this.toggleDetails(index), // 传递回调
        // })
      }
    }
  }
}