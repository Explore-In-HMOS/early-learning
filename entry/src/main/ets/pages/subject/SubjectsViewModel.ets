import { NavigationConstants, NavigationManager } from 'core';
import { SubjectModel } from '../../models/SubjectModel';

@Observed
export class SubjectsViewModel {
  navigateToSubTopic(item: SubjectModel) {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: NavigationConstants.subTopic,
      param: item.navigationName
    });
  }
}