using AutoMapper;
using Stackoverflow.Domain.Models;
using Stackoverflow.Domain.RepositoryInterfaces;
using Stackoverflow.Service.ServiceInterfaces;
using StackOverflow.ApplicationLayer.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Stackoverflow.Service.Services
{
    public class QuestionService : IQuestionService
    {
        private readonly IQuestionRepository _questionRepository;
        private readonly IMapper _mapper;

        public QuestionService(IQuestionRepository questionRepository, IMapper mapper)
        {
            _questionRepository = questionRepository;
            _mapper = mapper;
        }

        public void DeleteQuestion(int questionID)
        {
            _questionRepository.DeleteQuestion(questionID);
        }

        public List<QuestionViewModel> GetAllQuestions()
        {
            List<Question> questions = _questionRepository.GetAllQuestions();
            List<QuestionViewModel> questionViewModels = 
                _mapper.Map<List<QuestionViewModel>>(questions);
            return questionViewModels;
        }

        public QuestionViewModel GetQuestionByID(int questionID)
        {
            Question questions = _questionRepository.GetQuestionsByID(questionID);
            QuestionViewModel questionViewModels =
               _mapper.Map<QuestionViewModel>(questions);
            return questionViewModels;
        }

        public void InsertQuestion(QuestionViewModel questionViewModel)
        {
            Question question = _mapper.Map<Question>(questionViewModel);
            _questionRepository.InsertQuestion(question);
        }

        public void UpdateQuestionAnswersCount(int questionID, int answerCount)
        {
            _questionRepository.UpdateQuestionAnswersCount(questionID, answerCount);
        }

        public void UpdateQuestionDetails(QuestionViewModel questionViewModel)
        {
            Question question = _mapper.Map<Question>(questionViewModel);
            _questionRepository.UpdateQuestionDetails(question);
        }

        public void UpdateQuestionViewsCount(int questionID, int viewCount)
        {
            _questionRepository.UpdateQuestionsViewsCount(questionID, viewCount);
        }

        public void UpdateQuestionVotesCount(int questionID, int voteCount)
        {
            _questionRepository.UpdateQuestionVotesCount(questionID, voteCount);
        }
    }
}
