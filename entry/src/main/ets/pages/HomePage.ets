/**
 * Copyright (C), 2025-11-07
 * @author ZestBox
 * @date 2025-11-07 
 * @version 1.0
 * @description:
 */
import { XComponentView } from '../components/XComponentView';
//import { PublishView, XComponentView } from '../components/XComponentView';
import { curves, PersistenceV2, promptAction } from '@kit.ArkUI';
import CameraService from '../model/CameraService';
import { AnimatedTextView } from '../components/AnimatedTextView';
import { common } from '@kit.AbilityKit';
import { PermissionUtils } from '../utils/PermissionUtils';
import CameraServiceCrop from '../model/CameraServiceCrop';
import { test } from './test';
import { libraryIndex } from '../components/library/libraryIndex';
import { Login } from '../components/Login';
import { SystemOptions } from '../model/SystemOptions';


interface ListText {
  title: string,
  content: string,
  image: ResourceStr
}

interface tarBarList {
  index: number,
  item: TabBarOptions, // 你原来使用的类型，保持不变
}

@ComponentV2
export struct HomePage {
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();
  @Local cameraDeviceIndex: number = 0; // 相机设备索引
  @Local option_system: SystemOptions =
    PersistenceV2.connect(SystemOptions, 'SystemOptions', () => new SystemOptions())!

  aboutToDisappear(): void {
    CameraService.releaseCamera();
  }

  @Local tarBarListText: ListText[] =
    [{ title: '表现下降', content: '状态不在最佳', image: $r('app.media.data_decline') },
      { title: '专注断裂', content: '难以持续在任务上', image: $r('app.media.eyes_break') },
      { title: '情绪耗竭', content: '易烦躁且易低落', image: $r('app.media.sadface') },
      { title: '动机走低', content: '易成为空想主义者', image: $r('app.media.data_decline') },

    ]
  scrollerForList: Scroller = new Scroller();
  scrollerOutside: Scroller = new Scroller();
  /**
   *  //以下是透明Tab功能
   */
  // ===== 你已有的状态（保留命名不变）=====
  @Local OutsideSelectedIndex: number = 0;
  @Local tarBarList: tarBarList[] = [
    { index: 0, item: { icon: $r('sys.symbol.house_fill'), text: 'Home' } },
    { index: 1, item: { icon: $r('sys.symbol.worldclock_fill_2'), text: 'Analytics' } },
    { index: 2, item: { icon: $r('sys.symbol.book_pages_fill_1'), text: 'Library' } },
    { index: 3, item: { icon: $r('sys.symbol.person_crop_circle_fill_1'), text: 'Profile' } },
  ];
  @Local private perTabWidthVp: number = 0; // 单个 tab 的实际宽度（vp）= Stack 实际宽度 / 个数
  @Local private dragStartIndex: number = 0; // 手势开始时“选中索引”的快照
  @Local private dragAccumX: number = 0; // 本次手势累计位移（vp）
  @Local private lastSwitchTick: number = 0; // 上一次索引切换的时间戳（ms，做去抖）
  // ===== 可调阈值（按需要微调手感）=====
  @Local private panMinDistanceVp: number = 5; // PanGesture 最小触发距离（vp）
  @Local private flickVelocity: number = 1200; // 甩动速度阈值（像素/秒，设备不同可调 800~1600）
  @Local private distanceRatio: number = 0.45; // 位移达到单格宽度的 45% 才换页（可调 0.45~0.6）
  @Local private debounceMs: number = 150; // 连续换页的最小时间间隔，防止“一滑多跳”
  @Local private dragOffsetIndex: number = 0; // 拖拽中的连续偏移（单位：索引，负=左/正=右）

  private isTouched(i: number): boolean {
    // s = 滑块左边界（单位：索引，可能是小数）；滑块区间为 [s, s+1)
    const s = this.OutsideSelectedIndex + this.dragOffsetIndex;
    const tabL = i; // 第 i 个 tab 的区间 [i, i+1)
    const tabR = i + 1;

    // 计算两个区间的重叠长度（单位：索引格宽）
    const overlap = Math.max(0, Math.min(s + 1, tabR) - Math.max(s, tabL)); // 范围 0..1

    // 只有当重叠达到“1/4 宽度”才认为被接触（返回 true）
    return overlap >= 0.25;
  }

