using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.ServiceInterfaces
{
    public interface IVoteService
    {
        void UpdateVote(int answerID, int userID, int value);
    }
}
