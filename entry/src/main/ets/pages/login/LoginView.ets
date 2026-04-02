import { Theme } from 'core';
import { deviceSize } from '../../common/Common';
import { LoginViewModel } from './LoginViewModel';

@Builder
export function LoginViewBuilder() {
  LoginView();
}

@Entry
@Component
export struct LoginView {
  @State viewModel: LoginViewModel = new LoginViewModel();

  build() {
    NavDestination() {
      if (this.viewModel.isLoading) {
        Column() {
          LoadingProgress()
            .width(deviceSize * 0.1)
            .height(deviceSize * 0.1)
            .color(Color.Blue);
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center);
      } else {
        Column() {
          if (this.viewModel.user) {
            Image(this.viewModel.user.userProfileAvatar)
              .width(deviceSize * 0.15)
              .height(deviceSize * 0.15)
              .borderRadius(deviceSize * 0.1)
              .margin({
                top: deviceSize * 0.02,
                bottom: deviceSize * 0.02
              });

            Text(this.viewModel.user.userName)
              .fontSize(deviceSize * 0.045)
              .fontColor(Color.Black)
              .fontWeight(FontWeight.Bold)
              .margin({ bottom: deviceSize * 0.015 });

            Flex({
              direction: FlexDirection.Row,
              justifyContent: FlexAlign.Center,
              alignItems: ItemAlign.Center
            }) {
              Button($r('app.string.continue'))
                .width(deviceSize * 0.2)
                .height(deviceSize * 0.05)
                .fontColor(Color.White)
                .fontSize(deviceSize * 0.03)
                .borderRadius(deviceSize * 0.04)
                .onClick(() => {
                  this.viewModel.onContinueClick();
                })

              Button('New')
                .width(deviceSize * 0.2)
                .height(deviceSize * 0.05)
                .backgroundColor(Color.Transparent)
                .fontColor('#4a90e2')
                .fontSize(deviceSize * 0.03)
                .border({
                  width: 1,
                  color: '#4a90e2',
                  radius: deviceSize * 0.04
                })
                .margin({ left: deviceSize * 0.01 })
                .onClick(() => {
                  this.viewModel.onNewUserClick();
                });
            }
            .width('100%')
            .margin({ top: deviceSize * 0.015 });

          } else {
            Text($r('app.string.noUserData'))
              .fontSize(deviceSize * 0.035)
              .fontColor('#999')
              .onAppear(() => {
                this.viewModel.onNoUserAppear();
              });
          }
        }
        .backgroundColor(Theme.Colors.globalBackground())
        .width('100%')
        .height('100%')
        .padding({
          left: deviceSize * 0.08,
          right: deviceSize * 0.08,
          top: deviceSize * 0.02,
          bottom: deviceSize * 0.04
        })
        .justifyContent(FlexAlign.Center);
      }
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.viewModel.onPageReady(context);
    });
  }
}