# VS Code Snippets for Evolution ABU CoE

This directory contains code snippets specifically designed for the Evolution ABU Center of Excellence.

## Available Snippets

### Azure Functions
- `azure-function-http` - HTTP trigger function template
- `azure-function-timer` - Timer trigger function template
- `azure-function-queue` - Queue trigger function template

### Azure Infrastructure
- `bicep-resource-group` - Resource group Bicep template
- `bicep-storage-account` - Storage account Bicep template
- `bicep-function-app` - Function app Bicep template

### TypeScript/JavaScript
- `ts-class` - TypeScript class template
- `ts-interface` - TypeScript interface template
- `js-async-function` - Async function template

### C#
- `csharp-controller` - ASP.NET Core controller template
- `csharp-service` - Service class template
- `csharp-model` - Model class template

### Python
- `python-class` - Python class template
- `python-function` - Python function template
- `python-async-function` - Python async function template

## Usage

Snippets are automatically loaded when you open the workspace. Type the snippet prefix and press `Tab` to expand.

## Custom Snippets

To add custom snippets, create JSON files in this directory following the VS Code snippet format:

```json
{
  "snippet-name": {
    "prefix": "prefix",
    "body": [
      "code line 1",
      "code line 2"
    ],
    "description": "Description of the snippet"
  }
}
```
