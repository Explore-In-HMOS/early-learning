# Early Learning for Smart Wearable

HarmonyOS smart watch quiz app across five subjects (math, preschool, language, science, life skills), each with subtopics and three levels (easy, medium, hard). The user registers or logs in with a local profile, picks subject, subtopic and level, and answers questions drawn at random from bundled JSON files. Each finished quiz earns one coin; a coin opens the "Shoot the Monster" mini-game, steered by tilting the watch (accelerometer). A leaderboard ranks the user against a fixed list of sample users, and two daily study reminders are scheduled at launch. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, one `Navigation` over the `NavPathStack` in `core`'s `NavigationManager` (`@ObservedV2`) |
| SDK | HarmonyOS 6.0.0(20), target and compatible (`build-profile.json5`) |
| Kits | ArkUI, Sensor Service Kit (`sensor` ACCELEROMETER, GYROSCOPE), Background Tasks Kit (`reminderAgentManager`, in `core`), Notification Kit, ArkData (`@ohos.data.preferences`), Localization (`@ohos.resourceManager` raw files), `@ohos.display` |
| Permissions | `ohos.permission.ACCELEROMETER`, `ohos.permission.GYROSCOPE` (`entry/src/main/module.json5`) |
| Modules | `entry` (HAP) and `core` (HSP, `type: "shared"`, linked as `file:../core`) |
| Third-party packages | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/entryability/EntryAbility.ets` | Inits `StorageManager`, loads `pages/Index`, asks for notifications and sets up reminders, clears the badge on foreground |
| `entry/src/main/ets/pages/Index.ets` | `Navigation` host; maps `NavigationConstants` names to views |
| `entry/src/main/ets/pages/<feature>/*View.ets`, `*ViewModel.ets` | MVVM pairs: `splash`, `login`, `register`, `home`, `subject` (subjects, subtopic, level), `quiz` (quiz, result), `profile`, `leadership`, `games` |
| `entry/src/main/ets/pages/games/shootTheMonster/ShootTheMonsterView.ets` | Tilt-controlled mini-game on the round screen |
| `entry/src/main/ets/common/Common.ets`, `QuizData.ets`, `LeaderboardUsers.ets` | Subject and subtopic lists, quiz metadata, fixed leaderboard users |
| `entry/src/main/resources/rawfile/data/<subject>/<subtopic>/<subject>_<subtopic>_<level>.json` | Question banks |
| `core/Index.ets` | HSP exports: `NavigationManager`, `NavigationConstants`, `StorageManager`, `Theme`, `ReminderManager`, `LogManager`, `PermissionManager`, plus unused `IapManager`, `HttpManager`, `RelationalStorageManager`, `NotificationManager` |
| `core/src/main/ets/reminderManager/ReminderManager.ets` | Two daily alarm reminders |

## How it works

- The user, coins and quiz history are JSON in Preferences through `StorageManager.saveModel` / `get`; there is no server and no real authentication.
- Quiz files are resolved from the route parameter `<subject>_<subtopic>_<level>`; the file path must follow the naming above exactly.
- `ReminderManager` has `TEST_MODE = true`, so both reminders fire at 15:30 instead of 9:00 and 20:00. Reminders are only set up when notifications were already enabled at launch.
- The mini-game unsubscribes both sensors when it ends; keep `sensor.off` paired with every `sensor.on`.
- `core` carries IAP (`@kit.IAPKit`) and HTTP helpers from a template; the app does not use them.

## Build and run

1. Open the repository root in DevEco Studio 6.0 or later (the README names 6.0.1.251).
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` (builds the `core` HSP as well).
4. Run on a watch; the mini-game needs real sensor data. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- New pages: add a name to `NavigationConstants` and a branch in `Index.ets`; keep the View / ViewModel split.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
