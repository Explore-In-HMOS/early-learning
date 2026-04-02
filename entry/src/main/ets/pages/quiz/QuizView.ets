import { Theme } from 'core';
import { deviceSize } from '../../common/Common';
import { QuizViewModel } from './QuizViewModel';

@Builder
export function QuizViewBuilder() {
  QuizView();
}

@Entry
@Component
export struct QuizView {
  @State viewModel: QuizViewModel = new QuizViewModel();
  @State inputText: string = '';

  aboutToAppear() {
    this.viewModel.aboutToAppear();
  }

  build() {
    NavDestination() {
      Column() {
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
        } else if (this.viewModel.questionsList.length > 0) {
          Scroll() {
            Column() {

              Text(this.viewModel.questionsList[this.viewModel.currentIndex].description)
                .fontSize(deviceSize * 0.045)
                .fontWeight(FontWeight.Medium)
                .margin({ top: deviceSize * 0.02, bottom: deviceSize * 0.03 })
                .padding({ left: deviceSize * 0.02, right: deviceSize * 0.02 })
                .textAlign(TextAlign.Center)
                .width('100%');

              if (this.viewModel.questionsList[this.viewModel.currentIndex].type === 1) {
                Column() {
                  TextInput({ placeholder: 'Your Answer...', text: this.inputText })
                    .width('80%')
                    .height(deviceSize * 0.08)
                    .fontSize(deviceSize * 0.035)
                    .fontColor(Color.Black)
                    .backgroundColor(Color.White)
                    .borderRadius(deviceSize * 0.04)
                    .padding({ left: deviceSize * 0.03, right: deviceSize * 0.03 })
                    .margin({ bottom: deviceSize * 0.02 })
                    .enabled(!this.viewModel.isAnswered)
                    .onChange((value: string) => {
                      this.inputText = value;
                    });

                  Button('Check')
                    .width(deviceSize * 0.3)
                    .height(deviceSize * 0.08)
                    .fontSize(deviceSize * 0.035)
                    .fontColor(Color.White)
                    .backgroundColor(Theme.Colors.buttonBackgroundBlue())
                    .borderRadius(deviceSize * 0.04)
                    .enabled(!this.viewModel.isAnswered && this.inputText.trim().length > 0)
                    .onClick(() => {
                      this.viewModel.onAnswerFilled(this.inputText);
                    });
                }
                .width('100%')
                .justifyContent(FlexAlign.Center);
              } else {
                Column() {
                  ForEach(this.viewModel.questionsList[this.viewModel.currentIndex].answers,
                    (answer: string, idx: number) => {
                      Button(answer)
                        .width(deviceSize * 0.4)
                        .height(deviceSize * 0.1)
                        .fontSize(deviceSize * 0.035)
                        .fontColor(Color.White)
                        .backgroundColor(this.viewModel.getButtonColor(idx))
                        .border({
                          width: 1,
                          color: Color.White,
                          style: BorderStyle.Solid,
                          radius: deviceSize * 0.05
                        })
                        .margin({ bottom: deviceSize * 0.02 })
                        .enabled(!this.viewModel.isAnswered)
                        .onClick(() => this.viewModel.onAnswerSelected(idx));
                    }, (answer: string, _idx: number) => answer);
                }
                .width('100%')
                .justifyContent(FlexAlign.Center);
              }
            }
            .width('100%')
            .padding({
              left: deviceSize * 0.08,
              right: deviceSize * 0.08,
              top: deviceSize * 0.02,
              bottom: deviceSize * 0.04
            });
          }
          .width('100%')
          .layoutWeight(1)
          .scrollable(ScrollDirection.Vertical)
          .scrollBar(BarState.Off);
        } else {
          Column() {
            Text('No questions')
              .fontSize(deviceSize * 0.04)
              .fontColor('#999');
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center);
        }
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Theme.Colors.globalBackground())
      .padding(deviceSize * 0.02);
    }
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      const param = context.pathInfo.param as string;
      if (param) {
        this.viewModel.loadQuestions(param, this.getUIContext().getHostContext()!.resourceManager);
      }
    });
  }
}