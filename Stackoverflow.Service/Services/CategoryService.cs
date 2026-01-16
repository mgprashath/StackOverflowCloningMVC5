using Stackoverflow.Domain.Models;
using Stackoverflow.Domain.RepositoryInterfaces;
using Stackoverflow.Service.ServiceInterfaces;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using AutoMapper;

namespace Stackoverflow.Service.Services
{
    public class CategoryService : ICategoryService
    {
        private readonly ICategoryRepository _categoryRepository;
        private readonly IMapper _mapper;

        public CategoryService(ICategoryRepository categoryRepository, IMapper mapper)
        {
            _categoryRepository = categoryRepository;
            _mapper = mapper;
        }
        public void DeleteCategory(int CategoryID)
        {
            _categoryRepository.DeleteCategory(CategoryID);
        }

        public List<CategoryViewModel> GetCategories()
        {
            List<Category> categories = _categoryRepository.GetCategories();
            List<CategoryViewModel> categoryList = _mapper
                .Map<List<CategoryViewModel>>(categories);
            return categoryList;
        }

        public CategoryViewModel GetCategoriesByID(int CategoryID)
        {
            Category category = _categoryRepository.GetCategoriesByID(CategoryID);
            CategoryViewModel categoryView = _mapper .Map<CategoryViewModel>(category);
            return categoryView;
        }

        public void InsertCategory(CategoryViewModel categoryViewModel)
        {
            Category category = _mapper.Map<Category>(categoryViewModel);
            _categoryRepository.InsertCategory(category);
        }

        public void UpdateCategory(CategoryViewModel categoryViewModel)
        {
            Category category = _mapper.Map<Category>(categoryViewModel);
            _categoryRepository.UpdateCategory(category);
        }
    }
}
