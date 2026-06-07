INSERT INTO Courses
(CourseTitle, CourseDescription, InstructorName, DifficultyLevel, EstimatedDuration, ThumbnailPath, PublishStatus)

VALUES
('Docker Fundamentals',
'Learn Docker basics including images, containers, and container lifecycle.',
'Daniel Tan',
'Beginner',
'4 Weeks',
'~/Images/CourseThumbnails/dockerfundamentals.jpg',
'Published'),

('Docker CLI Essentials',
'Master common Docker CLI commands for container management.',
'Sarah Lim',
'Beginner',
'3 Weeks',
'~/Images/CourseThumbnails/dockercli.jpg',
'Published'),

('Docker Compose Essentials',
'Learn multi-container application deployment using Docker Compose.',
'Michael Lee',
'Intermediate',
'5 Weeks',
'~/Images/CourseThumbnails/dockercompose.jpg',
'Published'),

('Docker Networking',
'Understand bridge networks, overlays, and container communication.',
'Alicia Wong',
'Intermediate',
'4 Weeks',
'~/Images/CourseThumbnails/dockernetworking.jpg',
'Published'),

('Container Deployment Strategies',
'Deploy and manage containerized applications efficiently.',
'Jason Teo',
'Advanced',
'6 Weeks',
'~/Images/CourseThumbnails/deployment.jpg',
'Published'),

('Docker Security Best Practices',
'Secure Docker environments and containerized workloads.',
'Emily Ng',
'Advanced',
'5 Weeks',
'~/Images/CourseThumbnails/security.jpg',
'Published'),

('Kubernetes Basics',
'Introduction to Kubernetes architecture and orchestration concepts.',
'Kevin Chan',
'Intermediate',
'6 Weeks',
'~/Images/CourseThumbnails/kubernetes.jpg',
'Published'),

('CI CD Pipelines',
'Automate testing and deployment workflows using CI CD concepts.',
'Rachel Ong',
'Intermediate',
'4 Weeks',
'~/Images/CourseThumbnails/cicd.jpg',
'Published'),

('Linux for Containers',
'Essential Linux skills for working with containers and servers.',
'Andrew Lim',
'Beginner',
'5 Weeks',
'~/Images/CourseThumbnails/linux.jpg',
'Published'),

('Monitoring and Logging',
'Monitor containers and analyze application logs effectively.',
'Samantha Ho',
'Intermediate',
'4 Weeks',
'~/Images/CourseThumbnails/monitoring.jpg',
'Published');

SELECT COUNT(*) FROM Lessons

INSERT INTO Lessons
(CourseID, LessonTitle, LessonContent, VideoURL, LessonOrder)

VALUES

-- Course 13 Docker Fundamentals
(13, 'Introduction to Docker',
'Learn what Docker is and why containers are important.',
'https://www.youtube.com/watch?v=fqMOX6JJhGo',
1),

(13, 'Docker Images and Containers',
'Understand Docker images and container lifecycle management.',
'https://www.youtube.com/watch?v=3c-iBn73dDE',
2),

(13, 'Running Your First Container',
'Practice running and managing Docker containers.',
'https://www.youtube.com/watch?v=pTFZFxd4hOI',
3),

-- Course 14 Docker CLI
(14, 'Basic Docker Commands',
'Learn essential Docker CLI commands.',
'https://www.youtube.com/watch?v=YFl2mCHdv24',
1),

(14, 'Managing Containers',
'Start stop inspect and remove containers.',
'https://www.youtube.com/watch?v=iqqDU2crIEQ',
2),

(14, 'Working with Docker Images',
'Pull build and manage Docker images.',
'https://www.youtube.com/watch?v=SnSH8Ht3MIc',
3),

-- Course 15 Docker Compose
(15, 'Introduction to Docker Compose',
'Understand multi container orchestration.',
'https://www.youtube.com/watch?v=HG6yIjZapSA',
1),

(15, 'Compose YAML Files',
'Learn Docker Compose configuration syntax.',
'https://www.youtube.com/watch?v=Qw9zlE3t8Ko',
2),

(15, 'Running Multi Container Apps',
'Deploy applications using Docker Compose.',
'https://www.youtube.com/watch?v=DM65_JyGxCo',
3),

-- Course 16 Networking
(16, 'Docker Network Basics',
'Understand Docker networking concepts.',
'https://www.youtube.com/watch?v=bKFMS5C4CG0',
1),

(16, 'Container Communication',
'Enable communication between containers.',
'https://www.youtube.com/watch?v=6v_BDHIgOY8',
2),

