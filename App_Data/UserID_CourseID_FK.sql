ALTER TABLE Enrollments
ADD CONSTRAINT FK_Enrollments_Users
FOREIGN KEY (UserID)
REFERENCES Users(UserID);

ALTER TABLE Enrollments
ADD CONSTRAINT FK_Enrollments_Courses
FOREIGN KEY (CourseID)
REFERENCES Courses(CourseID);