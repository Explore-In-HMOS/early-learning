import { Theme } from 'core';
import { deviceSize } from '../../common/Common';
import { LevelViewModel } from './LevelViewModel';

@Builder
export function LevelViewBuilder() {
  LevelView();
}

@Entry
@Component
export struct LevelView {
  @State viewModel: LevelViewModel = new LevelViewModel();

  build() {
    NavDestination() {
      Column() {
        Button('Easy')
          .width(deviceSize * 0.3)
          .height(deviceSize * 0.1)
          .backgroundColor('#4CAF50')
          .fontSize(deviceSize * 0.05)
          .fontColor(Color.White)
          .borderRadius(deviceSize * 0.06)
          .margin({ bottom: deviceSize * 0.02 })
          .onClick(() => {
            this.viewModel.navigateToEasy();
          });

        Button('Medium')
          .width(deviceSize * 0.3)
          .height(deviceSize * 0.1)
          .backgroundColor('#FF9800')
          .fontSize(deviceSize * 0.05)
          .fontColor(Color.White)
          .borderRadius(deviceSize * 0.06)
          .margin({ bottom: deviceSize * 0.02 })
          .onClick(() => {
            this.viewModel.navigateToMedium();
          });

        Button('Hard')
          .width(deviceSize * 0.3)
          .height(deviceSize * 0.1)
          .backgroundColor('#F44336')
          .fontSize(deviceSize * 0.04)
          .fontColor(Color.White)
          .borderRadius(deviceSize * 0.06)
          .onClick(() => {
            this.viewModel.navigateToHard();
          });
      }
      .backgroundColor(Theme.Colors.globalBackground())
      .width('100%')
      .height('100%')
      .padding({
        left: deviceSize * 0.08,
        right: deviceSize * 0.08,
        top: deviceSize * 0.04,
        bottom: deviceSize * 0.04
      })
      .justifyContent(FlexAlign.Center);
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.viewModel.onPageReady(context);
    });
  }
}