using Stackoverflow.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Domain.RepositoryInterfaces
{
    public interface IUserRepository
    {
        void InsertUser(User user);
        void UpdateUser(User user);
        void UpdateUserPassword(User user);
        List<User> GetUsers();
        User GetUsersByEmailAndPassword(string email, string passwordHash);
        User GetUsersByEmail(string email);
        User GetUsersByUserID(int userID);
        int GetLatestUserID();
        void DeleteUser(int userID);
    }
}