  @Builder
  NavigationTabs() {
    Stack() {
      // ==== 胶囊滑块（选中高亮条）====
      Row()
      // 宽度 = 单格百分比
        .width(`${100 / this.tarBarList.length}%`)
        .height('100%')
        .borderRadius('50%')
        // 位置 = 选中索引 × 单格百分比
        // 注：这里采用“离散吸附”方案，不做跟手连续位移；小幅移动不会闪跳
        .position({ x: `${(this.OutsideSelectedIndex + this.dragOffsetIndex) * (100 / this.tarBarList.length)}%` })


        .radialGradient({
          center: ['100%', '0%'],
          radius: '100%',
          repeating: false,
          colors: [['#ffffffff', 0], ['#25ffffff', 0.5]],
        })
        .animation({
          // springMotion 为物理曲线，实际时长由曲线与状态变化决定；duration 在此可忽略
          duration: 300,
          curve: curves.springMotion(0.4, 0.8),
        })

      // ==== Tab 项容器 ====
      Row() {
        ForEach(this.tarBarList, (item: tarBarList, index: number) => {
          Column({ space: 4 }) {
            // 图标
            SymbolGlyph(item.item.icon as Resource)
              .fontSize(23)
              // 注意：fontColor 传 Color/ResourceColor，不要用数组包裹
              .fontColor(this.isTouched(index)
                ? [$r('sys.color.confirm')]
                : [$r('sys.color.font_primary')])

            // 文本
            Text(item.item.text)
              .fontSize(14)
              .fontColor(this.isTouched(index) ? $r('sys.color.confirm') : $r('sys.color.font_primary'))

          }
          .width(`${100 / this.tarBarList.length}%`)
          .justifyContent(FlexAlign.Center)

          // 点击：立即切换到该索引（清理掉本次手势的累计位移）
          .onClick(() => {
            this.dragAccumX = 0;
            this.OutsideSelectedIndex = index;
          })

          // 手势：只认水平，设最小触发距离，避免轻触就抖
          .gesture(
            PanGesture({ direction: PanDirection.Horizontal, distance: this.panMinDistanceVp })

            // 手势开始：记录快照，清零累计
              .onActionStart((e: GestureEvent) => {
                this.dragStartIndex = this.OutsideSelectedIndex;
                this.dragAccumX = 0; // 若你还保留这个变量，可以置 0，但后面不再用它做累计
                this.dragOffsetIndex = 0; // 连续偏移从 0 开始
                this.lastSwitchTick = Date.now();
              })


              .onActionUpdate((e: GestureEvent) => {
                if (this.perTabWidthVp <= 0) {
                  return;
                }

                // 关键：offsetX 是“从手势起点累计的位移”。正=向右，负=向左（官方定义）。
                const raw = e.offsetX / this.perTabWidthVp; // 换算成“索引单位”的连续偏移

                // 边界夹紧：不能拖出 0..(length-1) 的范围
                const min = -this.dragStartIndex;
                const max = (this.tarBarList.length - 1) - this.dragStartIndex;
                this.dragOffsetIndex = Math.min(Math.max(raw, min), max);
              })


              .onActionEnd((e: GestureEvent) => {
                // 连续索引（可能是小数）：起始格 + 拖动偏移
                let s = this.dragStartIndex + this.dragOffsetIndex;

                // 按你配置的阈值构造“取整偏置”，例如 distanceRatio=0.45 => stepBias=0.55
                const stepBias = (1 - this.distanceRatio);

                // 若是甩动，给 s 一个方向性偏置（更容易跨到下一格）
                if (Math.abs(e.velocityX) > this.flickVelocity) {
                  s += (e.velocityX > 0 ? stepBias : -stepBias);
                }

                // 根据方向用带阈值的“偏移取整”，一次可跨多格
                let target: number;
                if (this.dragOffsetIndex >= 0) {
                  // 向右：到达每一格的 1 - distanceRatio 才算过界
                  target = Math.floor(s + stepBias);
                } else {
                  // 向左：离开每一格超过 distanceRatio 才算过界
                  target = Math.ceil(s - stepBias);
                }

                // 边界夹紧
                target = Math.min(Math.max(target, 0), this.tarBarList.length - 1);

                // 落位 & 收尾
                this.OutsideSelectedIndex = target;
                this.dragOffsetIndex = 0; // 松手后吸附到整格
                this.dragAccumX = 0;
              })
          );
        })
      }
      .width('100%')
      .height('100%')
    }
    // 用布局后的实际宽度计算“单个 tab 宽度”，避免自己去算 90% × 屏宽
    .onAreaChange((oldArea: Area, newArea: Area) => {
      const total = this.tarBarList.length || 1;
      this.perTabWidthVp = Number(newArea.width) / total;
    })
    // ==== 外层胶囊容器样式 ====
    .height(56)
    .width('90%')
    .padding(6)
    .borderRadius('50%')
    .radialGradient({
      center: ['100%', '0%'],
      radius: '50%',
      repeating: false,
      colors: [['#ffffffff', 0], ['#25ffffff', 0.5]],
    })
  }

