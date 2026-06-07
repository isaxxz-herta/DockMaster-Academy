CREATE TABLE [dbo].[Lessons]
(
	[LessonID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [CourseID] INT NOT NULL, 
    [LessonTitle] NVARCHAR(50) NOT NULL, 
    [LessonContent] NVARCHAR(MAX) NOT NULL, 
    [VideoURL] NVARCHAR(50) NULL, 
    [LessonOrder] INT NOT NULL, 
    [CreatedDate] DATETIME NOT NULL DEFAULT GETDATE()
)
