using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Domain.RepositoryInterfaces
{
    public interface IVoteRepository
    {
        void UpdateVote(int answerID,int userID, int value);
    }
}
