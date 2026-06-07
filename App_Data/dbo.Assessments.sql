CREATE TABLE [dbo].[Assessments]
(
	[AssessmentID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [LessonID] INT NOT NULL, 
    [AssessmentTitle] NVARCHAR(50) NOT NULL, 
    [AssessmentDescription] NVARCHAR(MAX) NULL, 
    [TotalMarks] INT NOT NULL, 
    [PassingMarks] INT NOT NULL, 
    [TimeLimitMinutes] INT NOT NULL, 
    [CreatedDate] NCHAR(10) NOT NULL DEFAULT GETDATE()
)
