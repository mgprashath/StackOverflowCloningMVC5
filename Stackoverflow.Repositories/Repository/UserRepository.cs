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
    public class UserRepository : IUserRepository
    {
        private readonly StackOverflowDbContext _context;

        public UserRepository()
        {
            _context = new StackOverflowDbContext();
        }

        public void InsertUser(User user)
        {
            _context.Users.Add(user);
            _context.SaveChanges();
        }

        public void UpdateUser(User user)
        {
            User u = _context.Users.FirstOrDefault(t=>t.UserID== user.UserID);

            if (user != null)
            {
                u.Name = user.Name;
                u.Mobile = user.Mobile;

                _context.SaveChanges();
            }
        }

        public void UpdateUserPassword(User user)
        {
            User u = _context.Users.FirstOrDefault(t => t.UserID == user.UserID);

            if (user != null)
            {
                u.PasswordHash = user.PasswordHash;

                _context.SaveChanges();
            }
        }

        public List<User> GetUsers()
        {
            List<User> users = _context.Users
                .Where(u=>u.IsAdmin==false).ToList();

            return users;
        }

        public User GetUsersByEmailAndPassword(string email, string passwordHash)
        {
            User users = _context.Users
                .FirstOrDefault(u => u.Email== email && u.PasswordHash==passwordHash);

            return users;
        }
        public User GetUsersByEmail(string email)
        {
            User users = _context.Users
                .SingleOrDefault(u => u.Email == email);

            return users;
        }

        public User GetUsersByUserID(int userID)
        {
            User users = _context.Users
                .SingleOrDefault(u => u.UserID == userID);

            return users;
        }

        public int GetLatestUserID()
        {
            int UserID = _context.Users.Select(u => u.UserID).Max();

            return UserID;
        }

        public void DeleteUser(int userID)
        {
            User user = _context.Users.Single(u => u.UserID == userID);

            if (user != null)
            {
                _context.Users.Remove(user);
                _context.SaveChanges();
            }
           
        }
    }
}
