using Stackoverflow.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Domain.RepositoryInterfaces
{
    public interface IQuestionRepository
    {
        void InsertQuestion(Question question);
        void UpdateQuestionDetails(Question question);
        void UpdateQuestionVotesCount(int questionID, int voteCount);
        void UpdateQuestionAnswersCount(int questionID, int answerCount);
        void UpdateQuestionsViewsCount(int questionID, int viewCount);
        void DeleteQuestion(int questionID);
        List<Question> GetAllQuestions();
        Question GetQuestionsByID(int questionID);

    }
}
