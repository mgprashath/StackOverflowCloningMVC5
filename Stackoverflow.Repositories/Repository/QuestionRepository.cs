using Stackoverflow.Domain.Data;
using Stackoverflow.Domain.Models;
using Stackoverflow.Domain.RepositoryInterfaces;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Repositories.Repository
{
    public class QuestionRepository: IQuestionRepository
    {
        private readonly StackOverflowDbContext _context;

        public QuestionRepository()
        {
            _context = new StackOverflowDbContext();
        }

        public void DeleteQuestion(int questionID)
        {
            Question question = _context.Questions
                .Single(u=>u.QuestionID==questionID);

            if (question!=null)
            {
                _context.Questions.Remove(question);
                _context.SaveChanges();
            }
        }

        public List<Question> GetAllQuestions()
        {
            List<Question> list = _context.Questions.Include("User").Include("Category")
                .OrderByDescending(u=>u.QuestionDateAndTime).ToList(); 

            return list;
        }

        public Question GetQuestionsByID(int questionID)
        {
            Question list = _context.Questions.Include("User").Include("Category")
                .Include("Answers").Include("Answers.User").SingleOrDefault(u => u.QuestionID == questionID);

            return list;
        }

        public void InsertQuestion(Question question)
        {
            _context.Questions.Add(question);
            _context.SaveChanges();
        }

        public void UpdateQuestionAnswersCount(int questionID, int answerCount)
        {
            Question q = _context.Questions
                .Where(u=>u.QuestionID == questionID).FirstOrDefault();

            if (q!=null)
            {
                q.AnswersCount += answerCount;
                _context.SaveChanges();
            }           
        }

        public void UpdateQuestionDetails(Question question)
        {
            Question q = _context.Questions
                .Where(u => u.QuestionID == question.QuestionID).FirstOrDefault();

            if (q != null)
            {
                q.QuestionName = question.QuestionName;
                q.QuestionDateAndTime = question.QuestionDateAndTime;
                q.CategoryID = question.CategoryID;
                q.QuestionDescription = question.QuestionDescription;

                _context.SaveChanges();
            }           
        }

        public void UpdateQuestionsViewsCount(int questionID, int viewCount)
        {
            Question q = _context.Questions
                .Where(u => u.QuestionID == questionID).FirstOrDefault();

            if (q != null)
            {
                q.ViewsCount += viewCount;
                _context.SaveChanges();
            }            
        }

        public void UpdateQuestionVotesCount(int questionID, int voteCount)
        {
            Question q = _context.Questions
                .Where(u => u.QuestionID == questionID).FirstOrDefault();

            if (q != null)
            {
                q.VotesCount += voteCount;

                _context.SaveChanges();
            }    
        }
    }
}
