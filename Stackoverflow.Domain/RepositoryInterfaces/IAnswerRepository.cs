using Stackoverflow.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Domain.RepositoryInterfaces
{
    public interface IAnswerRepository
    {
        void InsertAnswer(Answer answer);
        void UpdateAnswer(Answer answer);
        void UpdateAnswerVoteCount(int answerID, int voteCount);
        void DeleteAnswer(int answerID);
        List<Answer> GetAnswerByQuestionID(int questionID);
        Answer GetAnswerByAnswerID(int answerID);
    }
}