  //以上是透明Tab功能
  @Builder
  CameraBindSheetTitle() {
    Column({ space: 2 }) {
      Text('心锚')
        .fontSize(17)
        .fontColor(Color.Black)
        .fontWeight(FontWeight.Bolder)
        .scale({ x: 1.05, y: 1.05 })
      Text('Panic Button')
        .fontSize(15)
        .scale({ y: 0.92 })
        .fontWeight(FontWeight.Bold)
        .fontColor('#beec3333')

    }.alignItems(HorizontalAlign.Start)
    .padding({ top: 8, left: 7 })

  }

  /**
   * 以下是摄像功能
   */
  @Builder
  CameraBindSheet() {
    Column() {
      // Column({ space: 5 }) {
      //   // Text('心锚')
      //   //   .fontSize($r('app.integer.deal_stride_solution_tab_text'))
      //   //   .fontColor(Color.Black)
      //   //   .textAlign(TextAlign.Center)
      //   //   .fontWeight(FontWeight.Bold)
      //   //   .scale({ x: 1.05, y: 1.2 })
      //   Text('Panic Button')
      //     .fontSize(19)
      //     .scale({ y: 0.92 })
      //     .fontWeight(FontWeight.Bold)
      //
      // }.alignItems(HorizontalAlign.Center)
      // .padding({ bottom: 5 })

      Stack({ alignContent: Alignment.Bottom }) { //alignContent: Alignment.Top要改
        /**
         * 使用createPreviewOutput创建预览输出对象直接输出图像组件
         */
        XComponentView()
        AnimatedTextView().zIndex(1)
      }.margin({ top: 10 })

      Column() {
        List({ scroller: this.scrollerForList, space: 5 }) {

          ForEach(this.tarBarListText, (items: ListText) => {
            ListItem() {
              Row({ space: 15 }) {
                Column() {
                  Image(items.image).size({ width: 20, height: 20 })
                }

                Column({ space: 10 }) {
                  Text(items.title).fontWeight(FontWeight.Bold).fontSize(14)
                  Text(items.content).fontSize(12).fontColor(Color.Gray)
                }.alignItems(HorizontalAlign.Start)
              }.justifyContent(FlexAlign.Start)
              .width('100%')
              .padding({
                left: 20,
                top: 15,
                bottom: 15,
                right: 15
              })
            }.width('100%')
          })

        }
        .height(100)
        .alignListItem(ListItemAlign.Center)
        .width('80%')
        .shadow({ radius: 15, type: ShadowType.COLOR, color: $r('app.color.shadow_background') })
        .borderRadius(33)
      }.width('100%')
      .alignItems(HorizontalAlign.Center)
      .margin({ top: 5 })


      Column({ space: 6 }) {
        Button() {
          Row({ space: 5 }) {
            Image($r('app.media.notgood_gusture'))
              .width(18)
              .height(18)
              .fillColor('#ffa70606')
              .margin({ top: 2 })
            Text('我刚刚犯了错误').fontColor('#ff9b0606').fontSize(15).fontWeight(FontWeight.Bold)
          }.justifyContent(FlexAlign.Center)
          .alignItems(VerticalAlign.Center)
        }.width(320).height(50)
        .backgroundColor('#3cab0303')
        .shadow({ radius: 15, type: ShadowType.COLOR, color: $r('app.color.shadow_background1') })

        Button() {
          Row({ space: 5 }) {
            Image($r('app.media.dangerous'))
              .width(18)
              .height(18)
              .fillColor('#fff8f7f7')
            Text('我感觉我似乎要犯错了').fontColor('#fffdf9f9').fontSize(15).fontWeight(FontWeight.Bold)
          }.justifyContent(FlexAlign.Center)
          .alignItems(VerticalAlign.Center)
        }.width(320).height(50)
        .backgroundColor('#92d90303')
        .shadow({ radius: 15, type: ShadowType.COLOR, color: $r('app.color.shadow_background1') })
      }.width('100%')
      .padding({ top: 8 })
      .justifyContent(FlexAlign.Center)

    }.alignItems(HorizontalAlign.Center)
    .width('100%')
  }

