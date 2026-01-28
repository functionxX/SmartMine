import { text_title } from "../models/equipment"

@Component

export struct TopNav {
  @Prop title:string

  build() {
    Row(){
      Text(text_title[this.title]).fontColor("#5177ED").fontSize(20)
      Row(){
        SymbolGlyph($r("sys.symbol.bell_fill")).fontColor(["#929499"]).fontSize(20)
        SymbolGlyph($r("sys.symbol.person_crop_circle_fill_1")).fontColor(["#929499"]).fontSize(20)
      }.width("20%").justifyContent(FlexAlign.SpaceAround)
    }
    .width("100%")
    .shadow({radius:20,color:"#d8d8d8"})
    .padding(10)
    .justifyContent(FlexAlign.SpaceBetween)
  }
}

