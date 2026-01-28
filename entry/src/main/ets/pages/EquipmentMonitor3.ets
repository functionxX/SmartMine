import { EquipmentItem3 } from '../components/EquipmntItem3'
import { TopNav } from '../components/TopNav'
import { Device, devices } from '../models/equipment'
import { http } from '@kit.NetworkKit'
import { $get } from '../utils/request'
import {HMRouter,HMLifecycleContext,IHMLifecycle, HMLifecycle} from '@hadss/hmrouter'

// @HMLifecycle({lifecycleName:'MonitorLifeCircle'})  //其实上一级返回页面是到MainPage，由MainPage统一管理了四个页面，但是理论上
// //想，取消编辑按钮的上一级页面确实是EquipmentMonitor3
// export class MonitorLifeCycle implements IHMLifecycle{
//   onResult(ctx: HMLifecycleContext, result?: object): void {
//     console.error(JSON.stringify(result))
//   }
// }

//@Entry
@HMRouter({pageUrl:'EquipmentMonitor3'})
@Component
export struct EquipmentMonitor3 {
  @State title:string = "EquipmentMonitor"
  @State deviceUI: Array<Device> = devices
  @State deviceList: Array<Device> = []
  // deviceList = devices



  fetchDataByHttp(){
    let httpRequest = http.createHttp()
    let url = "http://localhost:3000/deviceList"
    httpRequest.request(url,{
      method:http.RequestMethod.GET
    }).then((res)=>{
      console.log(JSON.stringify(res)) //输入时选择最后一个提示JSON
      let data = JSON.parse(res.result as string) as Array<Device>  //json格式序列化//json.parse只能处理sting
      this.deviceList = data
    }).catch(()=>{
      console.log("网络请求失败")
    })
  }

async fetchDataByAxios(){
  let data = await $get<Device>('/deviceList')
  this.deviceList = data
  console.error('fetchDataByAxios')
}


  aboutToAppear(): void {
    //this.fetchDataByHttp()
    this.fetchDataByAxios()

    console.error('equipmentmonitor3')
  }

  build() {
    Scroll() {
      Column() {
        TopNav({title:this.title})
        EquipmentItem3({EquipmentData1:this.deviceList})

      }
    }
  }
}