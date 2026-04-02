import { NavigationConstants, NavigationManager, Theme } from 'core';
import { games } from '../../common/Common';
import { GameModel } from '../../models/GameModel';
import { ArcList, ArcListItem, ArcListAttribute, ArcListItemAttribute, ComponentContent, LengthMetrics, promptAction, UIContext } from '@kit.ArkUI';
import { deviceSize } from '../../common/Common';
import { GamesViewModel } from './GamesViewModel';

@Builder
export function GamesViewBuilder() {
  GamesView();
}

@Entry
@Component
export struct GamesView {
  @State viewModel: GamesViewModel = new GamesViewModel();

  async aboutToAppear(): Promise<void> {
    await this.viewModel.loadUser();
  }

  build() {
    NavDestination() {
      Column() {
        Stack() {
          ArcList({ initialIndex: 0 }) {
            ForEach(games, (item: GameModel) => {
              ArcListItem() {
                Button({ type: ButtonType.Capsule }) {
                  Row() {
                    SymbolGlyph(item.icon).fontSize(42);
                    Text(`${item.description}`)
                      .fontSize('32px')
                      .fontColor(Color.Black)
                      .fontWeight(FontWeight.Bold);
                  }
                  .justifyContent(FlexAlign.Center)
                  .width('100%');
                }
                .width('410px')
                .height('100px')
                .fontSize('24px')
                .fontColor(Color.Black)
                .fontWeight(FontWeight.Bold)
                .focusable(true)
                .opacity(0.9)
                .focusOnTouch(true)
                .backgroundColor('#f0f8ff');
              }
              .align(Alignment.Center)
              .onClick(async () => {
                if(this.viewModel.user!.coinCount <= 0) {
                  promptAction.openToast({ message: 'You have no coin!', duration: 2000 });
                } else {
                  await this.viewModel.decreaseUserCoin();
                  this.viewModel.navigateToGame(item);
                }

              });
            }, (item: string, index: number) => item);
          }
          .space(LengthMetrics.px(10))
          .borderRadius(`${deviceSize}px`)
          .focusable(true)
          .focusOnTouch(true)
          .defaultFocus(true);
        }
        .align(Alignment.Center)
        .width(`${deviceSize}px`)
        .height(`${deviceSize}px`)
        .borderRadius(`${deviceSize}px`);
      }
      .backgroundColor(Theme.Colors.globalBackground())
      .height('100%')
      .width('100%');
    }
    .hideTitleBar(true);
  }
}