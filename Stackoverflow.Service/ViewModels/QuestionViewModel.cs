using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Security.Permissions;
using System.Web;

namespace StackOverflow.ApplicationLayer.ViewModels
{
    public class QuestionViewModel
    {
        [Required]
        public int QuestionID { get; set; }
        [Required(ErrorMessage = "Question Description is Required")]
        [DisplayName("Question Title")]
        public string QuestionName { get; set; }
        [Required(ErrorMessage = "Question Name is Required")]
        [DisplayName("Question Description")]
        public string QuestionDescription { get; set; }
        [Required(ErrorMessage = "Please Select the Date")]
        public DateTime QuestionDateAndTime { get; set; }
        [Required(ErrorMessage = "User is Mandatory")]
        public int UserID { get; set; }
        [Required(ErrorMessage = "Category is Mandatory")]
        public int CategoryID { get; set; }
        [Required]
        public int VotesCount { get; set; } = 0;
        [Required]
        public int AnswersCount { get; set; } = 0;
        [Required]
        public int ViewsCount { get; set; } = 0;
        public UserViewModel User { get; set; }
        public CategoryViewModel Category { get; set; }
        public virtual List<AnswerViewModel> Answers { get; set; }
    }
}