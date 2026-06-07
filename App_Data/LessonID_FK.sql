ALTER TABLE Assessments
ADD CONSTRAINT FK_Assessments_Lessons
FOREIGN KEY (LessonID)
REFERENCES Lessons(LessonID);