(16, 'Overlay Networks',
'Explore Docker overlay networks.',
'https://www.youtube.com/watch?v=9zUHg7xjIqQ',
3),

-- Course 17 Deployment
(17, 'Deployment Fundamentals',
'Understand deployment workflows.',
'https://www.youtube.com/watch?v=bhBSlnQcq2k',
1),

(17, 'Scaling Containers',
'Scale applications using replicas.',
'https://www.youtube.com/watch?v=Ks0g7i9kF6E',
2),

(17, 'Deployment Strategies',
'Blue green and rolling deployments.',
'https://www.youtube.com/watch?v=lXv3wiDhTBY',
3),

-- Course 18 Security
(18, 'Docker Security Basics',
'Learn Docker security fundamentals.',
'https://www.youtube.com/watch?v=KINjI1tlo2w',
1),

(18, 'Container Isolation',
'Understand namespaces and isolation.',
'https://www.youtube.com/watch?v=wxg_5sk6CDA',
2),

(18, 'Image Vulnerability Scanning',
'Scan images for vulnerabilities.',
'https://www.youtube.com/watch?v=9weGi0csBZM',
3),

-- Course 19 Kubernetes
(19, 'Introduction to Kubernetes',
'Learn Kubernetes architecture basics.',
'https://www.youtube.com/watch?v=X48VuDVv0do',
1),

(19, 'Pods and Deployments',
'Understand pods and deployments.',
'https://www.youtube.com/watch?v=Ph6x4Qp0q7M',
2),

(19, 'Kubernetes Services',
'Expose applications using services.',
'https://www.youtube.com/watch?v=T4Z7visMM4E',
3),

-- Course 20 CI CD
(20, 'CI CD Fundamentals',
'Learn CI CD concepts and workflows.',
'https://www.youtube.com/watch?v=1er2cjUq1UI',
1),

(20, 'Automated Testing',
'Implement automated testing pipelines.',
'https://www.youtube.com/watch?v=R8_veQiYBjI',
2),

(20, 'Deployment Automation',
'Automate deployments using CI CD.',
'https://www.youtube.com/watch?v=scEDHsr3APg',
3),

-- Course 21 Linux
(21, 'Linux Terminal Basics',
'Learn Linux terminal commands.',
'https://www.youtube.com/watch?v=ZtqBQ68cfJc',
1),

(21, 'Linux File Permissions',
'Understand Linux permissions.',
'https://www.youtube.com/watch?v=iwolPf6kN-k',
2),

(21, 'Linux Processes',
'Manage Linux processes and services.',
'https://www.youtube.com/watch?v=8hEyhs3OV1w',
3),

-- Course 22 Monitoring
(22, 'Monitoring Fundamentals',
'Introduction to monitoring concepts.',
'https://www.youtube.com/watch?v=6stlCkUDG_s',
1),

(22, 'Container Logging',
'Manage logs from containerized applications.',
'https://www.youtube.com/watch?v=2C4M9dl4gwc',
2),

(22, 'Monitoring Tools',
'Explore monitoring and observability tools.',
'https://www.youtube.com/watch?v=h4Sl21AKiDg',
3);

SELECT LessonID, LessonTitle FROM Lessons

INSERT INTO Assessments
(LessonID, AssessmentTitle, AssessmentDescription, TotalMarks, PassingMarks, TimeLimitMinutes)

VALUES

(27,
'Docker Fundamentals Assessment',
'Assessment covering Docker fundamentals and containers.',
8,
5,
20),

(30,
'Docker CLI Assessment',
'Assessment covering Docker CLI commands and image management.',
8,
5,
20),

(33,
'Docker Compose Assessment',
'Assessment covering Docker Compose concepts.',
8,
5,
20),

(36,
'Docker Networking Assessment',
'Assessment covering Docker networking concepts.',
8,
5,
20),

(39,
'Container Deployment Assessment',
'Assessment covering deployment strategies.',
8,
5,
20),

(42,
'Docker Security Assessment',
'Assessment covering Docker security concepts.',
8,
5,
20),

(45,
'Kubernetes Basics Assessment',
'Assessment covering Kubernetes architecture.',
8,
5,
20),

(48,
'CI CD Assessment',
'Assessment covering CI CD workflows.',
8,
5,
20),

(51,
'Linux Fundamentals Assessment',
'Assessment covering Linux basics.',
8,
5,
20),

(54,
'Monitoring and Logging Assessment',
'Assessment covering monitoring and observability.',
8,
5,
20);

