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
    public class AnswerRepository : IAnswerRepository
    {
        private readonly StackOverflowDbContext _context;

        public AnswerRepository()
        {
            _context = new StackOverflowDbContext();
        }

        public void DeleteAnswer(int answerID)
        {
            Answer answer = _context.Answers.Single(u=>u.AnswerID==answerID);

            if (answer != null)
            {
                _context.Answers.Remove(answer);
                _context.SaveChanges();
            }
        }

        public Answer GetAnswerByAnswerID(int answerID)
        {
            Answer answer = _context.Answers
                .SingleOrDefault(u=>u.AnswerID==answerID);

            return answer;
        }

        public List<Answer> GetAnswerByQuestionID(int questionID)
        {
            List<Answer> answers = _context.Answers
               .Where(u => u.QuestionID == questionID).ToList();

            return answers;
        }

        public void InsertAnswer(Answer answer)
        {
            _context.Answers.Add(answer);
            _context.SaveChanges();
        }

        public void UpdateAnswer(Answer answer)
        {
            Answer a = _context.Answers.Single(u => u.AnswerID == answer.AnswerID);

            if (a != null)
            {
                a.AnswerText=answer.AnswerText;
                a.AnswerDateAndTime = answer.AnswerDateAndTime;

                _context.SaveChanges();
            }
        }

        public void UpdateAnswerVoteCount(int answerID, int voteCount)
        {
            Answer answer = _context.Answers.Single(u => u.AnswerID == answerID);

            if (answer != null)
            {
                answer.VotesCount += voteCount;

                _context.SaveChanges();
            }
        }
    }
}
