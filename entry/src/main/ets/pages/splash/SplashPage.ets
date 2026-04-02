import { NavigationConstants, NavigationManager, StorageManager } from 'core';
import { User, UserJson } from '../../models/UserModel';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Component
export struct SplashScreen {
  delay(ms: number): Promise<void> {
    return new Promise((resolve) => setTimeout(resolve, ms));
  }

  async aboutToAppear(): Promise<void> {
    await this.delay(2000);

    try {
      const storage = StorageManager.getInstance();
      const user = await storage.getModel<User, UserJson>(
        'currentUser',
        (json) => User.fromJson(json)
      );

      if (user) {
        NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.login, param: user });
      } else {
        NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.register });
      }
    } catch (error) {
      hilog.error(0, 'SplashScreen', `Error: ${error}`);    }
  }

  build() {
    NavDestination() {
      Column() {
        LoadingProgress();
      };
    };
  }
}