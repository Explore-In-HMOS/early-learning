import { NavigationConstants, NavigationManager, StorageManager, Theme } from 'core';
import { User, UserJson } from '../../models/UserModel';
import { mainMenuItems, deviceSize } from '../../common/Common';
import { MainMenuItemModel } from '../../models/MainMenuItemModel';
import { promptAction, ArcList, ArcListItem, ArcListItemAttribute, ArcListAttribute, LengthMetrics,
  ComponentContent } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { HomeViewModel } from './HomeViewModel';

@Builder
export function HomeViewBuilder() {
  HomeView();
}

@Builder
function buildText() {
  Text('Early Learning')
    .fontSize('36px')
    .fontWeight(FontWeight.Bold)
    .fontColor(Color.Black)
}

@Entry
@Component
export struct HomeView {
  context: UIContext = this.getUIContext();
  @State viewModel: HomeViewModel = new HomeViewModel();
  tabBar1: ComponentContent<Object> = new ComponentContent(this.context, wrapBuilder(buildText));

  build() {
    NavDestination() {
      Column() {
        Stack() {
          ArcList({ initialIndex: 0, header: this.tabBar1 }) {
            ForEach(mainMenuItems, (item: MainMenuItemModel) => {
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
              .onClick(() => {
                this.viewModel.navigateTo(item);
              });

            }, (item: string, index: number) => item);
          }
          .space(LengthMetrics.px(10))
          .borderRadius(`${deviceSize * 0.5}px`)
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
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.viewModel.onPageReady(context);
    });
  }
}