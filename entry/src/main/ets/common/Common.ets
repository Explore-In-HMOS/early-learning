import { MainMenuItemModel } from '../models/MainMenuItemModel';
import { SubjectModel } from '../models/SubjectModel';
import display from '@ohos.display';
import { Theme } from 'core';

export const mainMenuItems: MainMenuItemModel[] = [
  new MainMenuItemModel(
    $r('sys.symbol.book'),
    Theme.Colors.buttonBackgroundBlue(),
    'Subjects',
    'subjects'
  ),
  new MainMenuItemModel(
    $r('sys.symbol.star_trophy'),
    Theme.Colors.buttonBackgroundBlue(),
    'Leadership',
    'leadership'
  ),
  new MainMenuItemModel(
    $r('sys.symbol.game'),
    Theme.Colors.buttonBackgroundBlue(),
    'Games',
    'games'
  ),
  new MainMenuItemModel(
    $r('sys.symbol.person'),
    Theme.Colors.globalBackground(),
    'Profile',
    'profile'
  )
];
export const subjectList: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.Language_arrow_2_circlepath'),
    'Language',
    'language'
  ),
  new SubjectModel(
    $r('sys.symbol.skill_key'),
    'Life Skills',
    'lifeSkills'
  ),
  new SubjectModel(
    $r('sys.symbol.calculator'),
    'Mathematics',
    'math'
  ),
  new SubjectModel(
    $r('sys.symbol.children'),
    'Preschool',
    'preschool'
  ),

  new SubjectModel(
    $r('sys.symbol.sci_tech'),
    'Science',
    'science'
  )
];
export const math: SubjectModel[] = [

  new SubjectModel(
    $r('sys.symbol.school'),
    'Elementary School',
    'elementarySchoolLevel'
  ),
  new SubjectModel(
    $r('sys.symbol.school'),
    'High School',
    'highSchoolLevel'
  ),
  new SubjectModel(
    $r('sys.symbol.school'),
    'Pre School',
    'preschoolLevel'
  )

];
export const preschool: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.list_letter'),
    'Letters',
    'letters'
  ),
  new SubjectModel(
    $r('sys.symbol.animal_head'),
    'Animals',
    'animals'
  ),
  new SubjectModel(
    $r('sys.symbol.car'),
    'Vehicles',
    'vehicles'
  ),
  new SubjectModel(
    $r('sys.symbol.cake'),
    'Foods',
    'foods'
  )
];
export const language: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.Chinese_square_fill'),
    'Chinese A1',
    'a1'
  ),
  new SubjectModel(
    $r('sys.symbol.Chinese_square_fill'),
    'Chinese A2',
    'a2'
  ),
  new SubjectModel(
    $r('sys.symbol.Chinese_square_fill'),
    'Chinese B1',
    'b1'
  ),
  new SubjectModel(
    $r('sys.symbol.Chinese_square_fill'),
    'Chinese B2',
    'b2'
  )
];
export const science: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.gearshape'),
    'Physic',
    'physic'
  ),
  new SubjectModel(
    $r('sys.symbol.laboratories'),
    'Chemistry',
    'chemistry'
  ),
  new SubjectModel(
    $r('sys.symbol.digital_human_fill'),
    'Biology',
    'biology'
  )
];
export const lifeSkills: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.paintpalette'),
    'Colors',
    'colors'
  ),
  new SubjectModel(
    $r('sys.symbol.capture_smiles'),
    'Emotions',
    'emotions'
  ),
  new SubjectModel(
    $r('sys.symbol.diagnostic_analytics'),
    'Problem Solving',
    'problemSolving'
  ),
  new SubjectModel(
    $r('sys.symbol.shield_badge_circle_dot'),
    'Safety',
    'safety'
  )
];
export const games: SubjectModel[] = [
  new SubjectModel(
    $r('sys.symbol.building'),
    'ShootTheMonster',
    'shootTheMonster'
  )
];
export const deviceSize: number = display.getDefaultDisplaySync().width;
