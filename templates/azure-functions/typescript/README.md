# Azure Functions TypeScript Template

## Overview
This template provides a standardized Azure Functions project using TypeScript with enterprise-level patterns and practices.

## Features
- TypeScript with strict configuration
- ESLint and Prettier for code quality
- Azure Application Insights integration
- Environment-based configuration
- Comprehensive logging
- Unit testing setup with Jest
- Docker support

## Getting Started

### Prerequisites
- Node.js 18+ LTS
- Azure Functions Core Tools
- Azure CLI

### Development Setup
```bash
npm install
npm run build
npm start
```

### Deployment
```bash
# Deploy to Azure
func azure functionapp publish <function-app-name>

# Or use Azure Developer CLI
azd up
```

## Project Structure
```
├── src/
│   ├── functions/          # Function implementations
│   ├── lib/               # Shared libraries
│   ├── types/             # TypeScript type definitions
│   └── utils/             # Utility functions
├── tests/                 # Unit tests
├── .vscode/              # VS Code configuration
├── host.json             # Functions host configuration
├── local.settings.json   # Local development settings
└── package.json          # Dependencies and scripts
```

## Configuration
Environment variables are managed through Azure App Settings or local.settings.json for local development.

## Testing
```bash
npm test
npm run test:coverage
```
