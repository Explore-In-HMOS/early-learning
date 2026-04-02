import { BaseModel } from 'core/src/main/ets/base/BaseModel';

export interface QuestionJson {
  type: number;
  description: string;
  answers: string[];
  correctAnswer: number;
  image: string;
}

export class QuestionModel implements BaseModel {
  type: number;
  description: string;
  answers: string[];
  correctAnswer: number;
  image: string;

  constructor(type: number, description: string, answers: string[], correctAnswer: number, image: string) {
    this.type = type;
    this.description = description;
    this.answers = answers;
    this.correctAnswer = correctAnswer;
    this.image = image;
  }

  toJson(): QuestionJson {
    return {
      type: this.type,
      description: this.description,
      answers: this.answers,
      correctAnswer: this.correctAnswer,
      image: this.image
    };
  }

  static fromJson(json: QuestionJson): QuestionModel {
    return new QuestionModel(
      json.type,
      json.description,
      json.answers,
      json.correctAnswer,
      json.image
    );
  }
}