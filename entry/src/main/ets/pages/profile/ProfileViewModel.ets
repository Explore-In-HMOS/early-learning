import { NavigationConstants, NavigationManager, StorageManager } from 'core';
import { User, UserJson } from '../../models/UserModel';
import { promptAction } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Observed
export class ProfileViewModel {
  currentAvatarIndex: number = 0;
  userName: string = '';
  isLoading: boolean = true;
  user: User | null = null;
  avatars: Resource[] = [
    $r('app.media.avatar_1'),
    $r('app.media.avatar_2'),
    $r('app.media.avatar_3'),
    $r('app.media.avatar_4'),
    $r('app.media.avatar_5'),
    $r('app.media.avatar_6')
  ];

  async loadUser(): Promise<void> {
    try {
      const storage = StorageManager.getInstance();
      const user = await storage.getModel<User, UserJson>(
        'currentUser',
        (json) => User.fromJson(json)
      );

      if (user) {
        this.user = user;
        this.userName = user.userName;
        const avatarName = user.avatarName;
        const index = this.avatars.findIndex((_, idx) => `avatar_${idx + 1}` === avatarName);
        this.currentAvatarIndex = index >= 0 ? index : 0;
      }
    } catch (error) {
      hilog.error(0, 'ProfileView', `Error loading user: ${error}`);
    } finally {
      this.isLoading = false;
    }
  }

  changeAvatar() {
    this.currentAvatarIndex = (this.currentAvatarIndex + 1) % this.avatars.length;
  }

  updateUserName(value: string) {
    this.userName = value;
  }

  async saveProfile(): Promise<void> {
    if (!this.userName.trim()) {
      promptAction.openToast({ message: 'Username cannot be empty', duration: 2000 });
      return;
    }

    try {
      const storage = StorageManager.getInstance();
      const avatarName = `avatar_${this.currentAvatarIndex + 1}`;
      const updatedUser = new User(
        this.userName,
        avatarName,
        this.user?.totalScore || 0,
        this.user?.rank || 0,
        this.user?.coinCount || 0,
        this.user?.completedQuizzes || []
      );

      await storage.saveModel('currentUser', updatedUser);
      promptAction.openToast({ message: 'Profile updated', duration: 2000 });
      this.user = updatedUser;

      NavigationManager.getInstance().pageInfos.replacePath({
        name: NavigationConstants.home,
        param: this.user
      });
    } catch (error) {
      hilog.error(0, 'ProfileView', `Error saving profile: ${error}`);
      promptAction.openToast({ message: 'Save failed', duration: 2000 });
    }
  }
}