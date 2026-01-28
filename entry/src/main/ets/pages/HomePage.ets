import { HomeBarChart } from '../components/HomeBarChart'
import { Quickactionbuttons } from '../components/Quickactionbutton'
import { TopNav } from '../components/TopNav'
import {HMRouter} from  '@hadss/hmrouter'

//,
//    "pages/Fivedot",
//    "pages/EquipmentMonitor",
//    "pages/EquipmentMonitor3",
//    "pages/LinkUsage",
//    "pages/HomePage"

//@Entry
@HMRouter({pageUrl:'HomePage'})
@Component
export struct HomePage {
  @State title: string = "IntelligentMine"

  aboutToAppear(): void {
    console.error("mainpage")
  }

  build() {
    Scroll() {
      Column() {
        TopNav({ title: this.title })


        Text("欢迎回来，李工程师")
          .fontSize(24)
          .fontWeight(FontWeight.Bolder)
          .margin(8)
          .width("90%")


        Text("今天是2026年1月24日星期六")
          .width("90%")
          .fontColor(Color.Gray)
          .fontSize(14)
          .margin({ bottom: 9 })

        //按钮导航
        Quickactionbuttons()

        Column(){
          Row(){
            Text('矿山实时监控').fontWeight(FontWeight.Bolder)
            Text('自定义').fontColor(Color.Blue)
          }
          .width('90%')
          .justifyContent(FlexAlign.SpaceBetween)
          .margin(8)

          Row(){

            //一个卡片
            Column(){
              Row(){
                Column(){
                  Text('今日产量').width('100%')
                  Text('1,245吨').width('100%').fontSize(26).fontWeight(FontWeight.Bold)
                }
                .width('70%')

                Image($r('app.media.startIcon')).width('20%')
              }
              .justifyContent(FlexAlign.SpaceAround)
              .width('100%')
              //.height('60%')
              .height(64)

              Row(){
                Text("⬆12%较昨日")
              }
              .width('90%')
              .margin({bottom:6})
            }
            .backgroundColor('#eff6ff')
            .justifyContent(FlexAlign.SpaceEvenly)
            .alignItems(HorizontalAlign.Start)
            //.height('96%')
            .height(107)
            .width('45%')
            .border({radius:10})
            .shadow({radius:20,color:'#d8d8d8'})

            Column(){
              Row(){
                Column(){
                  Text('设备运行').width('100%')
                  Text('24/32台').width('100%').fontSize(26).fontWeight(FontWeight.Bold)
                }
                .width('70%')

                Image($r('app.media.startIcon')).width('20%')
              }
              .justifyContent(FlexAlign.SpaceAround)
              .width('100%')
              //.height('60%')
              .height(64)

              Row(){
                Text("⬇3%较昨日")
              }
              .width('90%')
              .margin({bottom:6})
            }
            .backgroundColor('#f0fdf4')
            .justifyContent(FlexAlign.SpaceEvenly)
            .alignItems(HorizontalAlign.Start)
            //.height('96%')
            .height(107)
            .width('45%')
            .border({radius:10})
            .shadow({radius:20,color:'#d8d8d8'})
          }
          .justifyContent(FlexAlign.SpaceAround)
          .width('98%')
          //.height('35%')
          .height(111)

          HomeBarChart()
            .height(240)
            .margin(15)



        }
        .border({radius:10,color:Color.Red}).borderWidth(0)
        //.height('45%')  //1220
        .height(400)  //1221
        .width('96%')
        .margin(8)
        .border({radius:10})
        .shadow({radius:20,color:'#d8d8d8'})
        .justifyContent(FlexAlign.Start)
        //.margin({top:4})

        // Button('跳转测试').onClick(() => {
        //   HMRouterMgr.push({
        //     pageUrl:'EquipmentMonitor3?msg=abcdef'
        //   })
        // })


        Divider().strokeWidth(20)

        HomeBarChart()




      }
    }
    //.height('100%')

  }
}