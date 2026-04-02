export class SubjectModel {
  icon: Resource = $r('app.media.startIcon');
  description: string = '';
  navigationName: string = '';

  constructor(icon: Resource, description: string, navigationName: string) {
    this.icon = icon;
    this.description = description;
    this.navigationName = navigationName;
  }
}