ALTER TABLE AssessmentAttempts
ADD CONSTRAINT FK_AssessmentAttempts_Users
FOREIGN KEY (UserID)
REFERENCES Users(UserID);

ALTER TABLE AssessmentAttempts
ADD CONSTRAINT FK_AssessmentAttempts_Assessments
FOREIGN KEY (AssessmentID)
REFERENCES Assessments(AssessmentID);