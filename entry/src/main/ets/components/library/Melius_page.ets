
@Component
export struct Melius_page {
  pathStack: NavPathStack = new NavPathStack();
  @State mode: NavigationMode = NavigationMode.Stack;

  @Builder
  MainPageContent() {
    Column() {
      Blank()
      Column() {
        Image($r('app.media.chatbackground'))
          .width('95%')
          .height(260)
          .margin({ top: 32 })
          .objectFit(ImageFit.Cover)
          .borderRadius(30)

        Text('一起来讨论吧')
          .fontSize(28).fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF').margin({ top: 16 })

        Text('点击下方，进入聊天室，问出心中所想的答案')
          .fontSize(18)
          .opacity(0.7)
          .fontColor('#FFFFFF')
          .margin({ top: 8 })
          .width('80%')
          .textAlign(TextAlign.Center)
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .layoutWeight(1)

      Row() {
        Button() {
          Text('点击一下，说点什么呗')
            .opacity(0.7)
            .fontSize(16)
        }
        .width('92%')
        .height(52)
        .backgroundColor('#1E2A6A')
        .borderRadius(26)
        .onClick(() => {
          this.pathStack.pushPath({name:"compose_page"});
        })
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .margin({ bottom: 24 })
    }
    .width('100%').height('100%')
    .backgroundColor('#0C0D25')
  }

  build() {
      NavDestination() {
        Stack() {
          this.MainPageContent()
        }
      }
      .title('点击一下，知识交流就在此刻')
      .onReady((context:NavDestinationContext) => {
        this.pathStack = context.pathStack
      })
  }
}
