import { BaseModel } from 'core/src/main/ets/base/BaseModel';
import { QuestionModel } from './QuestionModel';

export interface QuizJson {
  id: string;
  quizParam: string;
  subject: string;
  subtopic: string;
  level: string;
  answeredQuestions: number;
  correctAnswers: QuestionModel[];
  incorrectAnswers: QuestionModel[];
  questions: QuestionModel[];
  duration?: number;
  createdAt?: number;
}

export class QuizModel implements BaseModel {
  id: string;
  quizParam: string;
  subject: string;
  subtopic: string;
  level: string;
  answeredQuestions: number;
  correctAnswers: QuestionModel[];
  incorrectAnswers: QuestionModel[];
  questions: QuestionModel[];
  duration?: number;
  createdAt?: number;

  constructor(
    id: string,
    quizParam: string,
    subject: string,
    subtopic: string,
    level: string,
    answeredQuestions: number,
    correctAnswers: QuestionModel[],
    incorrectAnswers: QuestionModel[],
    questions: QuestionModel[],
    duration?: number,
    createdAt?: number
  ) {
    this.id = id;
    this.quizParam = quizParam;
    this.subject = subject;
    this.subtopic = subtopic;
    this.level = level;
    this.answeredQuestions = answeredQuestions;
    this.correctAnswers = correctAnswers;
    this.incorrectAnswers = incorrectAnswers;
    this.questions = questions;
    this.duration = duration;
    this.createdAt = createdAt || Date.now();
  }

  toJson(): QuizJson {
    return {
      id: this.id,
      quizParam: this.quizParam,
      subject: this.subject,
      subtopic: this.subtopic,
      level: this.level,
      answeredQuestions: this.answeredQuestions,
      incorrectAnswers: this.incorrectAnswers,
      correctAnswers: this.correctAnswers,
      questions: this.questions,
      duration: this.duration,
      createdAt: this.createdAt
    };
  }

  static fromJson(json: QuizJson): QuizModel {
    return new QuizModel(
      json.id,
      json.quizParam,
      json.subject,
      json.subtopic,
      json.level,
      json.answeredQuestions,
      json.correctAnswers,
      json.incorrectAnswers,
      json.questions,
      json.duration,
      json.createdAt
    );
  }
}