import { fit_page } from './fit_page'
import { music_page } from './music_page'
import { ocean_page } from './ocean_page'
import { fire_page } from './fire_page'
import { forest_page } from './forest_page'
import { lesson_page } from './lesson_page'
import { morning_page } from './morning_page'
import { Melius_page } from './Melius_page'
import Reading from './Reading'
import compose_page from './compose_page'

// 配色方案
const glassTop = 'rgba(18,22,40,0.85)';
const bgMain = '#0A0F2D';
const cardBg1 = '#0F173A';
const cardBg2 = 'rgba(255,255,255,0.06)';
const cardBg3 = 'rgba(255,255,255,0.05)';
const cardBg4 = 'rgba(255,255,255,0.06)';

const textMain = '#F5F5F5';
const textSub = '#CCCCCC';

@ComponentV2
export struct libraryIndex {
  private librarypathStack: NavPathStack = new NavPathStack();
  @Local message: string = 'Library';
  @Local message2: string = '自习教室';
  @Local message3: string = '学习一些相关有趣课程';
  @Local message4: string = '科普环节';

  @Builder
  pageMap(name: string) {

    if (name === "fit_page") {
      fit_page()
    } else if (name === "music_page") {
      music_page()
    } else if (name ===
      "ocean_page") {
      ocean_page()
    } else if (name === "fire_page") {
      fire_page()
    } else if (name ===
      "forest_page") {
      forest_page()
    } else if (name === "morning_page") {
      morning_page()
    } else if (name ===
      "lesson_page") {
      lesson_page()
    } else if (name === "Melius_page") {
      Melius_page()
    } else if (name ===
      'Reading') {
      Reading()
    } else if (name === 'compose_page') {
      compose_page()
    }

  }