  @Local isShow: boolean = false;

  //以上是摄像功能


  async aboutToAppear(): Promise<void> {
    let result =
      await PermissionUtils.checkPermission(getContext(this) as common.UIAbilityContext, ['ohos.permission.CAMERA'])
    if (result) {
      CameraServiceCrop.initCamera(this.cameraDeviceIndex);
    } else {
      promptAction.showDialog({
        title: $r('app.string.deal_stride_solution_prompt_title'),
        message: $r('app.string.deal_stride_solution_prompt_message')
      })
    }
  }

  build() {
    NavDestination() {
      Tabs({ index: this.OutsideSelectedIndex!! }) {
        TabContent() {
          Column() {
            List({ scroller: this.scrollerOutside }) {
              ListItem() {
                test()
              }.margin({ top: 3 })

              // ListItem() {
              //   StartPageIndex()
              // }

            }.padding({ top: 15 }).height('83%').width('100%')

            Column({ space: 6 }) {
              Button({ type: ButtonType.Normal, stateEffect: true }) {
                Row({ space: 4 }) {
                  SymbolGlyph($r('sys.symbol.person_crop_circle_fill_1')).width(20).height(40).margin({ left: 12 })
                  Text('Panic Button')
                    .fontSize(17)
                    .fontColor(0xffffff)
                    .margin({ left: 5, right: 12 })
                    .fontWeight(FontWeight.Bolder)
                }.alignItems(VerticalAlign.Center)
              }
              .borderRadius(33)
              .backgroundColor(0x317aff)
              .width('85%')
              .height(50)
              .margin({ bottom: 1 })
              .backgroundImage($r('app.media.BackgroundButton'))
              .backgroundImageSize(ImageSize.FILL)
              .onClick(() => {
                this.isShow = true
              })
              .bindSheet($$this.isShow, this.CameraBindSheet, {
                height: '95%',
                maskColor: Color.Black,
                title: this.CameraBindSheetTitle(),
              })
            }.height("15%")

          }
          .width('100%')
          .height("100%")
        }.tabBar("Home")

        TabContent() {
          Column() {
            Text('2')
            Button('首屏加载' + this.option_system.firstStart).onClick(() => {
              this.option_system.firstStart = !this.option_system.firstStart
            })
          }

          // this.NavigationTabs()
        }.tabBar("Analytics")

        TabContent() {
          Column() {
            libraryIndex()
          }.width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Start)

        }.tabBar("library")

        TabContent() {


          Column() {
            Login()


          }.width('100%')

        }.tabBar("profile")
      }.barHeight(0)
      .height('100%')

      Column() {
        this.NavigationTabs()
      }
      .position(1 == 1 ? {
        bottom: 0
      } : undefined)
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .padding({ bottom: 8 })
    }

    .backgroundColor('#ffffcde2')
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}


