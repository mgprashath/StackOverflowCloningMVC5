using Stackoverflow.Domain.Models;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.ServiceInterfaces
{
    public interface ICategoryService
    {
        void InsertCategory(CategoryViewModel categoryViewModel);
        void UpdateCategory(CategoryViewModel categoryViewModel);
        void DeleteCategory(int CategoryID);
        List<CategoryViewModel> GetCategories();
        CategoryViewModel GetCategoriesByID(int CategoryID);
    }
}
