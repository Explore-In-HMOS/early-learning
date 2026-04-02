import { AbilityConstant, common, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import { ReminderManager, StorageManager } from 'core';
import { notificationManager } from '@kit.NotificationKit';

const DOMAIN = 0x0000;

export class GlobalContext {
  // Static property replaces the global 'let'
  static abilityContext: common.UIAbilityContext | null = null;
}

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    try {
      GlobalContext.abilityContext = this.context;
      this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_NOT_SET);
    } catch (err) {
      hilog.error(DOMAIN, 'testTag', 'Failed to set colorMode. Cause: %{public}s', JSON.stringify(err));
    }
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onCreate');
    StorageManager.getInstance().init(this.context);
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    // Main window is created, set main page for this ability
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(DOMAIN, 'testTag', 'Succeeded in loading the content.');
    });
    this.requestNotificationAndSetupReminders();
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onForeground');
    notificationManager.setBadgeNumber(0).catch((err: BusinessError) => {
      hilog.warn(0x0000, 'EntryAbility', `setBadgeNumber hata: ${err.code}`);
    });
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onBackground');
  }

  private requestNotificationAndSetupReminders(): void {
    const isEnabled = notificationManager.isNotificationEnabledSync();

    if (isEnabled) {
      hilog.info(0x0000, 'EntryAbility', 'Notification permission already granted, reminders are being set up.');
      ReminderManager._setupAllReminders();
    } else {
      notificationManager.requestEnableNotification(this.context)
        .then(() => {
          hilog.info(0x0000, 'EntryAbility', 'Notification permission granted, reminders are being set up.');
        })
        .catch((err: BusinessError) => {
          hilog.warn(0x0000, 'EntryAbility',
            `Notification permission denied or error: ${err.code} - ${err.message}`);
        });
    }
  }
};

export function getGlobalContext(): common.UIAbilityContext {
  if (!GlobalContext.abilityContext) {
    throw new Error('Global context is not initialized. Make sure EntryAbility is created.');
  }
  return GlobalContext.abilityContext;
}