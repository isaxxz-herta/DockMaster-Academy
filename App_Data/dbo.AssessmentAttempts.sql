CREATE TABLE [dbo].[AssessmentAttempts]
(
	[AttemptID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [UserID] INT NOT NULL, 
    [AssessmentID] INT NOT NULL, 
    [Score] INT NOT NULL, 
    [TotalMarks] INT NOT NULL, 
    [AttemptDate] DATETIME NOT NULL DEFAULT GETDATE(), 
    [AttemptStatus] NVARCHAR(50) NOT NULL
)
