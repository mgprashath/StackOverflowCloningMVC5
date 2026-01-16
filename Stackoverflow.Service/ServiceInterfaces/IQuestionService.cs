using Stackoverflow.Domain.Models;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.ServiceInterfaces
{
    public interface IQuestionService
    {
        void InsertQuestion(QuestionViewModel questionViewModel);
        void UpdateQuestionDetails(QuestionViewModel questionViewModel);
        void UpdateQuestionVotesCount(int questionID, int voteCount);
        void UpdateQuestionAnswersCount(int questionID, int answerCount);
        void UpdateQuestionViewsCount(int questionID, int viewCount);
        void DeleteQuestion(int questionID);
        List<QuestionViewModel> GetAllQuestions();
        QuestionViewModel GetQuestionByID(int questionID);
    }
}
