import { BusinessError } from '@kit.BasicServicesKit'
import { router } from '@kit.ArkUI'


@ComponentV2
export  struct tuijian{
  @Local pageInfos: NavPathStack = new NavPathStack()
  build() {
    NavDestination() {
    Column(){
      Column(){
        Column(){
          Button(){
            SymbolGlyph($r('sys.symbol.chevron_left'))
              .fontSize(40)
              .fontWeight(FontWeight.Bold)
              .fontColor([Color.White])
          }.onClick(()=>{
            this.pageInfos.pop()
          })
          .width(38)
          .height(38).backgroundColor('#171238')
        }.padding(20).height('100%')
      }.width('100%').height('8%').alignItems(HorizontalAlign.Start)
      Column(){
        Text('你有推荐吗？')
          .fontSize(35).fontWeight(FontWeight.Bold).fontColor(Color.White).padding({left:15})
        Text('你可以跳过这一步')
          .fontColor(Color.Gray).fontSize(15).padding({left:15,top:18})
      }.width('100%').alignItems(HorizontalAlign.Start).padding({left:15,top:20})
      Column(){
        TextInput({placeholder:'推荐码'})
          .margin({left:36,right:36})
          .height(58)
          .enterKeyType(EnterKeyType.Done)
          .borderRadius($r('sys.float.corner_radius_level12'))
          .borderWidth(1)
          .borderColor(Color.White)
          .fontSize(10)
          .fontWeight(FontWeight.Regular)
          .backgroundColor('#0A0629')
          .caretStyle({ color: $r('sys.color.font_emphasize') })
          .type(InputType.Normal)
          .fontColor('#4A4D65')
          .placeholderFont({ size: $r('sys.float.Body_L'), weight: FontWeight.Regular })
      }.width('100%').height('65%')
      .justifyContent(FlexAlign.Center)
      Column(){
        Button('下一步', { type: ButtonType.Capsule })
          .buttonStyle(ButtonStyleMode.NORMAL)
          .controlSize(ControlSize.NORMAL)
          .width('90%')
          .height(50)
          .backgroundColor(Color.White)
          .onClick(() => {
          this.pageInfos.pushPath({name:'qianming'})
          })
      }.width('100%').height('10%').justifyContent(FlexAlign.End)
    }
    .width('100%').height('100%').backgroundColor('#171238')
    }
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .hideTitleBar(true)
    .hideBackButton(true).height('100%').width('100%')
  }
}