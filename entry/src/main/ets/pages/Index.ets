import { BusinessError } from '@kit.BasicServicesKit';
import { XComponentView } from '../components/XComponentView';
//import { PublishView, XComponentView } from '../components/XComponentView';
import CameraService from '../model/CameraService';
import { AnimatedTextView } from '../components/AnimatedTextView';
import { curves } from '@kit.ArkUI';
import { authentication, loginComponentManager } from '@kit.AccountKit';
import { common } from '@kit.AbilityKit';
import { testBuilder } from './test';
import { EditNotesBuilder } from './EditNotes';
import { HomePage } from './HomePage';

interface tarBarList {
  index: number,
  item: TabBarOptions, // 你原来使用的类型，保持不变
}


@ComponentV2
export struct Index {
  @Local cameraDeviceIndex: number = 0; // 相机设备索引

  aboutToDisappear(): void {
    CameraService.releaseCamera();
  }

  async aboutToAppear(): Promise<void> {
    // this.appPathStack.pushPath({name:'huanying'},false)

    this.appPathStack.pushPath({ name: 'HomePage' }, false)
  }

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
    // ==== 外层胶囊容器样式（你的原样式保持）====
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


  loginController: loginComponentManager.LoginWithHuaweiIDButtonController =
    new loginComponentManager.LoginWithHuaweiIDButtonController()
      .onClickLoginWithHuaweiIDButton((error: BusinessError, response: loginComponentManager.HuaweiIDCredential) => {
        if (error) {
          return;
        }

        if (response) {

          // 开发者处理authCode、openID、unionID、idToken

          // 创建授权请求，并设置参数
          const authRequest = new authentication.HuaweiIDProvider().createAuthorizationWithHuaweiIDRequest();
          // 获取头像昵称需要传如下scope
          authRequest.scopes = ['profile'];
          // 若开发者需要进行服务端开发，则需传如下permission获取authorizationCode
          authRequest.permissions = ['serviceauthcode'];
          // 用户是否需要登录授权，该值为true且用户未登录或未授权时，会拉起用户登录或授权页面
          authRequest.forceAuthorization = true;


          try {
            const controller = new authentication.AuthenticationController(this.getUIContext()
              .getHostContext() as common.UIAbilityContext);
            controller.executeRequest(authRequest).then((data) => {
              const authorizationWithHuaweiIDResponse = data as authentication.AuthorizationWithHuaweiIDResponse;
              const state = authorizationWithHuaweiIDResponse.state;
              if (state && authRequest.state !== state) {

                return;
              }

              const authorizationWithHuaweiIDCredential = authorizationWithHuaweiIDResponse.data!;
              const avatarUri = authorizationWithHuaweiIDCredential.avatarUri;
              const nickName = authorizationWithHuaweiIDCredential.nickName;
              const unionID = authorizationWithHuaweiIDCredential.unionID;
              const openID = authorizationWithHuaweiIDCredential.openID;
              const authorizationCode = authorizationWithHuaweiIDCredential.authorizationCode;

              console.log(unionID);
              console.log(nickName);
              console.log(openID);
              console.log(avatarUri);


            }).catch((err: BusinessError) => {
              // this.dealAllError(err);
            });
          } catch (error) {
            // this.dealAllError(error);
          }
        }
      });

  /**
   * 以下是摄像功能
   */
  @Builder
  CameraBindSheet() {
    Column() {
      Column({ space: 5 }) {
        Text('心锚')
          .fontSize($r('app.integer.deal_stride_solution_tab_text'))
          .fontColor(Color.Black)
          .textAlign(TextAlign.Center)
          .fontWeight(FontWeight.Bold)
          .scale({ x: 1.05, y: 1.2 })
        Text('Panic Button')
          .fontSize(19)
          .scale({ y: 0.92 })
          .fontWeight(FontWeight.Bold)

      }.alignItems(HorizontalAlign.Center)
      .padding({ bottom: 4 })

      Stack({ alignContent: Alignment.Bottom }) { //alignContent: Alignment.Top要改
        /**
         * 使用createPreviewOutput创建预览输出对象直接输出图像组件
         */
        XComponentView()
        AnimatedTextView().zIndex(1)
      }
    }.alignItems(HorizontalAlign.Center)
    .width('100%')
  }

  @Local isShow: boolean = false;
  //以上是摄像功能

  @Provider('appPathStack') appPathStack: NavPathStack = new NavPathStack();

  @Builder
  pageMap(name: string) {
    if (name === 'test') {
      testBuilder()
    }
    if (name === 'HomePage') {
      HomePage()
    }
    if (name === 'EditNotes') {
      EditNotesBuilder()
    }

  }

  build() {
    NavDestination() {
      Navigation(this.appPathStack) {

      }
      .backgroundColor('#ffd4bfbf')
      .width('100%')
      .height("100%")
      .toolbarConfiguration(this.NavigationTabs())
      .hideToolBar(true)
      .navDestination(this.pageMap)
    }.hideTitleBar(true)
    .hideBackButton(true)
    .width('100%')
    .height("100%")

  }
}
