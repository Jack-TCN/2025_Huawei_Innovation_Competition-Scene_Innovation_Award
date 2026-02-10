
export interface ReadingParam {
  title: string;
  content: string;
  id:number
}

@Component
export default struct Reading {
  @State private paragraphs: string[] = [];
  @State private receivedTitle: string = "";
  @State private receiveid: number = 0;
  private pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {

      Column() {

        // ✅ 顶部导航：只有返回键 + “Articles”
        Row() {
          SymbolGlyph($r('sys.symbol.arrow_left'))
            .fontSize(26)
            .fontColor([Color.White])
            .onClick(() => this.pathStack.pop())

          Text("返回")
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .margin({ left: 10 })

          Blank()

          Text("确定你看明白了？")
            .fontSize(14)
            .fontColor('#AAAAAA')
        }
        .padding({ left: 20, right: 20, top: 20, bottom: 10 })
        .width("100%")


        // ✅ 圆圈 + 标题区域
        Column() {

          // 圆圈
          Column() {
            Text(`${this.receiveid}`)
              .fontSize(24)
              .fontColor('#FFFFFF')
              .fontWeight(FontWeight.Bold)
              .textAlign(TextAlign.Center)
          }
          .width(60)
          .height(60)
          .borderRadius(30)
          .backgroundColor('#D26BDD')
          .alignSelf(ItemAlign.Center)
          .justifyContent(FlexAlign.Center)
          .margin({ bottom: 12 })

          // ✅ 大标题显示在圆圈下面（你要的效果）
          Text(this.receivedTitle)
            .fontSize(23)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .textAlign(TextAlign.Center)
            .padding({ left: 25, right: 25 })

        }
        .margin({ bottom: 20 })


        // ✅ 内容卡片
        List(){
          ListItem(){
            Scroll() {
              Column() {
                  ForEach(this.paragraphs, (p: string) => {
                    Text(p)
                      .fontSize(20)
                      .fontColor('#E8E8E8')
                      .lineHeight(28)
                      .margin({ bottom: 18 })
                      .fontWeight(FontWeight.Medium)
                      .fontStyle(FontStyle.Italic)      // 轻微倾斜
                      .letterSpacing(1)                 // 字距更好看
                      .lineHeight(30)                   // 行距更舒服
                      .shadow({
                        radius: 8,
                        color: '#00000040',
                        offsetX: 1,
                        offsetY: 2
                      })
                  })
                }
                .backgroundColor('#101738')
            }
            .width("100%")
            .height(500)
            .scrollBar(BarState.Off)
            .borderRadius(33)
          }
        }
      }
      .width("100%")
      .height("100%")
      .backgroundColor('#0A0F2D')

    }
    .hideTitleBar(true)
    .hideBackButton(true)
    .hideToolBar(true)

    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;

      const data = context.pathInfo.param as ReadingParam;

      this.receivedTitle = data.title;
      this.paragraphs = data.content.split(/\n\s*\n/);
      this.receiveid = data.id;
    })

  }
}
