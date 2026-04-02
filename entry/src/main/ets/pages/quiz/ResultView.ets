import { Theme } from 'core';
import { deviceSize } from '../../common/Common';
import { ResultViewModel } from './ResultViewModel';

@Builder
export function ResultViewBuilder() {
  ResultView();
}

@Entry
@Component
export struct ResultView {
  @State viewModel: ResultViewModel = new ResultViewModel();

  build() {
    NavDestination() {
      Column() {
        Text('Your Score')
          .fontSize(deviceSize * 0.05)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: deviceSize * 0.02 });

        Text(`${this.viewModel.score}/100`)
          .fontSize(deviceSize * 0.08)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.Black)
          .margin({ bottom: deviceSize * 0.05 });

        Button('Home')
          .width(deviceSize * 0.4)
          .height(deviceSize * 0.08)
          .fontSize(deviceSize * 0.04)
          .backgroundColor('#4CAF50')
          .fontColor(Color.White)
          .borderRadius(deviceSize * 0.04)
          .onClick(() => {
            this.viewModel.navigateToHome();
          });
      }
      .backgroundColor(Theme.Colors.globalBackground())
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .padding({
        left: deviceSize * 0.08,
        right: deviceSize * 0.08
      });
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.viewModel.onPageReady(context);
    });
  }
}