let num2:number = 2
function sum(a:number, b:number){
  let c:number = 2

  return a+b+num2
}

@Entry
@Component
struct Fivedot {
  @State message: string = 'Hello World';
  @State width1: number = 280;
  num1:number = 1

  numArr: number[] = [1, 2, 3]

  reduce(a:number, b:number){
    return a - b;
  }


  build() {
    Column(){
      // 怎么让最外面的column居中
      Column(){
        // 第一行
        Row(){
          Text("·").fontSize(40).fontWeight(FontWeight.Bolder)
          Text("·").fontSize(40).fontWeight(FontWeight.Bolder)
        }
        .width(this.width1)
        .justifyContent(FlexAlign.SpaceBetween)

        //第二行
        Row(){
          Text("·").fontSize(40).fontWeight(FontWeight.Bolder)
        }
        //.justifyContent(FlexAlign.Center)

        // 第三行
        Row(){
          Text("·").fontSize(40).fontWeight(FontWeight.Bolder)
          Text("·").fontSize(40).fontWeight(FontWeight.Bolder)
        }
        //.width(280)
        .width(this.width1)
        .justifyContent(FlexAlign.SpaceBetween)

        Text("真的").fontColor("rgb(255,77,11)").fontSize(40)
      }
      .height(300)
      .height('707')
      //.width(300)
      .justifyContent(FlexAlign.SpaceBetween)
      .border({width: 10, color: Color.Blue})
    }
    .alignItems(HorizontalAlign.Center)
    .width("100%")


  }
}