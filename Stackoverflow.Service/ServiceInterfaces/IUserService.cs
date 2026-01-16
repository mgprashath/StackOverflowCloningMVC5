using System.Collections.Generic;
using StackOverflow.ApplicationLayer.ViewModels;

namespace Stackoverflow.Service.ServiceInterfaces
{
    public interface IUserService
    {
        int InsertUser(RegisterViewModel user);
        void UpdateUser(UserViewModel userViewModel);
        void UpdateUserPassword(RegisterViewModel registerViewModel);
        List<UserViewModel> GetUsers();
        UserViewModel GetUsersByEmailAndPassword(string email, string passwordHash);
        UserViewModel GetUsersByEmail(string email);
        UserViewModel GetUsersByUserID(int userID);
        int GetLatestUserID();
        void DeleteUser(int userID);
    }
}
