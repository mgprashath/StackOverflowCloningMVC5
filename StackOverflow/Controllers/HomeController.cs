using Stackoverflow.Service.ServiceInterfaces;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace StackOverflow.Controllers
{
    public class HomeController : Controller
    {
        private readonly IQuestionService _questionService;

        public HomeController(IQuestionService questionService)
        {
            _questionService = questionService;
        }
        public ActionResult Index(int pageNum = 1, int pageSize = 15)
        {
            List<QuestionViewModel> listQuestions = _questionService.GetAllQuestions();

            if (listQuestions != null)
            {
                int numOfQuestions = listQuestions.Count;
                int pageCount = (int)Math.Ceiling((double)numOfQuestions / pageSize);
                int skip = (pageNum - 1) * pageSize;
                listQuestions = listQuestions.Skip(skip).Take(pageSize).ToList();
                ViewBag.pageCount = pageCount;
                ViewBag.pageId = pageNum;
                ViewBag.pageSize = pageSize;
            }

            return View(listQuestions);
        }

        public ActionResult About()
        {
            return View();
        }

        public ActionResult Contact()
        {
            return View();
        }

        public ActionResult Search(string search, int pageNum = 1)
        {
            if (string.IsNullOrWhiteSpace(search))
            {
                TempData["Message"] = "Please enter a search term.";

                return RedirectToAction("Index");
            }

            search = search.Trim().ToLower();

            var questions = _questionService
                .GetAllQuestions()
                .Where(q =>
                    q.QuestionName.ToLower().Contains(search) ||
                    q.Category.CategoryName.ToLower().Contains(search)
                )
                .ToList();

            int numOfQuestions = questions.Count;
            int pageSize = 10;
            if (numOfQuestions > 0)
            {
                int pageCount = (int)Math.Ceiling((double)numOfQuestions / pageSize);
                ViewBag.pageCount = pageCount;
                ViewBag.pageId = pageNum;
                int skip = (pageNum - 1) * pageSize;

                questions = questions.Skip(skip).Take(pageSize).ToList();
            }

            return View(questions);
        }
    }
}