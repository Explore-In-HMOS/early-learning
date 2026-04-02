import { NavigationConstants, NavigationManager } from 'core';
import { SubjectModel } from '../../models/SubjectModel';
import { math, preschool, language, science, lifeSkills } from '../../common/Common';

@Observed
export class SubTopicViewModel {
  subTopic: SubjectModel[] = [];
  subject: string = '';

  private getListByParam(param: string): SubjectModel[] {
    switch (param) {
      case 'math':
        return math;
      case 'preschool':
        return preschool;
      case 'language':
        return language;
      case 'science':
        return science;
      case 'lifeSkills':
        return lifeSkills;
      default:
        return [];
    }
  }

  onPageReady(context: NavDestinationContext) {
    const params = context.pathInfo.param as string;

    if (params) {
      this.subTopic = this.getListByParam(params);
      this.subject = params;
    }
  }

  navigateToLevel(item: SubjectModel) {
    NavigationManager.getInstance().pageInfos.pushPath({
      name: NavigationConstants.level,
      param: `${this.subject}_${item.navigationName}`
    });
  }
}