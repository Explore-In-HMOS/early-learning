import { StorageManager } from 'core';
import { leaderBoardUsers } from '../../common/LeaderboardUsers';
import { User, UserJson } from '../../models/UserModel';

@Observed
export class LeadershipViewModel {
  users: User[] = [];
  currentUserName: string = '';
  private maxLeaderboardCount: number = 20;

  private createUserCopy(user: User): User {
    return new User(
      user.userName,
      user.avatarName,
      user.totalScore,
      user.rank,
      user.coinCount,
      user.completedQuizzes.slice()
    );
  }

  private buildRankedUsers(sourceUsers: User[]): User[] {
    const sortedUsers: User[] = sourceUsers.slice();

    sortedUsers.sort((a: User, b: User) => {
      return b.totalScore - a.totalScore;
    });

    const rankedUsers: User[] = [];
    sortedUsers.forEach((user: User, index: number) => {
      rankedUsers.push(
        new User(
          user.userName,
          user.avatarName,
          user.totalScore,
          index + 1,
          user.coinCount,
          user.completedQuizzes.slice()
        )
      );
    });

    return rankedUsers.slice(0, this.maxLeaderboardCount);
  }

  async loadLeaderboard(): Promise<void> {
    const mergedUsers: User[] = leaderBoardUsers.map((user: User) => this.createUserCopy(user));

    try {
      const storage = StorageManager.getInstance();
      const currentUser = await storage.getModel<User, UserJson>(
        'currentUser',
        User.fromJson
      );

      if (currentUser) {
        this.currentUserName = currentUser.userName;

        const filteredUsers: User[] = mergedUsers.filter((user: User) => {
          return user.userName !== currentUser.userName;
        });

        filteredUsers.push(this.createUserCopy(currentUser));
        this.users = this.buildRankedUsers(filteredUsers);
      } else {
        this.users = this.buildRankedUsers(mergedUsers);
      }
    } catch (error) {
      this.users = this.buildRankedUsers(mergedUsers);
    }
  }

  getRowBackground(index: number): string {
    if (index === 0) {
      return '#FFF8E1';
    }
    if (index === 1) {
      return '#F1F5F9';
    }
    if (index === 2) {
      return '#FFF1E6';
    }
    return '#FFFFFF';
  }

  getRankBadgeColor(rank: number): string {
    switch (rank) {
      case 1:
        return '#F4B400';
      case 2:
        return '#94A3B8';
      case 3:
        return '#C97B63';
      default:
        return '#4CAF50';
    }
  }

  isCurrentUser(user: User): boolean {
    return this.currentUserName.length > 0 && user.userName === this.currentUserName;
  }
}