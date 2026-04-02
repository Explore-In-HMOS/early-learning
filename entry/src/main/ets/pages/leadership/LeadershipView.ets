import { deviceSize } from '../../common/Common';
import { User } from '../../models/UserModel';
import { LeadershipViewModel } from './LeadershipViewModel';
import { Theme } from 'core';

@Builder
export function LeadershipViewBuilder() {
  LeadershipView();
}

@Entry
@Component
export struct LeadershipView {
  @State viewModel: LeadershipViewModel = new LeadershipViewModel();

  async aboutToAppear(): Promise<void> {
    await this.viewModel.loadLeaderboard();
  }

  @Builder
  CentralSuccessCard() {
    Column() {

      Row() {
        SymbolGlyph($r('sys.symbol.person_fill'))
          .fontSize(Theme.FontSize.fontSizeLarge)
          .fontColor([Theme.Colors.cardTextDark()])
          .renderingStrategy(SymbolRenderingStrategy.SINGLE);

        Text(`${this.viewModel.users[0].userName}`)
          .fontSize(Theme.FontSize.fontSizeXS)
          .fontWeight(Theme.Weight.fontWeightMedium)
          .fontColor(Theme.Colors.cardTextDark());
      }
      .width('80%')
      .justifyContent(FlexAlign.Center)
      .margin({ top: Theme.Spacing.spacingSmall });

      Column() {
        SymbolGlyph($r('sys.symbol.star_trophy'))
          .fontSize(Theme.FontSize.fontSizeLarge)
          .fontColor([Theme.Colors.accentYellow()])
          .renderingStrategy(SymbolRenderingStrategy.SINGLE)
          .effectStrategy(SymbolEffectStrategy.NONE)
          .margin({ top: Theme.Margin.small });

        Text('1st Place')
          .fontSize(34)
          .fontWeight(Theme.Weight.fontWeightHeader)
          .fontColor(Theme.Colors.cardTextDark())
          .margin({ bottom: Theme.Margin.small, top: Theme.Margin.small });
      }
      .width('100%')
      .alignItems(HorizontalAlign.Center);

      Row({ space: Theme.Spacing.gutterElement }) {

        this.RewardBadge('medal', `${this.viewModel.users[0].rank}`);

        this.RewardBadge('star', `${this.viewModel.users[0].coinCount}`);
      }
      .width('80%')
      .justifyContent(FlexAlign.Center)
      .margin({ bottom: Theme.Spacing.gutterElement });

    }
    .width('100%')
    .height('100%')
    .backgroundColor(Theme.Colors.cardBackgroundWhite())
    .borderRadius(Theme.Radius.large)
    .padding(Theme.Spacing.gutterElement)
    .margin({bottom: Theme.Margin.small})
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  RankingListSection() {
    Column({ space: Theme.Spacing.gutterElement }) {
      ForEach(this.viewModel.users, (player: User) => {
        this.RankRow(player);
      }, (player: User) => player.userName);
    }
    .width('90%')
    .margin({ bottom: Theme.Margin.large });
  }

  @Builder
  RewardBadge(symbolName: string, label: string) {
    Row() {
      SymbolGlyph($r(`sys.symbol.medal`))
        .fontSize(16)
        .fontColor([Theme.Colors.accentYellow()])
        .margin({ right: 4 });
      Text(label)
        .fontSize(13)
        .fontWeight(Theme.Weight.fontWeightHeader)
        .fontColor(Theme.Colors.cardTextDark());
    }
    .margin({ right: Theme.Spacing.marginPage });
  }

  @Builder
  RankRow(player: User) {
    Row() {
      Row() {
        Text(player.rank.toString())
          .fontSize(14)
          .fontWeight(player.rank === 1 ? Theme.Weight.fontWeightHeader : Theme.Weight.fontWeightRegular)
          .fontColor(player.rank === 1 ? Theme.Colors.cardTextDark() : Theme.Colors.textPrimaryWhite())
          .width(25);
        Text(player.userName)
          .fontSize(14)
          .fontColor(player.rank === 1 ? Theme.Colors.cardTextDark() : Theme.Colors.textOpacityWhite())
          .fontWeight(player.rank === 1 ? Theme.Weight.fontWeightHeader : Theme.Weight.fontWeightRegular);
      }
      .width('60%');

      Text(`${player.totalScore}`)
        .fontSize(12)
        .fontWeight(player.rank === 1 ? Theme.Weight.fontWeightHeader : Theme.Weight.fontWeightRegular)
        .fontColor(player.rank === 1 ? Theme.Colors.cardTextDark() : Theme.Colors.textOpacityWhite())
        .width('40%')
        .textAlign(TextAlign.End);
    }
    .width('100%')
    .padding(Theme.Spacing.spacingSmall)
    .backgroundColor(player.rank === 1 ? '#FFFFFF22' : 'transparent')
    .border({
      width: { top: 1, bottom: 1, left: 1, right: 1 },
      color: Color.Black,
      style: BorderStyle.Solid
    })
    .borderRadius(Theme.Radius.large / 2);
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {

        Scroll() {
          Column() {
            this.CentralSuccessCard();
            this.RankingListSection();
          }.backgroundColor(Theme.Colors.globalBackground())
          .width('100%')
          .alignItems(HorizontalAlign.Center);
        }
        .scrollBar(BarState.Off)
        .edgeEffect(EdgeEffect.Spring);
      };
    }
    .hideTitleBar(true);
  }
}