CREATE TABLE [dbo].[Certificates]
(
	[CertificateID] INT NOT NULL PRIMARY KEY IDENTITY, 
    [UserID] INT NOT NULL, 
    [CourseID] INT NOT NULL, 
    [CertificateCode] NVARCHAR(50) NOT NULL, 
    [IssueDate] DATETIME NOT NULL DEFAULT GETDATE()
)
