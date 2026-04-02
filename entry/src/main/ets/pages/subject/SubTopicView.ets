import { NavigationConstants, NavigationManager, Theme } from 'core';
import { SubjectModel } from '../../models/SubjectModel';
import {
  ArcList,
  ArcListItem,
  ArcListAttribute,
  ArcListItemAttribute,
  ComponentContent,
  LengthMetrics,
  promptAction,
  UIContext
} from '@kit.ArkUI';
import { deviceSize } from '../../common/Common';
import { SubTopicViewModel } from './SubTopicViewModel';

@Builder
export function SubTopicViewBuilder() {
  SubTopicView();
}

@Builder
function buildText() {
  Text('Topics')
    .fontSize('42px')
    .fontWeight(FontWeight.Bold)
    .fontColor(Color.Black)
}

@Entry
@Component
export struct SubTopicView {
  context: UIContext = this.getUIContext()
  @State viewModel: SubTopicViewModel = new SubTopicViewModel();
  tabBar1: ComponentContent<Object> = new ComponentContent(this.context, wrapBuilder(buildText));

  build() {
    NavDestination() {
      Column() {
        Stack() {
          ArcList({ initialIndex: 0, header: this.tabBar1 }) {
            ForEach(this.viewModel.subTopic, (item: SubjectModel) => {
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
                this.viewModel.navigateToLevel(item);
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
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.viewModel.onPageReady(context);
    });
  }
}