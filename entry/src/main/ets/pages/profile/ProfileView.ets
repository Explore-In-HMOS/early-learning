import { QuizModel } from '../../models/QuizModel';
import { deviceSize } from '../../common/Common';
import { ProfileViewModel } from './ProfileViewModel';
import { Theme } from 'core';

@Builder
export function ProfileViewBuilder() {
  ProfileView();
}

@Entry
@Component
export struct ProfileView {
  @State viewModel: ProfileViewModel = new ProfileViewModel();

  async aboutToAppear(): Promise<void> {
    await this.viewModel.loadUser();
  }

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
        Scroll() {
          Column() {
            Row() {
              Text((this.viewModel.user?.totalScore ?? 0).toString())
                .fontSize(deviceSize * 0.045)
                .fontWeight(FontWeight.Bold)
                .fontColor(Theme.Colors.buttonBackgroundBlue())
                .width(deviceSize * 0.15)
                .textAlign(TextAlign.Center);

              Image(this.viewModel.avatars[this.viewModel.currentAvatarIndex])
                .width(deviceSize * 0.12)
                .height(deviceSize * 0.12)
                .borderRadius(deviceSize * 0.06)
                .margin({ left: deviceSize * 0.01, right: deviceSize * 0.01 });

              Text((this.viewModel.user?.coinCount ?? 0).toString())
                .fontSize(deviceSize * 0.045)
                .fontWeight(FontWeight.Bold)
                .fontColor(Theme.Colors.cardTextDark())
                .width(deviceSize * 0.15)
                .textAlign(TextAlign.Center);
            }
            .width(deviceSize)
            .justifyContent(FlexAlign.Center)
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
              .fontColor(Color.White)
              .fontSize(deviceSize * 0.025)
              .margin({ bottom: deviceSize * 0.02 });

            Button($r('app.string.saveChanges'))
              .onClick(() => {
                this.viewModel.saveProfile();
              })
              .width(deviceSize * 0.4)
              .height(deviceSize * 0.05)
              .backgroundColor(Theme.Colors.successAccentGreen())
              .fontColor(Color.White)
              .fontSize(deviceSize * 0.03)
              .margin({ bottom: deviceSize * 0.03 });

            if (this.viewModel.user && this.viewModel.user.completedQuizzes.length > 0) {
              Text($r('app.string.quizHistory'))
                .fontSize(deviceSize * 0.04)
                .fontWeight(FontWeight.Bold)
                .margin({ top: deviceSize * 0.02, bottom: deviceSize * 0.02 })
                .width('100%')
                .textAlign(TextAlign.Start);

              Column() {
                ForEach(this.viewModel.user.completedQuizzes.slice()
                  .reverse(), (quiz: QuizModel) => {
                  Row() {
                    Column() {
                      Text(`${quiz.subtopic}`)
                        .fontSize(deviceSize * 0.025)
                        .fontWeight(FontWeight.Medium)
                        .textAlign(TextAlign.Start);
                      Text(`${quiz.level.charAt(0).toUpperCase() + quiz.level.slice(1)} Level`)
                        .fontSize(deviceSize * 0.019)
                        .fontWeight(FontWeight.Medium)
                        .textAlign(TextAlign.Start)
                        .fontColor(Color.Orange);
                      Text(`Score: ${quiz.answeredQuestions *
                        10} | ✅ ${quiz.correctAnswers.length} | ❌ ${quiz.incorrectAnswers.length}`)
                        .fontSize(deviceSize * 0.019)
                        .fontColor('#999')
                        .textAlign(TextAlign.Start);
                    }
                    .layoutWeight(1)
                    .alignItems(HorizontalAlign.Start);

                    Text(new Date(quiz.createdAt!).toLocaleDateString())
                      .fontSize(deviceSize * 0.019)
                      .fontColor('#999')
                      .textAlign(TextAlign.End);
                  }
                  .width('90%')
                  .padding(deviceSize * 0.02)
                  .border({ width: 1, color: '#333', radius: deviceSize * 0.02 })
                  .margin({ bottom: deviceSize * 0.02 })
                  .backgroundColor('rgba(255,255,255,0.05)');
                }, (quiz: QuizModel) => quiz.createdAt!.toString());
              }
              .width('120%');
            } else {
              Text($r('app.string.noQuizzes'))
                .fontSize(deviceSize * 0.03)
                .fontColor('#999')
                .margin({ top: deviceSize * 0.03 });
            }
          }
          .backgroundColor(Theme.Colors.globalBackground())
          .width('100%')
          .padding({
            left: deviceSize * 0.08,
            right: deviceSize * 0.08,
            top: deviceSize * 0.02,
            bottom: deviceSize * 0.04
          })
          .justifyContent(FlexAlign.Start);
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off);
      }
    }
    .hideTitleBar(true);
  }
}