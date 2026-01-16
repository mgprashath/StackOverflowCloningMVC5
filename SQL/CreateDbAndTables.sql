create database StackOverflowDb
Use StackOverflowDb

Create Table Categories(
	CategoryID int primary key identity(1,1),
	CategoryName nvarchar(max)
)
go

Create table Users(
	UserID int primary key identity(1,1),
	Email nvarchar(max),
	PasswordHash nvarchar(max),
	Name nvarchar(max),
	Mobile nvarchar(Max),
	IsAdmin bit default(0)
)
go

create table Questions(
	QuestionID int primary key identity(1,1),
	QuestionName nvarchar(max),
	QuestionDateAndTiem datetime,
	UserID int references Users(UserID) on delete cascade,
	CategoryId int references Categories(CategoryID) on delete cascade,
	VotesCount int,
	AnswersCount int,
	ViewsCount int
)
go

create table Answers(
	AnswerID int primary key identity(1,1),
	AnswerText nvarchar(max),
	AnswerDateAndTime datetime,
	UserID int references Users(UserID),
	QuestionID int references Questions(QuestionID) on delete cascade,
	VotesCount int
)
go

Create table Votes(
	VoteID int primary key identity(1,1),
	UserID int references Users(UserID),
	AnswerID int references Answers(AnswerID) on delete cascade,
	VoteValue int
)
go