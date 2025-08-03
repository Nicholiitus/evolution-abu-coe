# Development Environment Configuration

## Overview
This document outlines the standardized development environment configuration for the Evolution ABU Center of Excellence.

## VS Code Configuration

### Settings Hierarchy
1. **Global Settings** - Applied to all VS Code instances
2. **Workspace Settings** - Applied to this specific workspace (`.vscode/settings.json`)
3. **Local Settings** - Developer-specific overrides (`.vscode/settings.local.json`)

### Key Configuration Areas

#### Editor Configuration
- **Format on Save**: Automatically formats code on save
- **Code Actions**: Organizes imports and fixes issues automatically
- **Rulers**: Visual guides at 80 and 120 characters
- **Tab Settings**: 2 spaces, consistent across all file types

#### Language-Specific Settings
- **TypeScript**: Relative imports, auto-imports enabled
- **JavaScript**: Consistent with TypeScript settings
- **Python**: Black formatter, pylint enabled
- **C#**: Format on save, semantic highlighting

#### Azure Integration
- **Azure Account**: Seamless Azure service integration
- **Azure Functions**: Optimized for function development
- **Bicep**: Infrastructure as Code support
- **AZD**: Azure Developer CLI integration

#### File Management
- **Exclusions**: Hides build artifacts and dependencies
- **Associations**: Proper syntax highlighting for Azure files
- **Nesting**: Groups related files together

## Debugging Configuration

### Available Debug Configurations
1. **Azure Functions (Node.js)** - Debug TypeScript Azure Functions
2. **Azure Functions (.NET)** - Debug C# Azure Functions
3. **Python Applications** - Debug Python scripts and applications
4. **React Applications** - Debug frontend React apps
5. **Container Applications** - Debug containerized applications

### Compound Configurations
- **Full Stack Debugging** - Debug both frontend and backend simultaneously

## Task Automation

### Build Tasks
- **Setup Workspace** - Initialize development environment
- **Install Dependencies** - Install packages across all projects
- **Build All Projects** - Compile/build all applications
- **Clean All Projects** - Remove build artifacts

### Azure Tasks
- **Azure Login** - Authenticate with Azure
- **AZD Initialize** - Initialize Azure Developer CLI
- **Deploy Infrastructure** - Provision Azure resources
- **Deploy Application** - Deploy application code
- **Full Deployment** - Complete infrastructure and application deployment

### Quality Tasks
- **Lint All Projects** - Run linting across codebase
- **Test All Projects** - Execute test suites
- **Format All Code** - Apply consistent formatting
- **Security Audit** - Check for security vulnerabilities

### Development Tasks
- **Create New Project** - Generate project from templates
- **Docker Build/Run** - Container operations

## Code Snippets

### Azure Functions
- HTTP triggers, Timer triggers, Service Bus triggers
- Proper error handling and logging patterns

### Infrastructure
- Bicep templates for common Azure resources
- Resource groups, storage accounts, function apps, container apps

### Application Code
- TypeScript classes and interfaces
- Async functions with error handling
- Express.js route handlers

## Extension Recommendations

### Essential Extensions
- **Azure Account** - Azure service integration
- **Azure Developer CLI** - Streamlined Azure development
- **Azure Functions** - Function development and debugging
- **Bicep** - Infrastructure as Code
- **GitHub Copilot** - AI-powered code assistance

### Language Extensions
- **TypeScript/JavaScript** - Enhanced language support
- **Python** - Python development tools
- **C#** - .NET development support
- **PowerShell** - Shell scripting support

### Development Tools
- **ESLint** - JavaScript/TypeScript linting
- **Prettier** - Code formatting
- **Docker** - Container development
- **Kubernetes** - Container orchestration

## Best Practices

### Workspace Organization
1. Use the provided folder structure
2. Follow naming conventions
3. Keep documentation up to date
4. Use templates for new projects

### Code Quality
1. Enable format on save
2. Use linting and type checking
3. Write tests for all business logic
4. Follow security best practices

### Azure Development
1. Use Infrastructure as Code
2. Implement proper monitoring
3. Follow security guidelines
4. Use managed identities

### Team Collaboration
1. Use consistent settings across team
2. Document configuration changes
3. Share useful snippets and tasks
4. Regular review and updates

## Troubleshooting

### Common Issues
1. **Extensions not loading** - Check extension recommendations and install missing ones
2. **Tasks not running** - Verify PowerShell execution policy
3. **Azure authentication** - Run Azure Login task
4. **Debugging not working** - Check debug configuration paths

### Getting Help
1. Check this documentation first
2. Review VS Code logs (Help > Toggle Developer Tools)
3. Consult team lead or senior developer
4. Create issue in project repository
