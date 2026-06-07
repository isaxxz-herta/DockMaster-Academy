ALTER TABLE Questions
ADD CONSTRAINT FK_Questions_Assessments
FOREIGN KEY (AssessmentID)
REFERENCES Assessments(AssessmentID);