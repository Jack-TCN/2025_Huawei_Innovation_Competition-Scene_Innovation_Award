

function getSwiperData(): number[] {
  const list: number[] = [];
  for (let i = 1; i <= 5; i++) {
    list.push(i);
  }
  return list;
}

@ComponentV2
export struct name1 {
  @Local pageInfos: NavPathStack = new NavPathStack()
  private DISPLAY_COUNT: number = 1;
  private MIN_SCALE: number = 0.75;
  @Local opacityList: number[] = [];
  @Local scaleList: number[] = [];
  @Local translateList: number[] = [];
  @Local zIndexList: number[] = [];
  @Local list: number[] = getSwiperData();

  build() {
    NavDestination() {
      Column() {
        Swiper() {
          Column() {
            Row() {
              Text('心锚')
                .fontSize(37)
                .fontColor('#F7F7F7')
                .fontWeight(FontWeight.Bold)
                .decoration({ type: TextDecorationType.Underline, color: '#FFA500' })
            }
            .padding({ top: 50 })
            .width('100%')
            .height('10%')
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

            Row() {
              Image($r('app.media.P1'))
                .width('65%').height('65%')
            }
            .padding({ top: 60 })
            .width('100%')
            .height('40%')
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)

            Column({ space: 17 }) {
              Row() {
                Text('幻象遮心').fontSize(29).fontWeight(FontWeight.Bold).fontColor(Color.White)
              }.width('92%').height('7%').justifyContent(FlexAlign.Center).alignItems(VerticalAlign.Center)

              Column({ space: 7 }) {
                Text('越容易获得的幻想，越难感受真实')
                  .textAlign(TextAlign.Center)
                  .fontStyle(FontStyle.Italic)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .letterSpacing(1)
                Text('的温柔')
                  .textAlign(TextAlign.Center)
                  .fontStyle(FontStyle.Italic)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .letterSpacing(1)
              }.width('77%').height('5%').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
            }
          }.backgroundColor('#C72B32')
          .width('100%').height('100%')

          Column() {
            Row() {
              Text('心锚')
                .fontSize(37)
                .fontColor('#F7F7F7')
                .fontWeight(FontWeight.Bold)
                .decoration({ type: TextDecorationType.Underline, color: '#FFA500' })
            }
            .padding({ top: 50 })
            .width('100%')
            .height('10%')
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

            Row() {
              Image($r('app.media.P2'))
                .width('80%').height('80%')
            }
            .padding({ top: 90 })
            .width('100%')
            .height('40%')
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)

            Column({ space: 17 }) {
              Row() {
                Text('欲影淡情').fontSize(29).fontWeight(FontWeight.Bold).fontColor(Color.White)
              }.width('95%').height('7%').justifyContent(FlexAlign.Center).alignItems(VerticalAlign.Center)

              Column({ space: 7 }) {
                Text('逾半沉溺者言，对现实亲密渐失兴')
                  .textAlign(TextAlign.Center)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
                Text('致,身心的情愫亦悄然淡去')
                  .textAlign(TextAlign.Center)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
              }.width('77%').height('5%').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
            }
          }.backgroundColor('#C72B32')
          .width('100%').height('100%')

          Column() {
            Row() {
              Text('心锚')
                .fontSize(37)
                .fontColor('#F7F7F7')
                .fontWeight(FontWeight.Bold)
                .decoration({ type: TextDecorationType.Underline, color: '#FFA500' })
            }
            .padding({ top: 50 })
            .width('100%')
            .height('10%')
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

            Row() {
              Image($r('app.media.P3'))
                .width('80%').height('80%')
            }
            .padding({ top: 90 })
            .width('100%')
            .height('40%')
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)

            Column({ space: 17 }) {
              Row() {
                Text('深感怅然').fontSize(29).fontWeight(FontWeight.Bold).fontColor(Color.White)
              }.width('95%').height('7%').justifyContent(FlexAlign.Center).alignItems(VerticalAlign.Center)

              Column({ space: 7 }) {
                Text('多巴胺水平的失衡会让你需要更多')
                  .textAlign(TextAlign.Center)
                  .fontStyle(FontStyle.Italic)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                Text('的多巴胺才能感知愉悦')
                  .textAlign(TextAlign.Center)
                  .fontStyle(FontStyle.Italic)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
              }.width('77%').height('5%').justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
            }
          }.backgroundColor('#C72B32')
          .width('100%').height('100%')

          Column() {
            Row() {
              Text('心锚')
                .fontSize(37)
                .fontColor('#F7F7F7')
                .fontWeight(FontWeight.Bold)
                .decoration({ type: TextDecorationType.Underline, color: '#FFA500' })
            }
            .padding({ top: 50 })
            .width('100%')
            .height('10%')
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

            Row() {
              Image($r('app.media.P4'))
                .width('100%').height('80%')
            }
            .padding({ top: 90 })
            .width('100%')
            .height('40%')
            .justifyContent(FlexAlign.Center)
            .alignItems(VerticalAlign.Center)

            Column({ space: 7 }) {
              Row() {
                Text('疗愈之途')
                  .fontSize(29)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
              }.width('95%').height('7%').justifyContent(FlexAlign.Center).alignItems(VerticalAlign.Center)

              Column({ space: 7 }) {
                Text('让大脑可慢慢重置多巴胺的感知，')
                  .textAlign(TextAlign.Center)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
                Text('让人际关系渐趋健康，身')
                  .textAlign(TextAlign.Center)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
                Text('心状态也愈发舒展')
                  .textAlign(TextAlign.Center)
                  .letterSpacing(1)
                  .fontSize(18)
                  .fontWeight(FontWeight.Normal)
                  .fontColor(Color.White)
                  .fontStyle(FontStyle.Italic)
              }
              .width('77%')
              .height('5%')
              .justifyContent(FlexAlign.Center)
              .alignItems(HorizontalAlign.Center)
              .padding({ top: 10 })
            }

            Row() {
              Button() {
                Row({ space: 8 }) {
                  Text('下一步').fontColor(Color.Black).fontSize(23).fontStyle(FontStyle.Italic).letterSpacing(1)
                  SymbolGlyph($r("sys.symbol.chevron_right")).fontSize(40).fontWeight(FontWeight.Bold)
                }
              }
              .width('38%')
              .height(50)
              .backgroundColor(Color.White)
              .fontWeight(FontWeight.Bold)
              .onClick(() => {
                this.pageInfos.pushPath({ name: 'tuijian' })
              })
            }.height('40%').justifyContent(FlexAlign.End)
          }.backgroundColor('#173D85')
          .width('100%').height('100%')
        }
        .indicator(new DotIndicator())
        .effectMode(EdgeEffect.Fade)
        .loop(false)
        .height('100%')
        .indicator(true)
        .displayCount(this.DISPLAY_COUNT, true)
        .customContentTransition({
          timeout: 1000,
          transition: (proxy: SwiperContentTransitionProxy) => {
            if (proxy.position <= proxy.index % this.DISPLAY_COUNT ||
              proxy.position >= this.DISPLAY_COUNT + proxy.index % this.DISPLAY_COUNT) {
              // 同组页面完全滑出视窗外时，重置属性值
              this.opacityList[proxy.index] = 1.0;
              this.scaleList[proxy.index] = 1.0;
              this.translateList[proxy.index] = 0.0;
              this.zIndexList[proxy.index] = 0;
            } else {
              // 同组页面未滑出视窗外时，对同组中左右两个页面，逐帧根据position修改属性值
              if (proxy.index % this.DISPLAY_COUNT === 0) {
                this.opacityList[proxy.index] = 1 - proxy.position / this.DISPLAY_COUNT;
                this.scaleList[proxy.index] =
                  this.MIN_SCALE + (1 - this.MIN_SCALE) * (1 - proxy.position / this.DISPLAY_COUNT);
                this.translateList[proxy.index] =
                  -proxy.position * proxy.mainAxisLength +
                    (1 - this.scaleList[proxy.index]) * proxy.mainAxisLength / 2.0;
              } else {
                this.opacityList[proxy.index] = 1 - (proxy.position - 1) / this.DISPLAY_COUNT;
                this.scaleList[proxy.index] =
                  this.MIN_SCALE + (1 - this.MIN_SCALE) * (1 - (proxy.position - 1) / this.DISPLAY_COUNT);
                this.translateList[proxy.index] = -(proxy.position - 1) * proxy.mainAxisLength -
                  (1 - this.scaleList[proxy.index]) * proxy.mainAxisLength / 2.0;
              }
              this.zIndexList[proxy.index] = -1;
            }
          }
        })
      }
    }
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .height('100%').width('100%')
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}