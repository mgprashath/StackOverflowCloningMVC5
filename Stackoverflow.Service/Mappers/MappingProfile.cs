using AutoMapper;
using Stackoverflow.Domain.Models;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.Mappers
{
    public class MappingProfile: Profile
    {
        public MappingProfile()
        {
            CreateMap<RegisterViewModel, User>()
                .ForMember(u => u.PasswordHash, u => u.Ignore())
                .ForMember(u => u.UserID, u => u.Ignore());
            CreateMap<User, UserViewModel>();
            CreateMap<Category, CategoryViewModel>();
            CreateMap<CategoryViewModel, Category>()
               .ForMember(u => u.CategoryID, u => u.Ignore());
            CreateMap<Answer, AnswerViewModel>();
            CreateMap<AnswerViewModel, Answer>();
            CreateMap<Question, QuestionViewModel>();
            CreateMap<QuestionViewModel, Question>();
            CreateMap<Vote, VoteViewModel>();
            CreateMap<VoteViewModel, Vote>()
               .ForMember(u => u.VoteID, u => u.Ignore());
        }
    }
}
