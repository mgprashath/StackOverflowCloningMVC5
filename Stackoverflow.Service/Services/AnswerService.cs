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
    public class AnswerService : IAnswerService
    {
        private readonly IAnswerRepository _answerRepository;
        private readonly IQuestionRepository _questionRepository;
        private readonly IVoteRepository _voteRepository;
        private readonly IMapper _mapper;

        public AnswerService(IAnswerRepository answerRepository, 
            IQuestionRepository questionRepository, 
            IVoteRepository voteRepository, IMapper mapper)
        {
            _answerRepository = answerRepository;
            _questionRepository = questionRepository;
            _voteRepository = voteRepository;
            _mapper = mapper;
        }
        public void DeleteAnswer(AnswerViewModel answer)
        {
            _answerRepository.DeleteAnswer(answer.AnswerID);
            _questionRepository.UpdateQuestionAnswersCount(answer.QuestionID, -1);
        }

        public AnswerViewModel GetAnswerByAnswerID(int answerID)
        {
            Answer answer = _answerRepository.GetAnswerByAnswerID(answerID);
            AnswerViewModel answerViewModel = _mapper.Map<AnswerViewModel>(answer);
            return answerViewModel;
        }

        public List<AnswerViewModel> GetAnswerByQuestionID(int questionID)
        {
            List<Answer> answers = _answerRepository.GetAnswerByQuestionID(questionID);
            List<AnswerViewModel> answerViewList = 
                _mapper.Map<List<AnswerViewModel>>(answers);
            return answerViewList;
        }

        public void InsertAnswer(AnswerViewModel answerViewModel)
        {
            Answer answer = _mapper.Map<Answer>(answerViewModel);
            _answerRepository.InsertAnswer(answer);
            _questionRepository.UpdateQuestionAnswersCount(answerViewModel.QuestionID, 1);
        }

        public void UpdateAnswer(AnswerViewModel answerViewModel)
        {
            Answer answer = _mapper.Map<Answer>(answerViewModel);
            _answerRepository.UpdateAnswer(answer);
        }

        public void UpdateAnswerVoteCount(AnswerViewModel answerViewModel, int voteCount)
        {
            _answerRepository.UpdateAnswerVoteCount(answerViewModel.AnswerID, voteCount);
            _questionRepository.UpdateQuestionVotesCount(answerViewModel.QuestionID, voteCount);
            _voteRepository.UpdateVote(answerViewModel.AnswerID,answerViewModel.UserID,voteCount);
        }
    }
}
