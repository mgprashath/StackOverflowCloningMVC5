using Stackoverflow.Domain.Data;
using Stackoverflow.Domain.Models;
using Stackoverflow.Domain.RepositoryInterfaces;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Repositories.Repository
{
    public class CategoryRepository: ICategoryRepository
    {
        private readonly StackOverflowDbContext _context;

        public CategoryRepository()
        {
            _context = new StackOverflowDbContext();
        }

        public void InsertCategory(Category category)
        {
            _context.Categories.Add(category);
            _context.SaveChanges();
        }

        public void UpdateCategory(Category category)
        {
            Category c = _context.Categories
                .FirstOrDefault(u => u.CategoryID == category.CategoryID);

            c.CategoryName=category.CategoryName;

            _context.SaveChanges();
        }
        public void DeleteCategory(int CategoryID)
        {
            Category category = _context.Categories
                .SingleOrDefault(c => c.CategoryID == CategoryID);

            if (category != null)
            {
                _context.Categories.Remove(category);
                _context.SaveChanges();
            }
        }
        public List<Category> GetCategories()
        {
            List<Category> categories = _context.Categories.ToList();

            return categories;
        }

        public Category GetCategoriesByID(int CategoryID)
        {
            Category category = _context.Categories
                .SingleOrDefault(u => u.CategoryID == CategoryID);

            return category;
        }


    }
}
