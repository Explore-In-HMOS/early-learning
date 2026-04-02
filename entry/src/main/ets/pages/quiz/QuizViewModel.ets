import { NavigationConstants, NavigationManager, StorageManager } from 'core';
import { QuestionModel, QuestionJson } from '../../models/QuestionModel';
import { User, UserJson } from '../../models/UserModel';
import { QuizModel } from '../../models/QuizModel';
import { promptAction } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { util } from '@kit.ArkTS';
import resourceManager from '@ohos.resourceManager';

@Observed
export class QuizViewModel {
  questionsList: QuestionModel[] = [];
  currentIndex: number = 0;
  selectedAnswer: number = -1;
  score: number = 0;
  isLoading: boolean = false;
  isAnswered: boolean = false;
  quizParam: string = '';
  private totalQuestions: number = 10;
  private startTime: number = 0;
  private correctAnswersList: QuestionModel[] = [];
  private incorrectAnswersList: QuestionModel[] = [];

  aboutToAppear() {
    this.startTime = Date.now();
  }

  shuffleArray<T>(array: T[]): T[] {
    for (let i = array.length - 1; i > 0; i--) {
      const j = Date.now() % (i + 1);
      let generatedDestructArray = [array[j], array[i]];
      array[i] = generatedDestructArray[0];
      array[j] = generatedDestructArray[1];
    }
    return array;
  }

  async loadQuestions(quizParam: string, resourceMgr: resourceManager.ResourceManager) {
    this.isLoading = true;
    try {
      const parts = quizParam.split('_');
      if (parts.length < 3) {
        throw new Error('Invalid parameter format');
      }

      const subject = parts[0];
      const subtopic = parts[1];
      const level = parts[2];
      const fileName = `data/${subject}/${subtopic}/${quizParam}.json`;

      const fileContent: Uint8Array = await resourceMgr.getRawFileContent(fileName);
      const textDecoder = util.TextDecoder.create('utf-8');
      const jsonString: string = textDecoder.decodeToString(fileContent);

      const allQuestions = JSON.parse(jsonString) as QuestionJson[];
      const shuffled = this.shuffleArray(allQuestions);
      const selected = shuffled.slice(0, this.totalQuestions);
      this.questionsList = selected.map(q => QuestionModel.fromJson(q));
      this.quizParam = quizParam;
    } catch (error) {
      hilog.error(0, 'QuizView', `Load error: ${error}`);
      promptAction.openToast({ message: 'Failed to load questions', duration: 2000 });
    } finally {
      this.isLoading = false;
    }
  }

  onAnswerFilled(text: string) {
    if (this.isAnswered) {
      return;
    }

    this.isAnswered = true;
    const currentQuestion = this.questionsList[this.currentIndex];
    const isCorrect = (text === this.questionsList[this.currentIndex].answers[currentQuestion.correctAnswer]);
    if (isCorrect) {
      this.score++;
      this.correctAnswersList.push(currentQuestion);
    } else {
      this.incorrectAnswersList.push(currentQuestion);
    }

    promptAction.openToast({
      message: isCorrect ? 'Correct! 🎉' : 'Wrong! 😢',
      duration: 800
    });

    setTimeout(async () => {
      if (this.currentIndex === this.totalQuestions - 1) {
        await this.saveQuizResult();
        NavigationManager.getInstance().pageInfos.pushPath({
          name: NavigationConstants.result,
          param: `${this.score * 10}`
        });
      } else {
        this.currentIndex++;
        this.selectedAnswer = -1;
        this.isAnswered = false;
      }
    }, 800);
  }

  onAnswerSelected(index: number) {
    if (this.isAnswered) {
      return;
    }

    this.selectedAnswer = index;
    this.isAnswered = true;

    const currentQuestion = this.questionsList[this.currentIndex];
    const isCorrect = (index === currentQuestion.correctAnswer);

    if (isCorrect) {
      this.score++;
      this.correctAnswersList.push(currentQuestion);
    } else {
      this.incorrectAnswersList.push(currentQuestion);
    }

    promptAction.openToast({
      message: isCorrect ? 'Correct! 🎉' : 'Wrong! 😢',
      duration: 800
    });

    setTimeout(async () => {
      if (this.currentIndex === this.totalQuestions - 1) {
        await this.saveQuizResult();
        NavigationManager.getInstance().pageInfos.pushPath({
          name: NavigationConstants.result,
          param: `${this.score * 10}`
        });
      } else {
        this.currentIndex++;
        this.selectedAnswer = -1;
        this.isAnswered = false;
      }
    }, 800);
  }

  private async saveQuizResult() {
    try {
      const parts = this.quizParam.split('_');
      if (parts.length < 3) {
        return;
      }

      const subject = parts[0];
      const subtopic = parts[1];
      const level = parts[2];
      const quizId = `${this.quizParam}_${Date.now()}`;
      const duration = Math.floor((Date.now() - this.startTime) / 1000);

      const quizResult = new QuizModel(
        quizId,
        this.quizParam,
        subject,
        subtopic,
        level,
        this.score,
        this.correctAnswersList,
        this.incorrectAnswersList,
        this.questionsList,
        duration,
        Date.now()
      );

      const storage = StorageManager.getInstance();
      const user = await storage.getModel<User, UserJson>('currentUser', User.fromJson);
      if (user) {
        user.totalScore += this.score * 10;
        user.coinCount += 1;
        user.completedQuizzes.push(quizResult);

        await storage.saveModel('currentUser', user);
        hilog.info(0, 'QuizView', `Quiz saved: ${quizId}`);
      }
    } catch (error) {
      hilog.error(0, 'QuizView', `Failed to save quiz result: ${error}`);
    }
  }

  getButtonColor(index: number): ResourceColor {
    if (this.isAnswered) {
      const currentQuestion = this.questionsList[this.currentIndex];
      if (index === currentQuestion.correctAnswer) {
        return Color.Green;
      } else if (this.selectedAnswer === index) {
        return Color.Red;
      }
    }
    return Color.Blue;
  }
}