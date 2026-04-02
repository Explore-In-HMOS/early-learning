import { NavigationConstants, NavigationManager, StorageManager } from 'core';
import { GameModel } from '../../models/GameModel';
import { User, UserJson } from '../../models/UserModel';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Observed
export class GamesViewModel {

  currentAvatarIndex: number = 0;
  userName: string = '';
  isLoading: boolean = true;
  user: User | null = null;

  navigateToGame(item: GameModel) {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: item.navigationName
    });
  }

  async loadUser(): Promise<void> {
    try {
      const storage = StorageManager.getInstance();
      const user = await storage.getModel<User, UserJson>(
        'currentUser',
        (json) => User.fromJson(json)
      );

      if (user) {
        this.user = user;
      }
    } catch (error) {
      hilog.error(0, 'GameView', `Error loading user: ${error}`);
    } finally {
      this.isLoading = false;
    }
  }

  async decreaseUserCoin(): Promise<void> {
    try {
      const storage = StorageManager.getInstance();
      const userCoinCount : number = this.user!.coinCount - 1;
      const updatedUser = new User(
        this.user!.userName,
        this.user!.avatarName,
        this.user!.totalScore || 0,
        this.user!.rank || 0,
        userCoinCount,
        this.user!.completedQuizzes || []
      );

      await storage.saveModel('currentUser', updatedUser);
      this.user = updatedUser;
    } catch (error) {

    }
  }

}