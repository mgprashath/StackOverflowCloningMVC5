using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace StackOverflow.ApplicationLayer.ViewModels
{
    public class AnswerViewModel
    {
        [Required]
        public int AnswerID { get; set; }
        [Required(ErrorMessage = "Answer Is Required")]
        [DisplayName("Answer")]
        public string AnswerText { get; set; }
        public DateTime AnswerDateAndTime { get; set; } = DateTime.Now;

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

        public int QUserId { get; set; }
        public string QUser { get; set; }

        [DisplayName("Category Name")]
        public string CategoryName { get; set; }

        [Required]
        public int UserID { get; set; }
        [Required]
        public int VotesCount { get; set; }
        public virtual UserViewModel User{ get; set; }
        public virtual List<VoteViewModel> Votes{ get; set; }
        public int CurrentUserVoteType { get; set; }
    }
}