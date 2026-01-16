using Stackoverflow.Domain.Models;
using Stackoverflow.Service.Helpers;
using Stackoverflow.Service.ServiceInterfaces;
using StackOverflow.ApplicationLayer.ViewModels;
using StackOverflow.Filters;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.Mvc;

namespace StackOverflow.Controllers
{
    public class AccountController : Controller
    {
        private readonly IUserService _userService;

        public AccountController(IUserService userService)
        {
            _userService = userService;
        }
        [HttpGet]
        public ActionResult Register()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Register(RegisterViewModel registerViewModel)
        {
            if (ModelState.IsValid)
            {
                UserViewModel user = _userService.GetUsersByEmail(registerViewModel.Email);

                if(user == null)
                {
                    int uid = _userService.InsertUser(registerViewModel);

                    return RedirectToAction("Login");
                }
                else
                {
                    ViewBag.RegisterMessage = "This email id is already registered";
                    return View();
                }
                
            }
            else
            {
                ViewBag.RegisterMessage = "Couldn't Register you, try again later";
                ModelState.AddModelError("RegisterError","Couldn't Register you, try again later");
                return View();
            }                
        }

        [HttpGet]
        public ActionResult Login()
        {
            return View();

        }
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Login(LoginViewModel loginViewModel)
        {
            if (ModelState.IsValid)
            {
                loginViewModel.Password = SHA256HashGenerator.GenerateHash(loginViewModel.Password);
                UserViewModel user = _userService.GetUsersByEmailAndPassword
                    (loginViewModel.Email,loginViewModel.Password);

                if (user != null)
                {
                    // redirect to admin area later

                    Session["CurrentUserID"] = user.UserID;
                    Session["CurrentUserName"] = user.Name;
                    Session["CurrentUserEmail"] = user.Email;
                    Session["CurrentUserMobile"] = user.Mobile;
                    Session["CurrentUserIsAdmin"] = user.IsAdmin;
                    Session["CurrentUserPassword"] = user.Password;

                    return RedirectToAction("Index", "Home");
                }
                else
                {
                    ViewBag.LoginMessage = "Invalid username or password";
                    ModelState.AddModelError("LoginError", "Invalid username or password");
                    return View();
                }
            }
            else
            {
                ViewBag.LoginMessage = "Invalid username or password";
                ModelState.AddModelError("LoginError", "Invalid username or password");
                return View();
            }
            
        }

        public ActionResult LogOut()
        {
            Session.Abandon();
            return RedirectToAction("Index", "Home");
        }

        [HttpGet]
        [UserAuthorizationFilter]
        public ActionResult ChangeProfile()
        {
            UserViewModel userViewModel = new UserViewModel();

            userViewModel.UserID = Session["CurrentUserID"] != null ? (int)Session["CurrentUserID"] : 0;
            userViewModel.Name = Session["CurrentUserName"]?.ToString();
            userViewModel.Email = Session["CurrentUserEmail"]?.ToString();
            userViewModel.Mobile = Session["CurrentUserMobile"]?.ToString();

            return View(userViewModel);

        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult ChangeProfile(UserViewModel userViewModel)
        {
            if (ModelState.IsValid)
            {
                _userService.UpdateUser(userViewModel);
                UserViewModel user = _userService.GetUsersByUserID(userViewModel.UserID);
                Session["CurrentUserName"] = user.Name;
                Session["CurrentUserMobile"] = user.Mobile;
                return RedirectToAction("Index", "Home");
            }
            else
            {
                return View();
            }
        }

        [HttpGet]
        [UserAuthorizationFilter]
        public ActionResult ChangePassword()
        {
            RegisterViewModel registerViewModel = new RegisterViewModel()
            {
                UserID = Convert.ToInt32(Session["CurrentUserID"]),
                Name = Session["CurrentUserName"]?.ToString(),
                Email = Session["CurrentUserEmail"]?.ToString(),
                Mobile = Session["CurrentUserMobile"]?.ToString()
            };
             
            return View(registerViewModel);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult ChangePassword(RegisterViewModel registerViewModel)
        {
            if (ModelState.IsValid)
            {
                _userService.UpdateUserPassword(registerViewModel);
                return RedirectToAction("Index","Home");
            }
            else
            {
                return View();
            }                
        }
    }
}