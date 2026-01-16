using Stackoverflow.Domain.Models;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.ServiceInterfaces
{
    public interface IAnswerService
    {
        void InsertAnswer(AnswerViewModel answerViewModel);
        void UpdateAnswer(AnswerViewModel answerViewModel);
        void UpdateAnswerVoteCount(AnswerViewModel answerViewModel, int voteCount);
        void DeleteAnswer(AnswerViewModel answerViewModel);
        List<AnswerViewModel> GetAnswerByQuestionID(int questionID);
        AnswerViewModel GetAnswerByAnswerID(int answerID);
    }
}
