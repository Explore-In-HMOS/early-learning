import { reminderAgentManager } from '@kit.BackgroundTasksKit';
import { notificationManager } from '@kit.NotificationKit';
import { wantAgent } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';

const BUNDLE_NAME = 'com.hmosdemos.wearable.earlylearning';
const ABILITY_NAME = 'EntryAbility';

const TEST_MODE = true;

const TEST_HOUR = 15;
const TEST_MINUTE = 30;

const wantAgentInfo: wantAgent.WantAgentInfo = {
  wants: [
    {
      bundleName: BUNDLE_NAME,
      abilityName: ABILITY_NAME
    }
  ],
  actionType: wantAgent.OperationType.START_ABILITY,
  requestCode: 0,
  wantAgentFlags: [wantAgent.WantAgentFlags.CONSTANT_FLAG]
};

export class ReminderManager {
  static _setupAllReminders(): void {
    reminderAgentManager.cancelAllReminders()
      .then(() => {
        console.info('[ReminderManager] Previous reminders cleared.');
        ReminderManager._scheduleDailyStudy();
        ReminderManager._scheduleStreak();
        ReminderManager._scheduleCoin();
      })
      .catch((err: BusinessError) => {
        console.warn(`[ReminderManager] cancelAll warning: ${err.code} — proceeding anyway.`);
        ReminderManager._scheduleDailyStudy();
        ReminderManager._scheduleStreak();
        ReminderManager._scheduleCoin();
      });
  }

  private static _scheduleDailyStudy(): void {
    wantAgent.getWantAgent(wantAgentInfo, async (_err: BusinessError) => {
      const reminder: reminderAgentManager.ReminderRequestAlarm = {
        reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_ALARM,
        hour: TEST_MODE ? TEST_HOUR : 9,
        minute: TEST_MODE ? TEST_MINUTE : 0,
        daysOfWeek: [1, 2, 3, 4, 5, 6, 7],
        actionButton: [
          {
            title: 'Close',
            type: reminderAgentManager.ActionButtonType.ACTION_BUTTON_TYPE_CLOSE
          },
          {
            title: 'Remind Later',
            type: reminderAgentManager.ActionButtonType.ACTION_BUTTON_TYPE_SNOOZE
          }
        ],
        wantAgent: {
          pkgName: wantAgentInfo.wants[0]?.bundleName ?? '',
          abilityName: wantAgentInfo.wants[0]?.abilityName ?? ''
        },
        ringDuration: 10,
        snoozeTimes: 2,
        timeInterval: 10 * 60,
        title: '📚 Time to Study!',
        content: 'Your math course is waiting. Complete today\'s lessons and keep your progress going!',
        expiredContent: 'Today\'s study reminder has expired.',
        snoozeContent: 'We\'ll remind you again shortly.',
        notificationId: 2001,
        slotType: notificationManager.SlotType.SERVICE_INFORMATION
      };

      try {
        const id = await reminderAgentManager.publishReminder(reminder);
        console.info(`[ReminderManager] Daily study reminder set. ID: ${id}`);
      } catch (err) {
        const e = err as BusinessError;
        console.error(`[ReminderManager] Daily study ERROR: ${e.code} - ${e.message}`);
      }
    });
  }

  private static _scheduleStreak(): void {
    wantAgent.getWantAgent(wantAgentInfo, async (_err: BusinessError) => {
      const reminder: reminderAgentManager.ReminderRequestAlarm = {
        reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_ALARM,
        hour: TEST_MODE ? TEST_HOUR : 20,
        minute: TEST_MODE ? TEST_MINUTE : 0,
        daysOfWeek: [1, 2, 3, 4, 5, 6, 7],
        actionButton: [
          {
            title: 'Start Now',
            type: reminderAgentManager.ActionButtonType.ACTION_BUTTON_TYPE_CLOSE
          }
        ],
        wantAgent: {
          pkgName: wantAgentInfo.wants[0]?.bundleName ?? '',
          abilityName: wantAgentInfo.wants[0]?.abilityName ?? ''
        },
        ringDuration: 10,
        title: '🔥 Don\'t Break Your Streak!',
        content: 'You\'re on a 21-day streak — don\'t let it end today. Only 3 hours left!',
        expiredContent: 'Streak reminder has expired.',
        notificationId: 2002,
        slotType: notificationManager.SlotType.SERVICE_INFORMATION
      };

      try {
        const id = await reminderAgentManager.publishReminder(reminder);
        console.info(`[ReminderManager] Streak reminder set. ID: ${id}`);
      } catch (err) {
        const e = err as BusinessError;
        console.error(`[ReminderManager] Streak ERROR: ${e.code} - ${e.message}`);
      }
    });
  }

  private static _scheduleCoin(): void {
    wantAgent.getWantAgent(wantAgentInfo, async (_err: BusinessError) => {
      const reminder: reminderAgentManager.ReminderRequestAlarm = {
        reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_ALARM,
        hour: TEST_MODE ? TEST_HOUR : 18,
        minute: TEST_MODE ? TEST_MINUTE : 0,
        daysOfWeek: TEST_MODE ? [1, 2, 3, 4, 5, 6, 7] : [5],
        actionButton: [
          {
            title: 'Close',
            type: reminderAgentManager.ActionButtonType.ACTION_BUTTON_TYPE_CLOSE
          },
          {
            title: 'Later',
            type: reminderAgentManager.ActionButtonType.ACTION_BUTTON_TYPE_SNOOZE
          }
        ],
        wantAgent: {
          pkgName: wantAgentInfo.wants[0]?.bundleName ?? '',
          abilityName: wantAgentInfo.wants[0]?.abilityName ?? ''
        },
        ringDuration: 10,
        snoozeTimes: 1,
        timeInterval: 30 * 60,
        title: '🪙 Your Coins Are Waiting!',
        content: 'You still have 150 unspent coins. Unlock new games — what are you waiting for?',
        expiredContent: 'Coin reminder has expired.',
        snoozeContent: 'We\'ll remind you in 30 minutes.',
        notificationId: 2003,
        slotType: notificationManager.SlotType.SERVICE_INFORMATION
      };

      try {
        const id = await reminderAgentManager.publishReminder(reminder);
        console.info(`[ReminderManager] Coin reminder set. ID: ${id}`);
      } catch (err) {
        const e = err as BusinessError;
        console.error(`[ReminderManager] Coin ERROR: ${e.code} - ${e.message}`);
      }
    });
  }
}
