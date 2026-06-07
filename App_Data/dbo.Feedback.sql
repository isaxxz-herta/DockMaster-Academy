CREATE TABLE [dbo].[Feedback]
(
	[FeedbackID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [UserID] INT NOT NULL, 
    [CourseID] INT NULL, 
    [FeedbackMessage] NVARCHAR(MAX) NOT NULL, 
    [FeedbackDate] DATETIME NOT NULL DEFAULT GETDATE()
)
