import { NavigationConstants, NavigationManager } from 'core';

@Observed
export class ResultViewModel {
  score: string = '0';

  onPageReady(context: NavDestinationContext) {
    const param = context.pathInfo.param as string;
    if (param) {
      this.score = param;
    }
  }

  navigateToHome() {
    NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.home ,});
  }
}