import { NavigationManager } from 'core';
import { User } from '../../models/UserModel';
import { MainMenuItemModel } from '../../models/MainMenuItemModel';

@Observed
export class HomeViewModel {
  user: User | null = null;
  isLoading: boolean = true;

  onPageReady(context: NavDestinationContext) {
    const params = context.pathInfo.param as User;

    if (params) {
      this.user = params;
      this.isLoading = false;
    }
  }

  navigateTo(item: MainMenuItemModel) {
    NavigationManager.getInstance().pageInfos.pushPath({ name: item.navigationName });
  }
}