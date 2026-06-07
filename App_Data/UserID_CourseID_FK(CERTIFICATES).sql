ALTER TABLE Certificates
ADD CONSTRAINT FK_Certificates_Users
FOREIGN KEY (UserID)
REFERENCES Users(UserID);

ALTER TABLE Certificates
ADD CONSTRAINT FK_Certificates_Courses
FOREIGN KEY (CourseID)
REFERENCES Courses(CourseID);