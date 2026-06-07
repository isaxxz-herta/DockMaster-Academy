CREATE TABLE [dbo].[Courses]
(
	[CourseID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [CourseTitle] NVARCHAR(50) NOT NULL, 
    [CourseDescription] NVARCHAR(MAX) NOT NULL, 
    [InstructorName] NVARCHAR(50) NOT NULL, 
    [DifficultyLevel] NVARCHAR(50) NOT NULL, 
    [EstimatedDuration] NVARCHAR(50) NOT NULL, 
    [ThumbnailPath] NVARCHAR(50) NULL, 
    [PublishStatus] NVARCHAR(50) NOT NULL, 
    [CreatedDate] DATETIME NOT NULL DEFAULT GETDATE(), 
    CONSTRAINT [PK_Table] PRIMARY KEY ([CourseID])
)
