import { NavigationConstants, NavigationManager } from 'core';

@Observed
export class LevelViewModel {
  subTopicParam: string = '';

  onPageReady(context: NavDestinationContext) {
    const param = context.pathInfo.param as string;
    this.subTopicParam = param || 'unknown';
  }

  navigateToEasy() {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: NavigationConstants.quiz,
      param: `${this.subTopicParam}_easy`
    });
  }

  navigateToMedium() {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: NavigationConstants.quiz,
      param: `${this.subTopicParam}_medium`
    });
  }

  navigateToHard() {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: NavigationConstants.quiz,
      param: `${this.subTopicParam}_hard`
    });
  }
}