using Stackoverflow.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Domain.RepositoryInterfaces
{
    public interface ICategoryRepository
    {
        void InsertCategory(Category category);
        void UpdateCategory(Category category);
        void DeleteCategory(int CategoryID);
        List<Category> GetCategories();
        Category GetCategoriesByID(int CategoryID);
    }
}
