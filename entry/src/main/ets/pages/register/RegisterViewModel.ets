import { NavigationConstants, NavigationManager, StorageManager } from 'core';
import { User } from '../../models/UserModel';
import { promptAction } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';

@Observed
export class RegisterViewModel {
  currentAvatarIndex: number = 0;
  userName: string = '';
  avatars: Resource[] = [
    $r('app.media.avatar_1'),
    $r('app.media.avatar_2'),
    $r('app.media.avatar_3'),
    $r('app.media.avatar_4'),
    $r('app.media.avatar_5'),
    $r('app.media.avatar_6')
  ];

  changeAvatar() {
    this.currentAvatarIndex = (this.currentAvatarIndex + 1) % this.avatars.length;
  }

  updateUserName(value: string) {
    this.userName = value;
  }

  async saveUser() {
    if (!this.userName.trim()) {
      promptAction.openToast({ message: 'Please enter a username', duration: 2000 });
      return;
    }

    try {
      const storage = StorageManager.getInstance();
      const avatarName = `avatar_${this.currentAvatarIndex + 1}`;
      const user = new User(this.userName, avatarName, 0, 0, 0, []);
      await storage.saveModel('currentUser', user);
      hilog.info(0, 'RegisterView', 'User saved successfully');
      NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.home ,param:user });
    } catch (error) {
      hilog.error(0, 'RegisterView', `Failed to save user: ${error}`);
      promptAction.openToast({ message: 'Registration failed', duration: 2000 });
    }
  }
}