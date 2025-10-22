# Security Training Project

## Overview
The Security Training Project is designed to provide a comprehensive introduction to security principles while enhancing programming skills in Java, Python, or Golang. This project leverages cloud platforms, primarily AWS, and incorporates modern infrastructure as code practices using Terraform. It also emphasizes the importance of CI/CD pipelines through GitHub Actions, Jenkins, and ArgoCD, alongside containerization technologies like Docker and Kubernetes.

## Setup Instructions
1. **Clone the Repository**
   ```bash
   git clone https://github.com/yourusername/security-training.git
   cd security-training
   ```

2. **Install Dependencies**
   - For Java service:
     ```bash
     cd labs/java-service
     mvn install
     ```
   - For Python service:
     ```bash
     cd labs/python-service
     pip install -r requirements.txt
     ```
   - For Go service:
     ```bash
     cd labs/go-service
     go mod tidy
     ```

3. **Build Docker Images**
   - For Java service:
     ```bash
     docker build -t java-service labs/java-service
     ```
   - For Python service:
     ```bash
     docker build -t python-service labs/python-service
     ```
   - For Go service:
     ```bash
     docker build -t go-service labs/go-service
     ```

4. **Deploy Infrastructure**
   - Navigate to the `infra/terraform` directory and run:
     ```bash
     terraform init
     terraform apply
     ```

5. **Run the Application**
   - Use Docker Compose to run the application:
     ```bash
     cd docker
     docker-compose up
     ```

## Usage Guidelines
- Follow the curriculum outlined in the `docs/curriculum.md` for structured learning.
- Refer to `docs/onboarding.md` for onboarding new team members.
- Utilize the `docs/team-playbook.md` for collaboration practices.
- Monitor application performance and errors using the observability tools configured in the `observability` directory.

## Collaboration
This project encourages teamwork and collaboration. Use the templates in `collaboration/jira-templates` for task management and document meeting notes in `collaboration/meeting-notes`.

## Contributing
Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License
This project is licensed under the MIT License. See the LICENSE file for more details.