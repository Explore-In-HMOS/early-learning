// models/UserModel.ets
import { BaseModel } from 'core/src/main/ets/base/BaseModel';
import { QuizModel, QuizJson } from './QuizModel';

export interface UserJson {
  userName: string;
  avatarName: string;
  totalScore: number;
  rank: number;
  coinCount: number;
  completedQuizzes: QuizJson[];
}

export class User implements BaseModel {
  userName: string;
  avatarName: string;
  totalScore: number;
  rank: number;
  coinCount: number;
  completedQuizzes: QuizModel[] = []

  constructor(userName: string, avatarName: string, totalScore: number, rank: number, coinCount: number,
    completedQuizzes: QuizModel[]) {
    this.userName = userName;
    this.avatarName = avatarName;
    this.totalScore = totalScore;
    this.rank = rank;
    this.coinCount = coinCount;
    this.completedQuizzes = completedQuizzes;
  }

  get userProfileAvatar(): Resource {
    switch (this.avatarName) {
      case 'avatar_2': return $r('app.media.avatar_2');
      case 'avatar_3': return $r('app.media.avatar_3');
      default: return $r('app.media.avatar_1');
    }
  }

  toJson(): UserJson {
    return {
      userName: this.userName,
      avatarName: this.avatarName,
      totalScore: this.totalScore,
      rank: this.rank,
      coinCount: this.coinCount,
      completedQuizzes: this.completedQuizzes.map(q => q.toJson())
    };
  }

  static fromJson(json: UserJson): User {
    return new User(
      json.userName,
      json.avatarName,
      json.totalScore,
      json.rank,
      json.coinCount,
      json.completedQuizzes?.map((q: QuizJson) => QuizModel.fromJson(q)) || []
    );
  }
}