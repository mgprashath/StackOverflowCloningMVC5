using Stackoverflow.Service.ServiceInterfaces;
using StackOverflow.ApplicationLayer.ViewModels;
using StackOverflow.Filters;
using System;
using System.Collections.Generic;
using System.Deployment.Internal;
using System.Drawing.Printing;
using System.Linq;
using System.Runtime.InteropServices;
using System.Web;
using System.Web.Mvc;

namespace StackOverflow.Controllers
{
    public class QuestionController : Controller
    {
        private readonly IQuestionService _questionService;
        private readonly IAnswerService _answerService;
        private readonly ICategoryService _categoryService;
        private readonly IVoteService _voteService;

        public QuestionController(IQuestionService questionService,
            IAnswerService answerService, ICategoryService categoryService, 
            IVoteService voteService)
        {
            _questionService = questionService;
            _answerService = answerService;
            _categoryService = categoryService;
            _voteService = voteService;
        }

        public ActionResult ViewDetails(int id )
        {
            if (id <= 0)
                return RedirectToAction("Index");

            string sessionKey = $"ViewedQuestion_{id}";
            if (Session[sessionKey] == null)
            {
                _questionService.UpdateQuestionViewsCount(id, 1);
                Session[sessionKey] = true;
            }

            QuestionViewModel questionViewModel = _questionService.GetQuestionByID(id);
            return View(questionViewModel);
        }

        [UserAuthorizationFilter]
        public ActionResult PostQuestion()
        {
            ViewBag.Categories = _categoryService.GetCategories();

            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult PostQuestion(QuestionViewModel questionViewModel)
        {
            if (Session["CurrentUserID"] != null)
            {
                questionViewModel.UserID = Convert.ToInt32(Session["CurrentUserID"]);
                questionViewModel.QuestionDateAndTime = DateTime.Now;
                questionViewModel.VotesCount = 0;
                questionViewModel.ViewsCount = 0;

                if (ModelState.IsValid)
                    _questionService.InsertQuestion(questionViewModel);
                else
                    ModelState.AddModelError("X", "Invalid data");

                return RedirectToAction("Index", "Home");
            }
            return View();
        }


        [HttpPost]
        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult PostAnswer(AnswerViewModel answerViewModel)
        {
            if (Session["CurrentUserID"] !=null)
            {
                answerViewModel.AnswerID = 0;
                answerViewModel.UserID = Convert.ToInt32(Session["CurrentUserID"]);
                answerViewModel.AnswerDateAndTime = DateTime.Now;
                answerViewModel.VotesCount = 0;

                if (ModelState.IsValid)
                    _answerService.InsertAnswer(answerViewModel);
                else
                    ModelState.AddModelError("X","Invalid data");

                return RedirectToAction("ViewDetails", new { id = answerViewModel.QuestionID });
            }
            return View();
        }

        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult EditAnswer(AnswerViewModel answerViewModel)
        {
            return View(answerViewModel);
        }

        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult UpdateAnswer(AnswerViewModel answerViewModel)
        {
            if (Session["CurrentUserID"] != null)
            {
                answerViewModel.UserID = Convert.ToInt32(Session["CurrentUserID"]);
                answerViewModel.AnswerDateAndTime = DateTime.Now;
                answerViewModel.VotesCount = 0;

                if (ModelState.IsValid)
                    _answerService.UpdateAnswer(answerViewModel);
                else
                    ModelState.AddModelError("X", "Invalid data");

                return RedirectToAction("ViewDetails", new { id = answerViewModel.QuestionID });
            }
            return View();
        }

        [ValidateAntiForgeryToken]
        [UserAuthorizationFilter]
        public ActionResult UpdateVote(AnswerViewModel answerViewModel)
        {
            if (Session["CurrentUserID"] != null)
            {
                answerViewModel.UserID = Convert.ToInt32(Session["CurrentUserID"]);
                answerViewModel.AnswerDateAndTime = DateTime.Now;
                answerViewModel.VotesCount = 0;

                if (ModelState.IsValid)
                    _answerService.UpdateAnswerVoteCount(answerViewModel,1);
                else
                    ModelState.AddModelError("X", "Invalid data");

                return RedirectToAction("ViewDetails", new { id = answerViewModel.QuestionID });
            }
            return View();
        }
    }
}