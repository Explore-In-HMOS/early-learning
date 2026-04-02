// common/QuizData.ets
import { subjectList, math, preschool, language, science, lifeSkills } from './Common';
import { SubjectModel } from '../models/SubjectModel';

export interface QuizMetadata {
  subjectId: string;
  subjectName: string;
  subtopicId: string;
  subtopicName: string;
  level: string;
  quizId: string;
}

export function getAllQuizzes(): QuizMetadata[] {
  const levels = ['easy', 'medium', 'hard'];
  const quizzes: QuizMetadata[] = [];

  subjectList.forEach((subject: SubjectModel) => {
    const subjectId = subject.navigationName;
    const subjectName = subject.description;
    let subtopics: SubjectModel[] = [];

    switch (subjectId) {
      case 'math':
        subtopics = math;
        break;
      case 'preschool':
        subtopics = preschool;
        break;
      case 'language':
        subtopics = language;
        break;
      case 'science':
        subtopics = science;
        break;
      case 'lifeSkills':
        subtopics = lifeSkills;
        break;
      default:
        subtopics = [];
    }

    subtopics.forEach((subtopic: SubjectModel) => {
      levels.forEach(level => {
        const quizId = `${subjectId}_${subtopic.navigationName}_${level}`;
        quizzes.push({
          subjectId,
          subjectName,
          subtopicId: subtopic.navigationName,
          subtopicName: subtopic.description,
          level,
          quizId
        });
      });
    });
  });

  return quizzes;
}