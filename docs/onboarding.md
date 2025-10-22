# Onboarding Instructions for Security Training Project

Welcome to the Security Training Project! This document provides essential onboarding instructions for new team members. 

## Getting Started

1. **Clone the Repository**
   To get started, clone the repository to your local machine using the following command:
   ```
   git clone https://github.com/your-username/security-training.git
   ```

2. **Install Dependencies**
   Navigate to the project directory and install the necessary dependencies. Depending on the service you will be working on (Java, Python, or Go), follow the respective instructions:

   - **Java Service**
     - Navigate to `labs/java-service`
     - Run:
       ```
       mvn install
       ```

   - **Python Service**
     - Navigate to `labs/python-service`
     - Run:
       ```
       pip install -r requirements.txt
       ```

   - **Go Service**
     - Navigate to `labs/go-service`
     - Run:
       ```
       go mod tidy
       ```

3. **Set Up Docker**
   Ensure you have Docker installed on your machine. You can run the services using Docker by navigating to the respective service directory and executing:
   ```
   docker build -t your-service-name .
   docker run -p 8080:8080 your-service-name
   ```

4. **Access the Application**
   Once the service is running, you can access it at `http://localhost:8080`.

## Development Environment

- **IDE Setup**
  We recommend using an IDE such as IntelliJ IDEA for Java, PyCharm for Python, or Visual Studio Code for Go. Ensure you have the necessary plugins installed for linting and formatting.

- **Version Control**
  Make sure to commit your changes frequently and push them to the main branch. Use meaningful commit messages to describe your changes.

## Collaboration Tools

- **Communication**
  We use Slack for team communication. Join the relevant channels for your project.

- **Project Management**
  Jira is used for task management. Familiarize yourself with the project board and the current tasks assigned to you.

## Security Practices

- Always follow secure coding practices.
- Regularly review code for vulnerabilities.
- Participate in security training sessions and workshops.

## Resources

- [Project Documentation](./README.md)
- [Curriculum](./curriculum.md)
- [Team Playbook](./team-playbook.md)

Welcome aboard! We are excited to have you on the team and look forward to your contributions.