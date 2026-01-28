//标题行
export enum text_title {
  "EquipmentMonitor" = "设备监控",
  "DustMonitor" = "粉尘监控",
  "IntelligentMine" = "矿山智管"
}

export interface Text_Icon{

}

export interface Quickactionbutton{
  icon:string
  name:string
}

export let quickackionbuttonList:Array<Quickactionbutton> = [
  {
    icon:'startIcon',
    name:'设备监控'
  },
  {
    icon:'startIcon',
    name:'设备监控'
  },
  {
    icon:'startIcon',
    name:'设备监控'
  },
  {
    icon:'startIcon',
    name:'设备监控'
  }
]

//设备数据
// 集中定义跟【设备管理】业务相关的数据接口、测试数据包

export interface Device {
  "id": string,
  "location": string,
  "value": string,
  "status": string,
  "lastUpdated": string,
  "sensorType": string,
  "alarmThreshold": string,
  "details": boolean
}

// 静态文件数据
export let devices:Array<Device> = [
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

export enum DeviceStatusList {
  "normal" = "checkmark_circle_fill",
  "warning" = "exclamationmark_triangle_fill",
  "caution" = "exclamationmark_circle"
}

export enum DeviceStatusColor {
  "normal" = "#22C55E",
  "warning" = "#FFD04D",
  "caution" = "#e84026"
}

