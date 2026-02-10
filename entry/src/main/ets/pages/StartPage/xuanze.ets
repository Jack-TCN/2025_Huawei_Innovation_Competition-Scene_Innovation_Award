import { trustedAppService } from "@kit.DeviceSecurityKit";
import { router } from "@kit.ArkUI";

// import { promptAction } from "@kit.ArkUI";

@Styles
function itemStyle() {
  .width(356)
  .height(671)
  .margin({ top: 12, left: 12, right: 12 })
  .borderRadius(24)
  .backgroundColor('#FFFFFF')
}

@Styles
function liebiao() {
  .width('85%')
  .height('13%')
  .border({ width: 2 })
  .borderColor(Color.Black)
  .borderRadius(20)
}

@Builder
function anniu() {
  Button({ type: ButtonType.Capsule, buttonStyle: ButtonStyleMode.NORMAL }) {
    SymbolGlyph($r("sys.symbol.chevron_left")).fontSize(30)
  }.width(38)
  .height(38).backgroundColor($r('sys.color.icon_on_fourth'))
}

@Extend(Text)
function itemTextStyle() {
  .fontColor('#182431')
  .fontSize(36)
  .fontWeight(500)
  .opacity(0.4)
  .margin({ top: 82, bottom: 40 })
}


@ComponentV2
export struct xuanze {
  @Local pageInfos: NavPathStack = new NavPathStack()
  @Local currentIndex: number = 0;
  @Local firstState: ItemState = ItemState.Normal;
  @Local secondState: ItemState = ItemState.Normal;
  @Local thirdState: ItemState = ItemState.Normal;

  // @Local Rst: promptAction.ShowToastOptions = { 'message': 'Ringing mode.' };
  // @Local Vst: promptAction.ShowToastOptions = { 'message': 'Vibration mode.' };
  // @Local Sst: promptAction.ShowToastOptions = { 'message': 'Silent mode.' };

  build() {
    NavDestination() {
      Stepper({
        index: this.currentIndex
      }) {
        // 第一个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                Button({ type: ButtonType.Capsule, buttonStyle: ButtonStyleMode.NORMAL }) {
                  SymbolGlyph($r("sys.symbol.chevron_left")).fontSize(30)
                }.onClick(() => {
                 this.pageInfos.pop()
                })
                .width(38)
                .height(38).backgroundColor($r('sys.color.icon_on_fourth'))

              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 10, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题1')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('当你想要放松时，你通常会习惯选择哪种方式？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('游戏或娱乐')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('短视频、图片类内容')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('听歌或运动')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio4', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('和朋友聊天')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }
        .nextLabel('下一页')
        .status(this.firstState)

        // 第二个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 20, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }
              .padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }.width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题2')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('你是否感觉自己在使用某些“视觉类内容”时，有时会不自觉的停不下来？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('经常会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('几乎不会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }
        .nextLabel('下一页')
        .prevLabel('返回')
        .status(this.secondState)

        // 第三个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 30, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }.justifyContent(FlexAlign.Start).width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题3')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('在日常生活里，你是否越来越追求更强烈、更新鲜的感官刺激？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('是')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('基本没有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }
        .status(this.thirdState)

        // 第四个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 40, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题4')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('当你情绪低落或压力较大时，你会不会更倾向通过“看点什么”来缓解？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('经常会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('很少')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第五个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 50, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题5')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('你有没有经历过“明明已经很晚了，却还是想再看一点点”的情况？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('经常有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('几乎没有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第六个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 60, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题6')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('如果一段时间内你减少了某些“刺激性的娱乐方式”，会不会感觉心里有点空？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('有时会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('不会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第七个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 70, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题7')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('你是否曾因为无聊，而习惯性地打开某些应用或内容，虽然并不是真正需要它？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('经常')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('很少')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第八个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 80, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题8')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('某些让你放松的内容，是否在过去几年里变得越来越“强烈”才能达到同样的效果？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('是的')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('不确定')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('没有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第九个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 90, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题9')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('你是否曾在看一些内容后感到一点点“后悔”或“花太多时间了”？')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('经常')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('偶尔')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio3', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('从来不会')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }

        //第十个步骤页
        StepperItem() {
          Column() {
            Row() {
              Column() {
                anniu()
              }.justifyContent(FlexAlign.Center).width('10%')

              Column() {
                Progress({ value: 100, total: 100, type: ProgressType.Linear })
                  .color('rgba(0,255,255,1)')
                  .style({ strokeWidth: 4, enableSmoothEffect: true })
                  .height(48)
              }.padding({ right: 10 }).width('85%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%').height('15%')

            Column({ space: 11 }) {
              Text('问题10')
                .fontSize(36)
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .opacity(0.4)
              Text('你是否为某些线上内容或服务付过费？（不限类型）')
                .textAlign(TextAlign.Center)
                .fontSize(18)
                .fontColor('#0D0D0D')
                .fontWeight(FontWeight.Normal)
                .opacity(0.4)
            }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center).width('90%')

            Column() {
              List({ space: 25 }) {
                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .padding(10)
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                }

                ListItem() {
                  Flex({
                    direction: FlexDirection.Column,
                    justifyContent: FlexAlign.Center,
                    alignItems: ItemAlign.Start,
                    alignContent: FlexAlign.Start
                  }) {
                    Row({ space: 7 }) {
                      Radio({ value: 'radio2', group: 'radioGroup' }).checked(true)
                        .height(25).width(25)
                      Text('没有')
                        .fontSize(17).fontWeight(FontWeight.Normal).fontColor(Color.Black)
                    }.justifyContent(FlexAlign.Start).width('100%').padding(10)
                  }
                  .width('85%')
                  .height('13%')
                  .borderWidth(2)
                  .borderColor(Color.Black)
                  .borderRadius(20)
                  .padding(10)
                }
              }.alignListItem(ListItemAlign.Center)
              .width('100%').height('100%')
              .alignListItem(ListItemAlign.Center)

              // List({space:25}){
              //   ListItem() {
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }) {
              //       Radio({ value: 'radio1', group: 'radioGroup' }).checked(true)
              //         .height(25).width(25)
              //     }
              //     .padding(10)
              //     .width('85%')
              //     .height('13%')
              //     .borderWidth(2)
              //     .borderColor(Color.Black)
              //     .borderRadius(20)
              //   }
              //   ListItem(){
              //     Flex({
              //       direction: FlexDirection.Column,
              //       justifyContent: FlexAlign.Center,
              //       alignItems: ItemAlign.Start,
              //       alignContent: FlexAlign.Start
              //     }){
              //       Radio({value:'radio2',group:'radioGroup'}).checked(true)
              //         .height(25).width(25)
              //     }.width('85%').height('13%').borderWidth(2).borderColor(Color.Black).borderRadius(20).padding(10)
              //   }
              //
              //
              // }.alignListItem(ListItemAlign.Center)
              // .width('100%').height('100%')
              // .alignListItem(ListItemAlign.Center)
            }.width('100%').height('80%')
            .padding({ top: 50 })
            .alignItems(HorizontalAlign.Center)
          }.itemStyle()
        }
      }
      .backgroundColor('#F1F3F5')
      .onFinish(() => {
        // 此处可处理点击最后一页的Finish时的逻辑，例如路由跳转等
        this.pageInfos.pushPath({name:'name1'})
      })
      .onSkip(() => {
        // 此处可处理点击跳过时的逻辑，例如动态修改Stepper的index值使其跳转到某一步骤页等 0
        console.info('onSkip');
      })
      .onChange((prevIndex?: number, index?: number) => {
        if (index) {
          this.currentIndex = index;
        }
      })
    }
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack;
    })
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}