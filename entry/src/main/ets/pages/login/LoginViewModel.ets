import { NavigationConstants, NavigationManager } from 'core';
import { User } from '../../models/UserModel';

@Observed
export class LoginViewModel {
  user: User | null = null;
  isLoading: boolean = true;

  onPageReady(context: NavDestinationContext) {
    const params = context.pathInfo.param as User;

    if (params) {
      this.user = params;
      this.isLoading = false;
    }
  }

  onContinueClick() {
    NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.home , param:this.user});
  }

  onNewUserClick() {
    NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.register });
  }

  onNoUserAppear() {
    NavigationManager.getInstance().pageInfos.pushPath({ name: NavigationConstants.register });
  }
}