CREATE TABLE [dbo].[Achievements]
(
	[AchievementID] INT NOT NULL PRIMARY KEY, 
    [UserID] INT NOT NULL, 
    [AchievementTitle] NVARCHAR(50) NOT NULL, 
    [AchievementDescription] NVARCHAR(MAX) NULL, 
    [AchievementDate] DATETIME NOT NULL DEFAULT GETDATE()
)
