CREATE TABLE [dbo].[Questions]
(
	[QuestionID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [AssessmentID] INT NOT NULL, 
    [QuestionText] NVARCHAR(MAX) NOT NULL, 
    [OptionA] NVARCHAR(50) NOT NULL, 
    [OptionB] NVARCHAR(50) NOT NULL, 
    [OptionC] NVARCHAR(50) NOT NULL, 
    [OptionD] NVARCHAR(50) NOT NULL, 
    [CorrectAnswer] NVARCHAR(50) NOT NULL, 
    [QuestionOrder] INT NOT NULL, 
    [Marks] INT NOT NULL, 
    [CreatedDate] DATETIME NOT NULL DEFAULT GETDATE()
)
