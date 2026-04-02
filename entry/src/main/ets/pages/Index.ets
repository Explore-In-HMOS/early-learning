import { NavigationConstants, NavigationManager } from 'core';
import { SplashScreen } from '../pages/splash/SplashPage';
import { GamesView } from './games/GamesView';
import { ShootTheMonsterView } from './games/shootTheMonster/ShootTheMonsterView';
import { HomeView } from './home/HomeView';
import { LoginView } from './login/LoginView';
import { ProfileView } from './profile/ProfileView';
import { QuizView } from './quiz/QuizView';
import { ResultView } from './quiz/ResultView';
import { RegisterView } from './register/RegisterView';
import { LevelView } from './subject/LevelView';
import { SubjectsView } from './subject/SubjectsView';
import { SubTopicView } from './subject/SubTopicView';
import { LeadershipView } from './leadership/LeadershipView';

@Entry
@Component
struct Index {
  @Builder
  routeMap(name: string) {
    if (name === NavigationConstants.splash) {
      Column() {
        SplashScreen();
      };
    } else if (name === NavigationConstants.home) {
      Column() {
        HomeView();
      };
    } else if (name === NavigationConstants.register) {
      Column() {
        RegisterView();
      }
    } else if (name === NavigationConstants.subjects) {
      Column() {
        SubjectsView();
      }
    } else if (name === NavigationConstants.subTopic) {
      Column() {
        SubTopicView();
      }
    } else if (name  === NavigationConstants.login) {
      Column() {
        LoginView();
      }
    } else if (name === NavigationConstants.level) {
      Column() {
        LevelView();
      }
    } else if (name === NavigationConstants.profile) {
      Column() {
        ProfileView();
      }
    } else if (name === NavigationConstants.quiz) {
      Column() {
        QuizView();
      }
    } else if (name === NavigationConstants.result) {
      Column() {
        ResultView();
      }
    } else if (name === NavigationConstants.games) {
      Column() {
        GamesView();
      }
    } else if (name === NavigationConstants.shootTheMonster) {
      Column() {
        ShootTheMonsterView();
      }
    }
    else if (name === NavigationConstants.leadership) {
      Column() {
        LeadershipView();
      }
    }
  }

  build() {
    Navigation(NavigationManager.getInstance().pageInfos) {
      Column() {
        SplashScreen();
      };
    }
    .navDestination(this.routeMap)
    .ignoreLayoutSafeArea()
    .hideTitleBar(true)
    .width('100%')
    .height('100%');
  }
}
