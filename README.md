> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/early-learning/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# Early Learning for Smart Wearable

A comprehensive, multi-subject educational platform inspired by Early Learning, built with ArkTS and HarmonyOS SDK. Designed to make learning interactive and competitive across all disciplines.

# Preview

<div >
<img src='screenshots/ss1.png' width='24%'/>
<img src='screenshots/ss2.png' width='24%' />
<img src='screenshots/ss3.png' width='24%'/>
<img src='screenshots/ss4.png' width='24%'/>
</div>

# Use Cases

- Users register for an account.
- Users enter a quiz by selecting a subject topic and the corresponding level of their choice.
- Users earn 1 coin after each completed quiz and can use these coins to access the mini-game.
- Users can edit their profiles.
- Users can view their ranking on the leaderboard using the leaderboard feature.
 
# Tech Stack

- **Languages**: ArkTS, ARKUI
- **Frameworks**: HarmonyOS SDK 6.0.0(20)
- **Tools**: DevEco Studio Vers 6.0.1.251
- **Libraries**:
    - @kit.ArkUI
    - @ohos.display
    - @kit.AbilityKit
    - @kit.PerformanceAnalysisKit
    - @kit.SensorServiceKit
    - @kit.BackgroundTasksKit
    - @kit.NotificationKit

# Directory Structure

```
├───common
│       Common.ets
│       LeaderboardUsers.ets
│       QuizData.ets
│
├───entryability
│       EntryAbility.ets
│
├───entrybackupability
│       EntryBackupAbility.ets
│
├───models
│       GameModel.ets
│       MainMenuItemModel.ets
│       QuestionModel.ets
│       QuizModel.ets
│       SubjectModel.ets
│       UserModel.ets
│
├───pages
│   │   Index.ets
│   │
│   ├───games
│   │   │   GamesView.ets
│   │   │   GamesViewModel.ets
│   │   │
│   │   └───shootTheMonster
│   │           ShootTheMonsterView.ets
│   │
│   ├───home
│   │       HomeView.ets
│   │       HomeViewModel.ets
│   │
│   ├───leadership
│   │       LeadershipView.ets
│   │       LeadershipViewModel.ets
│   │
│   ├───login
│   │       LoginView.ets
│   │       LoginViewModel.ets
│   │
│   ├───profile
│   │       ProfileView.ets
│   │       ProfileViewModel.ets
│   │
│   ├───quiz
│   │       QuizView.ets
│   │       QuizViewModel.ets
│   │       ResultView.ets
│   │       ResultViewModel.ets
│   │
│   ├───register
│   │       RegisterView.ets
│   │       RegisterViewModel.ets
│   │
│   ├───splash
│   │       SplashPage.ets
│   │
│   └───subject
│           LevelView.ets
│           LevelViewModel.ets
│           SubjectsView.ets
│           SubjectsViewModel.ets
│           SubTopicView.ets
│           SubTopicViewModel.ets
│
└───utils

```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

# LICENSE

Early Learning is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.