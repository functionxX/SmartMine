import { quickackionbuttonList, Quickactionbutton } from "../models/equipment"

@Preview
@Component

export struct Quickactionbuttons{
  build() {
    Row(){
      ForEach(quickackionbuttonList,(item:Quickactionbutton, index:number)=>{
        Column(){
          Image($r('app.media.'+item.icon)).height('50%').margin(5)

          Text(item.name).fontSize(16).margin({bottom:8})
        }
        .width('20%')
        .height('90%')
        .justifyContent(FlexAlign.SpaceBetween)
        .margin(5)
        .border({radius:10})
        .shadow({ radius: 20, color: "#d8d8d8" })
      })
    }
    .justifyContent(FlexAlign.SpaceEvenly)
    .width('100%')
    .height('14%')
  }
}
