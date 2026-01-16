using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace StackOverflow.ApplicationLayer.ViewModels
{
    public class RegisterViewModel
    {
        public int UserID { get; set; }
        [Required(ErrorMessage ="Email is Required")]
        [EmailAddress(ErrorMessage ="Invalid Email")]
        [DisplayName("Email Address")]
        public string Email { get; set; }
        [Required(ErrorMessage = "Password is Required")]
        public string Password { get; set; }
        [Required(ErrorMessage = "Password confirmation is Required")]
        [Compare("Password",ErrorMessage ="Paswords do not match")]
        [DisplayName("Confirm Password")]
        public string PasswordConfirmation { get; set; }
        [Required(ErrorMessage = "Name is Mandatory")]
        [RegularExpression(@"^[A-za-z ]+$",ErrorMessage ="Invalid name")]
        public string Name { get; set; }
        [Required(ErrorMessage = "Mobile Number is Required")]
        public string Mobile { get; set; }
    }
}