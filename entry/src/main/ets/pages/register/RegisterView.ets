import { Theme } from 'core';
import { deviceSize } from '../../common/Common';
import { RegisterViewModel } from './RegisterViewModel';

@Builder
export function RegisterViewBuilder() {
  RegisterView();
}

@Entry
@Component
export struct RegisterView {
  @State viewModel: RegisterViewModel = new RegisterViewModel();

  build() {
    NavDestination() {
      Column() {
        Image(this.viewModel.avatars[this.viewModel.currentAvatarIndex])
          .width(deviceSize * 0.1)
          .height(deviceSize * 0.1)
          .borderRadius(deviceSize * 0.1)
          .margin({ top: deviceSize * 0.02, bottom: deviceSize * 0.02 });

        Button($r('app.string.change'))
          .onClick(() => this.viewModel.changeAvatar())
          .fontSize(deviceSize * 0.03)
          .height(deviceSize * 0.05)
          .width(deviceSize * 0.2)
          .margin({ bottom: deviceSize * 0.02 });

        TextInput({ placeholder: 'Your User Name is...', text: this.viewModel.userName })
          .placeholderFont({ size: deviceSize * 0.025 })
          .onChange((value: string) => {
            this.viewModel.updateUserName(value);
          })
          .maxLength(20)
          .height(deviceSize * 0.06)
          .width(deviceSize * 0.4)
          .backgroundColor(Color.Black)
          .fontSize(deviceSize * 0.025)
          .margin({ bottom: deviceSize * 0.02 });

        Button($r('app.string.register'))
          .onClick(() => {
            this.viewModel.saveUser();
          })
          .width(deviceSize * 0.4)
          .height(deviceSize * 0.05)
          .backgroundColor(Theme.Colors.successAccentGreen())
          .fontColor(Color.White)
          .fontSize(deviceSize * 0.03);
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
      .justifyContent(FlexAlign.Start);
    }
    .hideTitleBar(true);
  }
}