using Stackoverflow.Domain.Models;
using Stackoverflow.Domain.RepositoryInterfaces;
using Stackoverflow.Service.ServiceInterfaces;
using System.Collections.Generic;
using AutoMapper;
using AutoMapper.Configuration;
using StackOverflow.ApplicationLayer.ViewModels;
using Stackoverflow.ApplicationLayer.Extensions;
using Stackoverflow.Service.Helpers;

namespace Stackoverflow.Service.Services
{
    public class UserService : IUserService
    {
        private readonly IUserRepository _userRepository;
        private readonly IMapper _mapper;

        public UserService(IUserRepository userRepository, IMapper mapper)
        {
            _mapper = mapper;
            _userRepository = userRepository;
        }
        public void DeleteUser(int userID)
        {
            _userRepository.DeleteUser(userID);
        }

        public List<UserViewModel> GetUsers()
        {
            List<User> users = _userRepository.GetUsers();
            List<UserViewModel> userList = _mapper.Map<List<UserViewModel>>(users);

            return userList;
        }

        public UserViewModel GetUsersByEmail(string email)
        {
            User users = _userRepository.GetUsersByEmail(email);
            UserViewModel userList = null;
            if (users != null)
            {
                userList = _mapper.Map<UserViewModel>(users);
            }
            return userList;
        }

        public UserViewModel GetUsersByEmailAndPassword(string email, string passwordHash)
        {
            User user = _userRepository
                .GetUsersByEmailAndPassword(email, passwordHash);
            UserViewModel userList = null;
            if (user != null)
            {
                userList = _mapper.Map<UserViewModel>(user);
            }
            return userList;
        }

        public UserViewModel GetUsersByUserID(int userID)
        {
            User users = _userRepository.GetUsersByUserID(userID);
            UserViewModel userList = null;
            if (users != null)
            {
                userList = _mapper.Map<UserViewModel>(users);
            }
            return userList;
        }

        public int GetLatestUserID()
        {
            return _userRepository.GetLatestUserID();
        }

        public int InsertUser(RegisterViewModel regUser)
        {
            User user = _mapper.Map<User>(regUser);
            user.PasswordHash = SHA256HashGenerator
                .GenerateHash(regUser.Password);

            _userRepository.InsertUser(user);

            return _userRepository.GetLatestUserID();

        }

        public void UpdateUser(UserViewModel userViewModel)
        {
            User user = _mapper.Map<User>(userViewModel);
            _userRepository.UpdateUser(user);
        }

        public void UpdateUserPassword(RegisterViewModel registerViewModel)
        {
            User user = _mapper.Map<User>(registerViewModel);
            user.UserID = registerViewModel.UserID;
            user.PasswordHash = SHA256HashGenerator
               .GenerateHash(registerViewModel.Password);
            _userRepository.UpdateUserPassword(user);
        }
    }
}
