// 参考页面：/pages/参考/ChatPage.ets 的样式与交互，以下实现为对话页面（使用写死数据，避免 any）

export class messageObj {
  sender: string = '';
  msg: ResourceStr = '';
}

@Observed
export class Item {
  id: number = 0;
  image: Resource = $r('app.media.Others');
  name: string = '';
  message: Array<messageObj> = [];
  isNewMessage: boolean = false;
  time: ResourceStr = '';
  @Track isTop: boolean = false;
}

@Component
export default struct compose_page {
  private scroller: Scroller = new Scroller();
  pathStack: NavPathStack = new NavPathStack();
  @State inputMessage: string = '';
  @State isRefreshing: boolean = false;
  // 使用写死的数据初始化对话信息
  @State itemInfo: Item = {
    id: 1,
    image: $r('app.media.Others'),
    name: '对话框',
    message: [
      { sender: 'others', msg: '你好，欢迎来到 神的天堂！' },
      { sender: 'myself', msg: '你好，这里是一个示例对话页面。' },
      { sender: 'others', msg: '你可以在下方输入消息发送。' },
      { sender: 'myself', msg: '好的，我试试看。' },
      { sender: 'others', msg: '支持下拉刷新加载历史消息。' },
      { sender: 'myself', msg: 'UI 气泡样式与参考页一致。' },
      { sender: 'others', msg: '滚动到底部以查看最新消息。' },
      { sender: 'myself', msg: '神知道了，汝可以退下了' },
      { sender: 'others', msg: '如果需要，可替换为真实数据源。' },
      { sender: 'others', msg: '祝你开发顺利～' }
    ],
    isNewMessage: false,
    time: '12:00',
    isTop: false
  };
  @State itemMessage: messageObj[] = [];
  @State showItemMessage: messageObj[] = [];
  @State startIndex: number = 0;

  getLastTenElements(arr: messageObj[]) {
    this.startIndex = Math.max(0, this.startIndex -= 10);
    if (!Array.isArray(arr) || arr.length < 10 || this.startIndex === 0) {
      this.showItemMessage = arr;
      return;
    }
    const lastTenElements: messageObj[] = arr.slice(this.startIndex, this.startIndex + 10);
    this.showItemMessage.unshift(...lastTenElements);
  }

  build() {
    NavDestination() {
      Column() {
        Column() {

            // // 列表 + 滚动到底部（初始索引基于 itemMessage，规避对象未定义提示）
            List({ space: 10, scroller: this.scroller, initialIndex: this.itemMessage.length - 1 }) {
              ForEach(this.showItemMessage, (item: messageObj, index: number) => {
                ListItem() {
                  if (item.sender === 'others') {
                    Row() {
                      Image(this.itemInfo.image)
                        .width(36)
                        .height(36)
                        .margin({ right: 8 })

                      Text(item.msg)
                        .fontSize(16)
                        .constraintSize({ maxWidth: '70%' })
                        .backgroundColor('#F1F3F5')
                        .borderRadius(12)
                        .padding({
                          top: 8,
                          bottom: 8,
                          left: 12,
                          right: 12
                        })
                    }
                    .width('100%')
                    .constraintSize({ minHeight: 48 })
                    .justifyContent(FlexAlign.Start)
                  } else {
                    Row() {
                      Text(item.msg)
                        .fontSize(16)
                        .backgroundColor('#F1F3F5')
                        .borderRadius(12)
                        .padding({
                          top: 8,
                          bottom: 8,
                          left: 12,
                          right: 12
                        })

                      Image($r('app.media.Avatar'))
                        .width(36)
                        .height(36)
                        .margin({ left: 8 })
                    }
                    .width('100%')
                    .height(48)
                    .justifyContent(FlexAlign.End)
                  }
                }
              })
            }
            .onAppear(() => {
              this.scroller.scrollEdge(Edge.Bottom);
            })
            .scrollBar(BarState.Off)
            .contentEndOffset(8)
            .width('100%')
            .height('100%')
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 16, right: 16 })
        .justifyContent(FlexAlign.Start)
        .expandSafeArea([SafeAreaType.KEYBOARD])

        // 底部输入区域
        Column() {
          Row() {
            TextInput({ placeholder: '一起讨论，一起进步', text: this.inputMessage })
              .width('78%')
              .height(48)
              .padding({ left: 16, right: 16 })
              .onFocus(() => {
                // 键盘弹起时主动滚动到底部，确保最近消息可见
                this.scroller.scrollEdge(Edge.Bottom);
              })
              .onBlur(() => {
                this.scroller.scrollEdge(Edge.Bottom);
              })
              .onChange((value: string) => {
                this.inputMessage = value;
              }).backgroundColor('#1E2A6A')

            Row() {
              Row({ space: 12 }) {
                // 使用文本箭头，避免引用不存在的媒体资源
                Button() {
                  Text('↑')
                    .fontSize(18)
                }
                .width(48)
                .height(48)
                .borderRadius(24)
                .backgroundColor(this.inputMessage === '' ? '#C0C4CC' : '#4F6BFF')
                .onClick(() => {
                  const content: string = this.inputMessage.trim();
                  if (content === '') {
                    return;
                  }
                  const newMsg: messageObj = { sender: 'myself', msg: content };
                  // 保持完整历史：同时追加到总集合与当前展示集合，不再重置为最后10条
                  this.itemMessage.push(newMsg);
                  this.showItemMessage.push(newMsg);
                  this.scroller.scrollEdge(Edge.Bottom);
                  this.inputMessage = '';
                })
              }
            }
          }
          .width('100%')
          .padding({ left: 12, right: 12, bottom: 20 })
          // .justifyContent(FlexAlign.SpaceBetween)
        }
        .padding({ top: 8, bottom: 8 })

        .width('100%')
        .height(80)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#0C0D25')
    }
    .title(this.itemInfo.name)
    .height('100%')
    .width('100%')
    .onReady((content: NavDestinationContext) => {
      // 初始化展示为最近 10 条，并做空值保护
      this.itemMessage = this.itemInfo?.message ?? [];
      this.startIndex = this.itemMessage.length - 10;
      this.showItemMessage = this.itemMessage.slice(-10);
      if (content && content.pathStack) {
        this.pathStack = content.pathStack;
      }
    })
  }
}