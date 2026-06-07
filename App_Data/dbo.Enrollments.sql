CREATE TABLE [dbo].[Enrollments]
(
	[EnrollmentID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [UserID] INT NOT NULL, 
    [CourseID] INT NOT NULL, 
    [EnrollmentDate] DATETIME NOT NULL DEFAULT GETDATE(), 
    [EnrollmentStatus] NVARCHAR(50) NOT NULL
)
