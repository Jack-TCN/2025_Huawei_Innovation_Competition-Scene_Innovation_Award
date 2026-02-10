import { PersistenceV2 } from '@kit.ArkUI'
import { SystemOptions } from '../../model/SystemOptions'


@ComponentV2
export struct qianming {
  @Local pageInfos: NavPathStack = new NavPathStack()
  @Local option_system: SystemOptions =
    PersistenceV2.connect(SystemOptions, 'SystemOptions', () => new SystemOptions())!

  build() {
    NavDestination() {
      Column() {
        Column() {
          Column() {
            Button() {
              SymbolGlyph($r('sys.symbol.chevron_left'))
                .fontSize(40)
                .fontWeight(FontWeight.Bold)
                .fontColor([Color.White])
            }
            .onClick(() => {
              this.pageInfos.pop()
            })
            .borderRadius(30)
            .width(38)
            .height(38)
            .backgroundColor('#171238')

          }.padding(20).height('100%')
        }.width('100%').height('8%').alignItems(HorizontalAlign.Start)

        Column({ space: 10 }) {
          Text('签署你的承诺')
            .fontSize(35)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
          Text('最后，请为自己做一个选择：\n' +
            '拥抱更健康的生活方式，放下那些消耗能量的内容。')
            .textAlign(TextAlign.Center)
            .fontSize(16)
            .fontColor(Color.Gray)
        }.alignItems(HorizontalAlign.Center)

        Column() {
          Column() {
            Text('(开发中)')
              .fontSize(29).fontWeight(FontWeight.Bold).fontColor(Color.Black)
          }
          .width('100%')
          .height('60%')
          .backgroundColor(Color.White)
          .borderRadius(10)
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        }
        .width('90%')
        .height('60%')
        .justifyContent(FlexAlign.Center)

        Row() {
          Button() {
            Row({ space: 8 }) {
              Text('心锚之旅').fontColor(Color.Black).fontSize(23).fontStyle(FontStyle.Italic).letterSpacing(1)
              SymbolGlyph($r("sys.symbol.chevron_right")).fontSize(40).fontWeight(FontWeight.Bold)
            }
          }
          .width('42%')
          .height(50)
          .backgroundColor(Color.White)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {

            this.pageInfos.pushPath({ name: '神来' }) //接入
            this.option_system.firstStart = false

          })
        }.height('20%').justifyContent(FlexAlign.Center).padding({ bottom: 20 })
      }.width('100%').height('100%')
      .backgroundColor('#171238')
    }
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .hideTitleBar(true)
    .hideBackButton(true)
    .height('100%')
    .width('100%')
  }
}