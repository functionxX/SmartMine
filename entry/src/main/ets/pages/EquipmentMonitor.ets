import { EquipmentItem } from '../components/EquipmntItem'
import { TopNav } from '../components/TopNav'
import { Device, devices } from '../models/equipment'

function numAdd(num1: number, num2: number): number {
  return num1 + num2
}

export function stringAdd(string1: string, string2: string): string {
  return string1 + string2
}

// function UpdateEquipmentData(index:number,numbers:number){
//   for(let i = 0;i < numbers;i++){
//     if()
//   }
// }

// FunctionUpdateEquipmentData:(idx: number) => {
//   let newDevices = [...devices]
//   newDevices.forEach((device, index) => {
//     if (idx == index) {
//       device.details = idx == index ? !device.details : true;
//     }
//     devices = newDevices
//   })
// }

@Entry
@Component
struct EquipmentMonitor {
  // @State devicesUI:Array<Device> = []
  //
  //   aboutToAppear(): void {
  //     this.devicesUI = devices
  //   }


  // @State deviceUI: Array<Device> = [
  //   {
  //     "id": "01-1",
  //     "location": "A区入口·井口",
  //     "value": "0.25 mg/m³",
  //     "status": "normal",
  //     "lastUpdated": "16:30",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   },
  //   {
  //     "id": "01-2",
  //     "location": "B区运输通道·中部",
  //     "value": "0.12 mg/m³",
  //     "status": "normal",
  //     "lastUpdated": "16:25",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   },
  //   {
  //     "id": "01-3",
  //     "location": "C区采掘面·东侧",
  //     "value": "1.05 mg/m³",
  //     "status": "warning",
  //     "lastUpdated": "16:20",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   },
  //   {
  //     "id": "01-4",
  //     "location": "D区通风井·底部",
  //     "value": "0.45 mg/m³",
  //     "status": "caution",
  //     "lastUpdated": "16:15",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   },
  //   {
  //     "id": "01-5",
  //     "location": "E区休息室·入口",
  //     "value": "0.08 mg/m³",
  //     "status": "normal",
  //     "lastUpdated": "16:10",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   },
  //   {
  //     "id": "01-6",
  //     "location": "F区仓库·西北角",
  //     "value": "0.92 mg/m³",
  //     "status": "warning",
  //     "lastUpdated": "16:05",
  //     "sensorType": "粉尘",
  //     "alarmThreshold": "0.8 mg/m³",
  //     "details": true
  //   }
  // ]
  //FunctionUpdateEquipmentData:(idx:number)=>{

  // FunctionUpdateEquipmentData = (idx: number) => {
  //   let newDevices = [...this.deviceUI]
  //   newDevices.forEach((device, index) => {
  //     if (idx == index) {
  //       device.details = idx == index ? !device.details : true;
  //     }
  //
  //   })
  //   this.deviceUI = newDevices
  // }

  build() {
    Scroll() {
      Column() {

        //TopNav()


        //EquipmentItem()
        ForEach(devices, (item: Device, index: number) => {
          EquipmentItem({
            EquipmentData: item, EquipmentIndex: index,
            // FunctionUpdateEquipmentData: (idx: number) => {
            //   let newDevices = [...this.deviceUI]
            //   newDevices.forEach((device, index) => {
            //     if (idx == index) {
            //       device.details = idx == index ? !device.details : true;
            //     }
            //
            //   })
            //   this.deviceUI = newDevices
            // }
          })

        })

      }
    }
  }
}