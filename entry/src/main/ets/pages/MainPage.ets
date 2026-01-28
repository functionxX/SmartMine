import {HMRouter, HMRouterMgr,HMLifecycle,IHMLifecycle, HMLifecycleContext} from '@hadss/hmrouter'
import promptAction from '@ohos.promptAction';
//import { EquipmentMonitor } from './EquipmentMonitor';
import { EquipmentMonitor3 } from './EquipmentMonitor3';
import { HomePage } from './HomePage';

//1. 定义路由页面的生命周期对象
// @HMLifecycle({lifecycleName:"ExitAppLifeCircle"})
// export class ExitAppLifeCircle implements IHMLifecycle{
//   time:number = 0 //记录上一次点击的时间
//   // 监听返回行为
//   onBackPressed(ctx: HMLifecycleContext): boolean {
//     let now = new Date().getTime()  //获取当前时间
//     // console.log("点击了返回键",now);
//     if(now-this.time>1000){
//       this.time = now
//       // 方法1：使用鸿蒙内置独立包
//       // promptAction.showToast({message:"再次操作退出应用"})
//
//       // 方法2：使用context上下文对象
//       ctx.uiContext.getPromptAction().showToast({message:"再次操作退出应用"})
//       return true  //不执行返回
//     }else{
//       return false //执行返回
//     }
//   }
//
//   onResult(ctx: HMLifecycleContext, result?: object): void {
//     console.log("MainPage的onResult执行了",JSON.stringify(result));
//   }
// }

// 2. 配置生命周期
//@HMRouter({pageUrl:"MainPage",lifecycle:"ExitAppLifeCircle"})

@HMLifecycle({lifecycleName:'OnlyOneLifecircle'})
export class OnlyOneLifecycle implements IHMLifecycle{
  onResult(ctx: HMLifecycleContext, result?: object): void {
    console.error('取消编辑设置',JSON.stringify(result))
  }
}


@HMRouter({pageUrl:"MainPage",lifecycle:"OnlyOneLifecircle"})
@Component
export struct MainPage {
  @State fontColor: string = '#999';
  @State selectedFontColor: Resource = $r("app.color.select_icon_color");
  @State currentIndex: number = 0;
  @State selectedIndex: number = 0;  //记录被选中的菜单
  private controller: TabsController = new TabsController();
  mainTabIcon = [
    ["house_fill","house"],
    ["square_fill_grid_2x2","square_grid_2x2"],
    ["clean_fill","clean"],
    ["person_2_fill","person_2"],
  ]

  // 轻量级UI封装底部每个菜单结构
  @Builder tabBuilder(index: number, name: string) {
    Column() {
      // mainTabIcon[0][1] = "house"
      SymbolGlyph($r("sys.symbol."+this.mainTabIcon[index][this.selectedIndex===index?0:1]))
        .fontSize(24).margin({top:5})
        .fontColor([this.selectedIndex === index ? this.selectedFontColor : this.fontColor])
      Text(name)
        .fontColor(this.selectedIndex === index ? this.selectedFontColor : this.fontColor)
        .fontSize(16)
        .fontWeight(this.selectedIndex === index ? 500 : 400)
        .lineHeight(22)
        .margin({ top: 0, bottom: 5 })

    }.width('100%')
  }

  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex, controller: this.controller }) {
        TabContent() {
          HomePage()
        }.tabBar(this.tabBuilder(0, '首页'))

        TabContent() {
          EquipmentMonitor3()
        }.tabBar(this.tabBuilder(1, '设备'))

        TabContent() {
          Column().width('100%').height('100%').backgroundColor('#FFBF00')
        }.tabBar(this.tabBuilder(2, '粉尘'))

        TabContent() {
          Column().width('100%').height('100%').backgroundColor('#E67C92')
        }.tabBar(this.tabBuilder(3, '工人'))
      }
      .vertical(false)
      .barMode(BarMode.Fixed)
      .barWidth(360)
      .barHeight(56)
      .animationDuration(400)
      .onChange((index: number) => {
        // currentIndex控制TabContent显示页签
        this.currentIndex = index;
        this.selectedIndex = index;
      })
      .onAnimationStart((index: number, targetIndex: number, event: TabsAnimationEvent) => {
        if (index === targetIndex) {
          return;
        }
        // selectedIndex控制自定义TabBar内Image和Text颜色切换
        this.selectedIndex = targetIndex;
      })
      // .width(360)
      // .height(296)
      // .margin({ top: 52 })
      .backgroundColor('#F1F3F5')
    }.width('100%')
  }
}