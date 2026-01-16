using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace StackOverflow.ApplicationLayer.ViewModels
{
    public class CategoryViewModel
    {
        [Required]
        public int CategoryID { get; set; }
        [Required(ErrorMessage ="Category is Required")]
        [DisplayName("Category Name")]
        public string CategoryName { get; set; }
    }
}