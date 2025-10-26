Azure QR Code Infrastructure using Terraform & Azure Function

This project automates the provisioning of Azure resources using Terraform and deploys a QR Code Generator Function App built with Node.js.
It demonstrates end-to-end Infrastructure as Code (IaC) deployment and serverless function hosting using the Azure cloud platform.

🚀 Project Overview

The project consists of:

Terraform scripts to provision Azure resources:

Resource Group

Storage Account

App Service Plan

Linux-based Azure Function App

Node.js Function App (QR Code Generator) deployed using:

Azure Functions Core Tools

npm for local build and deployment

Tech Stack
Category	Tools/Tech
Cloud	Microsoft Azure
IaC	Terraform
Serverless	Azure Functions
Runtime	Node.js 20
Deployment	Azure Functions Core Tools + npm

1️⃣ Clone the repository
git clone https://github.com/erteqa786/azure-qr-code-infra.git
cd azure-qr-code-infra

2️⃣ Initialize Terraform
terraform init

3️⃣ Validate & apply infrastructure
terraform plan
terraform apply -auto-approve

4️⃣ Deploy the Azure Function

Once the infrastructure is ready:

cd function-app
npm install
func azure functionapp publish erteqa-function-qr

Secrets & Environment Variables

All sensitive information such as Azure credentials and connection strings are excluded via .gitignore.
They should be stored in environment variables or local scripts (e.g., var.sh), not committed to Git


<img width="1366" height="768" alt="Screenshot (148)" src="https://github.com/user-attachments/assets/c6c6c558-7d75-4528-81fd-a064a6cb51f4" />

🧪 API Testing with Postman

After successful deployment, the Function App exposes a REST API endpoint.
You can test the function using Postman or curl.

Example Endpoint:
https://erteqa-function-qr.azurewebsites.net/api/GenerateQRCode

✅ Validation

Verified 200 OK response in Postman

Valid QR code image generated and accessible from Azure Blob URL

Error handling tested for missing or invalid input
