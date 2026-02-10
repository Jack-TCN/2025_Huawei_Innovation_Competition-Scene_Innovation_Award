import { authentication, loginComponentManager, LoginWithHuaweiIDButton } from '@kit.AccountKit';
import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { curves } from '@kit.ArkUI';

@ObservedV2
class HuaweiButtonEnable {
  @Trace ButtonEnable: boolean = true
}

@ComponentV2
export struct Login {
  authorizationCode: string | undefined;
  @Local openID: string | undefined = ''
  @Local unionID: string | undefined = ''
  @Local nickName: string | undefined = ''
  @Local avatarUri: string | undefined | Resource = ''
  @Local isShowSheet: boolean = false
  @Local photo: Resource | string = $r('app.media.Oldboy')
  @Local controller: HuaweiButtonEnable = new HuaweiButtonEnable()

  @Monitor("controller.ButtonEnable")
  // 直接监听自身属性
  onStateChanged(monitor: IMonitor) {
    console.log(`状态从 ${monitor.value()?.before} 变为 ${monitor.value()?.now}`);
    // 可在此处添加业务逻辑

  }

  @Builder
  sheetBuilder() {
    if ((!this.controller.ButtonEnable!!)) {
      Column({ space: 30 }) {
        Image(this.avatarUri).width(55).height(55).borderRadius(20)
        Text(this.nickName).fontWeight(FontWeight.Bold)
        Button('退出登录')
          .width('80%')
          .backgroundColor('#f03146c8')
          .transition(TransitionEffect.move(TransitionEdge.BOTTOM).animation({ curve: curves.springMotion() }))
          .onClick(() => {
            this.openID = ''
            this.unionID = ''
            this.nickName = ''
            this.avatarUri = ''
            this.controller.ButtonEnable = !this.controller.ButtonEnable
            this.loginController.setEnabled(this.controller.ButtonEnable!!); //华为按钮无法点击
            this.photo = $r('app.media.Oldboy')
          })
      }.width('100%')
      .padding({ top: 25 })
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

    } else {
      Column({ space: 30 }) {
        Image(this.photo)
          .width(55)
          .height(55)
          .transition(TransitionEffect.move(TransitionEdge.BOTTOM).animation({ curve: curves.springMotion() }))
        Text('请通过您的华为账号登录').fontWeight(FontWeight.Bold)

        LoginWithHuaweiIDButton({
          params: {
            // LoginWithHuaweiIDButton支持的样式
            style: loginComponentManager.Style.BUTTON_RED,
            // 账号登录按钮在登录过程中展示加载态
            extraStyle: {
              buttonStyle: new loginComponentManager.ButtonStyle().loadingStyle({
                show: true
              })
            },
            // LoginWithHuaweiIDButton支持的登录类型
            loginType: loginComponentManager.LoginType.ID,
            textAndIconStyle: true,
            // LoginWithHuaweiIDButton支持按钮的样式跟随系统深浅色模式切换
            supportDarkMode: true,
            // verifyPhoneNumber：如果华为账号用户在过去90天内未进行短信验证，是否拉起Account Kit提供的短信验证码页面
            verifyPhoneNumber: true,
          },
          controller: this.loginController
        })
          .height(40)
          .margin({
            top: 15,
            bottom: 20,
            left: 20,
            right: 20
          })
          .width("80%")
      }.width('100%')
      .padding({ top: 25 })
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

    }

  }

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
              this.avatarUri = authorizationWithHuaweiIDCredential.avatarUri;
              this.nickName = authorizationWithHuaweiIDCredential.nickName;
              this.unionID = authorizationWithHuaweiIDCredential.unionID;
              this.openID = authorizationWithHuaweiIDCredential.openID;
              this.authorizationCode = authorizationWithHuaweiIDCredential.authorizationCode;

              console.log(this.unionID);
              console.log(this.nickName);
              console.log(this.openID);
              console.log(this.avatarUri);


            }).catch((err: BusinessError) => {
              // this.dealAllError(err);
            });
          } catch (error) {
            // this.dealAllError(error);
          }
        }

      })
      .onClickEvent(() => {
        // this.isShowSheet = false;
        this.controller.ButtonEnable = !this.controller.ButtonEnable;
        this.loginController.setEnabled(this.controller.ButtonEnable!!); //华为按钮无法点击
        this.photo = this.avatarUri as string
      });

  build() {
    Column() {
      Column() {
        Row({ space: 8 }) {
          if (this.avatarUri) {
            Image(this.avatarUri).width(40).height(40).borderRadius(22)

          } else {
            Image($r('app.media.Oldboy')).width(30).height(30).borderRadius(22)
          }

          if (this.nickName) {
            Column() {
              Text(this.nickName).fontWeight(FontWeight.Bold).fontSize(17)
              Text('账号管理').fontColor(Color.Gray).fontSize(14)
            }
          } else {
            Text('登录账号开启云同步')
              .bindSheet($$this.isShowSheet, this.sheetBuilder, {
                height: 380,
                title: { title: "我的账号" },

              })
              .fontSize(19)
              .fontWeight(FontWeight.Bold)
              .onClick(() => {
                this.isShowSheet = !this.isShowSheet
              })
          }
        }.justifyContent(FlexAlign.Center)
        .alignItems(VerticalAlign.Center)
      }
      .width('100%')
      .height(70)
      .backgroundColor('#f3ec9696')
      .borderRadius(22)
      .padding(10)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .padding(20)

  }
}