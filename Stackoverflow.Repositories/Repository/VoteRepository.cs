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
    public class VoteRepository : IVoteRepository
    {
        private readonly StackOverflowDbContext _context;

        public VoteRepository()
        {
            _context = new StackOverflowDbContext();
        }

        public void UpdateVote(int answerID,int userID, int value)
        {
            int updateValue;
            if (value > 0)
            {
                updateValue = 1;
            }
            else if (value < 0)
            {
                updateValue = -1;
            }
            else
            {
                updateValue = 0;
            }

            Vote vote = _context.Votes
                .Where(u=>u.AnswerID == answerID && u.UserID == userID)
                .FirstOrDefault();

            if (vote != null)
            {
                vote.VoteValue = updateValue;
            }
            else
            {
                Vote newVote = new Vote() { AnswerID= answerID, UserID=userID, VoteValue = updateValue};

                _context.Votes.Add(newVote);               
            }

            _context.SaveChanges();
        }
    }
}
