<div align="center">

<h2>Azure DevOps ➜ Azure AKS (Terraform)</h2>

<p>
  <img alt="Terraform" src="https://img.shields.io/badge/Terraform-1.5%2B-7B42BC?logo=terraform&logoColor=white" />
  <img alt="Azure" src="https://img.shields.io/badge/Azure-Subscription-0078D4?logo=microsoft-azure&logoColor=white" />
  <img alt="AKS" src="https://img.shields.io/badge/AKS-Managed%20Kubernetes-0078D4?logo=kubernetes&logoColor=white" />
  <img alt="Azure DevOps" src="https://img.shields.io/badge/Azure%20DevOps-Repos%20%26%20Pipelines-0078D7?logo=azure-devops&logoColor=white" />
  <img alt="ACR" src="https://img.shields.io/badge/ACR-Container%20Registry-0078D4?logo=docker&logoColor=white" />
</p>

</div>

![Azure DevOps to AKS architecture](./aks_azuredevops.PNG)

🚀 Excited to share my latest project deploying a modern cloud-native environment on Microsoft Azure!

Using Terraform and following best practices (modularization, remote backend for state management, etc.), I built an AKS cluster integrated with a CI/CD pipeline on Azure DevOps.

🔹 Key Highlights

- Infrastructure as Code (IaC): Automated provisioning of VNet, AKS, ACR, and supporting resources.
- CI/CD Pipeline: Azure Repos + Azure Pipelines for continuous integration and delivery into AKS.
- Application Deployment: Exposed via NGINX Ingress Controller and Azure Load Balancer.
- Observability: Integrated Prometheus and Grafana for monitoring and visualization.
- DNS & Exposure: Configured Azure DNS to provide seamless access to the deployed application.

This project demonstrates a complete end-to-end DevOps workflow:
✅ Infrastructure provisioning with Terraform
✅ Container image management with ACR
✅ Secure, automated deployments with Azure DevOps
✅ Monitoring and insights with Prometheus + Grafana
✅ Scalable, production-ready application delivery with AKS + Ingress

💡 With this setup, teams can achieve faster releases, improved visibility, and reliable scalability on Azure.