  build() {
    Navigation(this.librarypathStack) {
      Stack() {
        // Scroll 内容层
        Scroll() {
          Column({ space: 22 }) {

            // 30 day challenge 区块
            Row({ space: 20 }) {
              Image($r("app.media.fit"))
                .borderRadius(20)
                .width(35)
                .height(35)

              Column({ space: 4 }) {
                Text('30 day challenge')
                  .fontSize(17).fontWeight(FontWeight.Bold)
                  .fontColor('#FFFFFF')

                Text('0/6 completed')
                  .fontSize(15).fontColor('#BBBBBB')
              }
              .alignItems(HorizontalAlign.Start)
            }
            .width('100%')
            .height(80)
            .padding(12)
            .backgroundColor(cardBg2)
            .borderRadius(20)
            .shadow({ radius: 10, color: 'rgba(0,0,0,0.35)', offsetY: 4 })
            .alignItems(VerticalAlign.Center)
            .onClick(() => this.librarypathStack.pushPath({ name: "fit_page" }))

            // 自习区块
            Column() {
              Row() {
                Text(this.message2)
                  .fontSize(18).fontWeight(FontWeight.Bold)
                  .fontColor(textMain)

                SymbolGlyph($r('sys.symbol.arrow_right'))
                  .fontSize(24)
                  .fontColor([Color.White])
              }
              .justifyContent(FlexAlign.SpaceBetween)
              .padding({
                left: 16,
                right: 16,
                top: 10,
                bottom: 10
              })
              .backgroundColor(cardBg2)
              .borderRadius(12)
              .width('100%')

              Grid() {
                GridItem() {
                  MindCard('海洋自习室', $r("app.media.ocean"))
                }
                .onClick(() => this.librarypathStack.pushPath({ name: "ocean_page" }))

                GridItem() {
                  MindCard('野营自习室', $r("app.media.fire"))
                }
                .onClick(() => this.librarypathStack.pushPath({ name: "fire_page" }))

                GridItem() {
                  MindCard('森林自习室', $r("app.media.forest"))
                }
                .onClick(() => this.librarypathStack.pushPath({ name: "forest_page" }))

                GridItem() {
                  MindCard('早晨自习室', $r("app.media.morning"))
                }
                .onClick(() => this.librarypathStack.pushPath({ name: "morning_page" }))
              }
              .padding({ top: 16, bottom: 12 })
              .columnsTemplate('1fr 1fr')
              .columnsGap(12)
              .rowsGap(12)
            }
            .width('100%')
            .padding(10)
            .shadow({ radius: 8, color: 'rgba(0,0,0,0.35)', offsetY: 4 })


            // lesson 区块（Your next lesson）
            Column() {
              Row() {
                Column({ space: 4 }) {
                  Text(this.message3)
                    .fontSize(18).fontWeight(FontWeight.Bold)
                    .fontColor("#FFFFFF")

                  Text("科普环节")
                    .fontSize(14)
                    .fontColor("#CCCCCC")
                }
                .layoutWeight(1)
                .padding({ top: 6 })
                .alignItems(HorizontalAlign.Start)

                Column() {
                  Image($r("app.media.book"))
                    .width(28).height(28)
                }
                .width(52)
                .height(52)
                .borderRadius(26)
                .backgroundColor("#FFFFFF")
                .justifyContent(FlexAlign.Center)
                .alignItems(HorizontalAlign.Center)
              }
              .padding({ left: 20, right: 20, top: 18 })


              // Start Now 按钮（渐变 + 阴影）
              Button("Start Now")
                .fontSize(19)
                .fontWeight(FontWeight.Medium)
                .fontColor("#FFFFFF")
                .backgroundColor("linear-gradient(90deg, #6A88FF, #3B5BFF)")
                .borderRadius(28)
                .width("92%")
                .height(52)
                .alignSelf(ItemAlign.Center)
                .margin({ top: 20, bottom: 24 })
                .shadow({
                  radius: 20,
                  color: "rgba(20, 20, 50, 0.45)",
                  offsetY: 10
                })
                .scale({ x: 1, y: 1 }) // 默认,添加点击出现阴影的效果
                .stateStyles({
                  pressed: { scale: { x: 0.985, y: 0.985 } }
                })

            }
            .width("100%")
            .backgroundColor(cardBg3)
            .borderRadius(22)
            .shadow({ radius: 8, color: 'rgba(0,0,0,0.40)', offsetY: 4 })
            .onClick(() => this.librarypathStack.pushPath({ name: "lesson_page" }))


            // 讨论室
            Row() {
              Column() {
                SymbolGlyph($r('sys.symbol.message_on_message_fill'))
                  .fontSize(55)
                  .backgroundColor('#2C409A')
                  .borderRadius(12)
                  .padding(12)
              }
              .padding({ left: 16 })

              Column({ space: 4 }) {
                Text('讨论室')
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(textMain)

                Text('畅所欲言，问所想问')
                  .fontSize(18)
                  .fontColor(textSub)
              }
              .padding({ left: 14 })
            }
            .width('100%')
            .backgroundColor(cardBg4)
            .borderRadius(22)
            .padding({ top: 10, bottom: 10 })
            .shadow({ radius: 8, color: 'rgba(0,0,0,0.35)', offsetY: 4 })
            .onClick(() => this.librarypathStack.pushPath({ name: "Melius_page" }))

          }
          .padding({
            left: 16,
            right: 16,
            top: 80,
            bottom: 20
          })
        }
        .scrollBar(BarState.Auto)
        .backgroundColor(bgMain)


        //  悬浮顶部标题（固定）
        Column() {
          Text(this.message)
            .fontSize(28)
            .fontWeight(FontWeight.Bolder)
            .fontColor(textMain)
            .fontStyle(FontStyle.Italic)
            .letterSpacing(1.5)
            .padding({ left: 18, top: 16, bottom: 12 })
            .width('100%')

          // 一条分隔线
          Rect()
            .height(1)
            .width('100%')
        }
        .backgroundColor(glassTop)
        .zIndex(99)
        .position({ x: 0, y: 0 })
        .width('100%')
        .shadow({ radius: 10, color: 'rgba(0,0,0,0.35)', offsetY: 4 })
      }
    }
    .navDestination(this.pageMap)
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .hideToolBar(true)
    .height("90%")
  }
}


// 卡片组件
@Builder
function MindCard(title: string, imgRes: Resource) {
  Stack() {
    Image(imgRes).objectFit(ImageFit.Cover).borderRadius(18)
    Rect().fillOpacity(0.10).borderRadius(18)

    Column({ space: 8 }) {
      Text(title)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#fff')

      Row({ space: 10 }) {
        Text('▶').fontSize(12).fontColor('#fff')
        Text('进入').fontSize(14).fontColor('#fff')
      }
      .padding({
        left: 10,
        right: 12,
        top: 6,
        bottom: 6
      })
      .backgroundColor('rgba(0,0,0,0.40)')
      .borderRadius(16)
    }
    .align(Alignment.BottomStart)
    .padding(12)
  }
  .height(140)
  .borderRadius(18)
  .shadow({ radius: 8, color: 'rgba(0,0,0,0.35)', offsetY: 4 })
}
