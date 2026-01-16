using Stackoverflow.Domain.RepositoryInterfaces;
using Stackoverflow.Service.ServiceInterfaces;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.Services
{
    public class VoteService : IVoteService
    {
        private readonly IVoteRepository _repository;

        public VoteService(IVoteRepository repository)
        {
            _repository = repository;
        }
        public void UpdateVote(int answerID, int userID, int value)
        {
            _repository.UpdateVote(answerID, userID, value);
        }
    }
}
