import image from "@ohos.multimedia.image"
import { curves, router } from "@kit.ArkUI"


@ComponentV2
export struct huanying{
  @Local pageInfos: NavPathStack = new NavPathStack()
  @Local rotateValue: number = 0; // 组件一旋转角度
  @Local translateX: number = 0; // 组件二偏移量
  @Local opacityValue: number = 1; // 组件二透明度
  build() {
      NavDestination() {
    Column(){
      Row(){
        Text('心锚')
          .fontSize(37)
          .fontColor('#F7F7F7')
          .fontWeight(FontWeight.Bold)
          .decoration({ type: TextDecorationType.Underline, color: '#FFA500' })
      }
      .padding({top:50}).width('100%').height('10%').alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Center)
      Column({space:10}) {
        Row() {
          Text('欢迎！')
            .transition(TransitionEffect.move(TransitionEdge.BOTTOM).animation({ curve: curves.springMotion() }))
            .fontColor(Color.White)
            .fontSize(35).fontWeight(FontWeight.Bold).fontStyle(FontStyle.Italic)
        }.rotate({ angle: this.rotateValue })
        .onClick(() => {
          // 第三步：调用keyframeAnimateTo接口
          this.getUIContext()?.keyframeAnimateTo({
            iterations: 1
          }, [
            {
              // 第一段关键帧动画时长为800ms，组件一顺时针旋转90度，组件二的透明度变从1变为0.6，组件二的translate从0位移到50
              duration: 800,
              event: () => {
                this.rotateValue = 90;
                this.opacityValue = 0.6;
                this.translateX = 50;
              }
            },
            {
              // 第二段关键帧动画时长为500ms，组件一逆时针旋转90度恢复至0度，组件二的透明度变从0.6变为1，组件二的translate从50位移到0
              duration: 500,
              event: () => {
                this.rotateValue = 0;
                this.opacityValue = 1;
                this.translateX = 0;
              }
            }
          ]);
        })

        .width('90%').height('15%').alignItems(VerticalAlign.Top).justifyContent(FlexAlign.Start)
        Row(){
          Text('让我们来做一个小测试吧！')
            .transition(TransitionEffect.move(TransitionEdge.BOTTOM).animation({ curve: curves.springMotion() }))
            .fontSize(22).fontWeight(FontWeight.Normal).fontColor(Color.White).fontStyle(FontStyle.Italic)
        }  .opacity(this.opacityValue)
        .translate({ x: this.translateX })
        .width('100%').height('10%').alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Start)
      }.width('90%').height('50%').justifyContent(FlexAlign.End).alignItems(HorizontalAlign.Start)
      Row(){
        Button(){
          Row({space:8}){
            Text('开始测试').fontColor(Color.Black).fontSize(21).fontStyle(FontStyle.Italic).letterSpacing(1)
            SymbolGlyph($r("sys.symbol.chevron_right")).fontSize(35).fontWeight(FontWeight.Bold)
          }
        }
        .width('42%')
        .height(50)
        .backgroundColor(Color.White)
        .fontWeight(FontWeight.Bold)
        .onClick(() => {
          this.pageInfos.pushPath({name:'xuanze'})
        })
      }.height('30%').justifyContent(FlexAlign.End).alignItems(VerticalAlign.Bottom).width('88%')
    }.backgroundImage($r('app.media.beijing')).backgroundColor('#330482').width('100%').height('100%').backgroundImageSize(ImageSize.Cover)
  }

    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .hideTitleBar(true)
    .hideBackButton(true)
}}