SELECT AssessmentID, AssessmentTitle FROM Assessments

INSERT INTO Questions
(AssessmentID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, QuestionOrder, Marks)

VALUES

-- Assessment 15 Docker Fundamentals
(15,'What is Docker primarily used for?','Containerization','Video Editing','Gaming','Networking','A',1,2),
(15,'Which command runs a Docker container?','docker run','docker build','docker push','docker pull','A',2,2),
(15,'What is a Docker image?','Container blueprint','Virtual machine','Database','Server','A',3,2),
(15,'Which company created Docker?','Docker Inc','Microsoft','Google','Amazon','A',4,2),

-- Assessment 16 Docker CLI
(16,'Which command lists running containers?','docker ps','docker images','docker start','docker stop','A',1,2),
(16,'Which command removes a container?','docker rm','docker run','docker exec','docker logs','A',2,2),
(16,'Which command builds an image?','docker build','docker pull','docker rm','docker inspect','A',3,2),
(16,'Which command downloads images?','docker pull','docker build','docker exec','docker stats','A',4,2),

-- Assessment 17 Docker Compose
(17,'Docker Compose uses which file format?','YAML','JSON','XML','CSV','A',1,2),
(17,'Which command starts compose services?','docker-compose up','docker start','docker run','docker init','A',2,2),
(17,'Compose is used for?','Multi-container apps','Gaming','Databases only','Virtual machines','A',3,2),
(17,'Which file defines compose services?','docker-compose.yml','Dockerfile','config.json','compose.txt','A',4,2),

-- Assessment 18 Networking
(18,'Default Docker network type?','Bridge','Overlay','Host','None','A',1,2),
(18,'Which network spans multiple hosts?','Overlay','Bridge','Host','Local','A',2,2),
(18,'Containers communicate using?','Networks','USB','Bluetooth','RAM','A',3,2),
(18,'Which command lists networks?','docker network ls','docker ps','docker logs','docker pull','A',4,2),

-- Assessment 19 Deployment
(19,'Rolling deployment minimizes?','Downtime','Storage','RAM','CPU','A',1,2),
(19,'Scaling containers improves?','Availability','Music','Battery','Resolution','A',2,2),
(19,'Blue-green deployment uses?','Two environments','Two databases','Two users','Two CPUs','A',3,2),
(19,'Deployment automation improves?','Efficiency','Brightness','Volume','Latency only','A',4,2),

-- Assessment 20 Security
(20,'Container isolation improves?','Security','Graphics','Storage','Bandwidth','A',1,2),
(20,'Image scanning detects?','Vulnerabilities','Music','Games','Drivers','A',2,2),
(20,'Least privilege principle improves?','Security','Performance','Battery','Networking','A',3,2),
(20,'Namespaces are related to?','Isolation','Audio','Printing','USB','A',4,2),

-- Assessment 21 Kubernetes
(21,'Kubernetes manages?','Containers','Photos','Games','Emails','A',1,2),
(21,'Smallest Kubernetes unit?','Pod','Cluster','Node','Volume','A',2,2),
(21,'Kubernetes service exposes?','Applications','Printers','USB','RAM','A',3,2),
(21,'kubectl is used for?','Managing clusters','Gaming','Editing','Streaming','A',4,2),

-- Assessment 22 CI CD
(22,'CI stands for?','Continuous Integration','Container Isolation','Code Inspection','Central Instance','A',1,2),
(22,'CD often means?','Continuous Deployment','Container Design','Code Driver','Core Deployment','A',2,2),
(22,'CI CD improves?','Automation','Gaming','Storage','Audio','A',3,2),
(22,'Automated testing belongs to?','CI CD','Bluetooth','USB','Printing','A',4,2),

-- Assessment 23 Linux
(23,'Linux command to list files?','ls','cd','mkdir','rm','A',1,2),
(23,'chmod changes?','Permissions','Users','Storage','Audio','A',2,2),
(23,'pwd displays?','Current directory','Password','Port','Package','A',3,2),
(23,'Linux is primarily?','Operating System','Browser','Game','Database','A',4,2),

-- Assessment 24 Monitoring
(24,'Monitoring helps track?','System health','Games','Music','USB','A',1,2),
(24,'Logs are useful for?','Troubleshooting','Painting','Gaming','Charging','A',2,2),
(24,'Observability improves?','System visibility','Battery','Volume','Screen size','A',3,2),
(24,'Container metrics measure?','Performance','Wallpaper','Keyboard','Audio','A',4,2);

SELECT COUNT(*) FROM Questions