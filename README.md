# Azure DevOps Slack Automation — Solution Architecture

![Azure Pipelines](https://img.shields.io/badge/Azure_Pipelines-YAML-0078D4?style=for-the-badge&logo=azuredevops)
![Slack](https://img.shields.io/badge/ChatOps-Slack_Webhook-4A154B?style=for-the-badge&logo=slack)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

Event-driven **Azure DevOps CI Workflow** that triggers on GitHub push, retrieves `SLACK_WEBHOOK_URL` from Azure DevOps Variable Group (`slack-secrets`), and delivers real-time build & validation notifications to Slack (`#project-work-for-certification`).

## Solution Architecture

```mermaid
flowchart LR
    Dev["Developer"] -->|1. Push Code| GH["GitHub Repository (azure-devops-slack-automation)"]
    GH -->|2. Webhook Trigger| AzDo["Azure Pipeline (azure-pipelines.yml)"]
    AzDo -->|3. Retrieve Secret| VG["Variable Group (slack-secrets: SLACK_WEBHOOK_URL)"]
    AzDo -->|4. HTTPS POST JSON| Hook["Slack Incoming Webhook"]
    Hook -->|5. Deliver Notification| Slack["Slack Channel (#project-work-for-certification)"]
```

## Quick Start

1. Create a Variable Group named `slack-secrets` in Azure DevOps with secret variable `SLACK_WEBHOOK_URL`.
2. Connect this GitHub repository to Azure Pipelines using `azure-pipelines.yml`.
3. Push a commit to `main` to trigger validation and Slack notification.
