# DockMaster Academy

A comprehensive Learning Management System (LMS) built with ASP.NET Web Forms that enables organizations to create, manage, and deliver online courses with assessment and tracking capabilities.

## Overview

DockMaster Academy is a full-featured educational platform that provides administrators with powerful tools to manage courses, lessons, questions, and assessments, while students can enroll, learn, take quizzes, and track their progress.

## Features

### Admin Panel
- **User Management**: Create, edit, and manage user accounts
- **Course Management**: Create and manage courses with detailed content
- **Lesson Management**: Organize lessons within courses
- **Question Bank**: Build and manage question libraries for assessments
- **Assessment Management**: Create quizzes and exams with various question types
- **Performance Tracking**: Monitor student progress and assessment attempts
- **Feedback System**: View and manage student feedback
- **Certificate Management**: Award and track certificates

### Student Portal
- **Course Enrollment**: Browse and enroll in available courses
- **Learning Interface**: Access course materials and lessons
- **Assessments**: Take quizzes and assessments
- **Progress Tracking**: View personal learning progress
- **Certificates**: View earned certificates

## Technology Stack

- **Framework**: ASP.NET Web Forms (.NET Framework 4.7.2)
- **Language**: C#
- **Database**: SQL Server LocalDB / SQL Server
- **Frontend**: HTML, CSS (Bootstrap), JavaScript
- **ORM**: ADO.NET

## Project Structure

```
WAPPG30Assignment/
├── Admin/                      # Administrative pages and functionality
├── Member/                     # Student/Member portal pages
├── Public/                     # Public-facing pages
├── Content/                    # CSS and styling files
├── CSS/                        # Additional stylesheets
├── Images/                     # Image assets and thumbnails
├── App_Data/                   # Database files and SQL scripts
├── App_Start/                  # Application configuration
├── Scripts/                    # JavaScript files
└── Site.Master                 # Master page template
```

## Getting Started

### Prerequisites
- Visual Studio 2015 or higher
- .NET Framework 4.7.2
- SQL Server LocalDB or SQL Server
- IIS Express (included with Visual Studio)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/isaxxz-herta/DockMaster-Academy.git
   ```

2. **Open the project**
   - Open `WAPPG30Assignment.sln` in Visual Studio

3. **Restore NuGet packages**
   - Visual Studio will automatically restore packages, or run:
   ```bash
   nuget restore
   ```

4. **Configure the database**
   - The application uses SQL Server LocalDB by default
   - Connection string is configured in `Web.config`
   - Run the SQL scripts in `App_Data/` folder to set up the database:
     - Create tables: `dbo.*.sql` files
     - Create relationships: `*_FK.sql` files
     - Insert data: `INSERT *.sql` files

5. **Build and run**
   - Press `F5` or click the Run button in Visual Studio
   - The application will start on `https://localhost:44391`

## Database Schema

The application includes the following main entities:
- **Users**: System users with role-based access
- **Roles**: User roles (Admin, Student, etc.)
- **Courses**: Learning courses
- **Lessons**: Course lessons and content
- **Questions**: Assessment questions
- **Assessments**: Quizzes and exams
- **Enrollments**: Course enrollments
- **AssessmentAttempts**: Student quiz attempts
- **Feedback**: Student feedback submissions
- **Achievements**: Student achievements and milestones
- **Certificates**: Course completion certificates

## Key Pages

### Admin Section
- `AdminDashboard.aspx` - Main admin dashboard
- `AdminLogin.aspx` - Admin authentication
- `ManageUsers.aspx` - User management interface
- `ManageCourses.aspx` - Course administration
- `ManageLessons.aspx` - Lesson management
- `ManageQuestions.aspx` - Question bank management
- `ManageAssessments.aspx` - Assessment creation and management
- `ViewFeedback.aspx` - Student feedback review

### Member Section
- Student course access and enrollment pages
- Learning and assessment interfaces

### Public Section
- Homepage and public information pages

## Configuration

### Web.config
Main configuration file containing:
- Database connection strings
- Application settings
- Security configuration

Database connection string:
```xml
<add name="DockMasterDB" 
     connectionString="Data Source=(LocalDB)\MSSQLLocalDB;
        AttachDbFilename=|DataDirectory|\DockMasterDB.mdf;
        Integrated Security=True" 
     providerName="System.Data.SqlClient" />
```

## Development

### Running in Debug Mode
- Press `F5` in Visual Studio
- Set breakpoints and debug as needed
- Use the browser's developer tools for frontend debugging

### Building for Release
- Select Release configuration
- Build the solution
- Deploy the output to your hosting environment

## Contributing

To contribute to this project:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is part of the WAPPG30 Assignment.

## Support

For issues, questions, or suggestions, please open an issue on GitHub.

## Author

**isaxxz-herta**

---

**Last Updated**: 2026-06-08
