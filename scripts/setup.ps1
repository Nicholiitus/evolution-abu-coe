# Setup Script for Evolution ABU Center of Excellence

Write-Host "Setting up Evolution ABU Center of Excellence workspace..." -ForegroundColor Green

# Check prerequisites
Write-Host "Checking prerequisites..." -ForegroundColor Yellow

# Check if Azure CLI is installed
if (!(Get-Command az -ErrorAction SilentlyContinue)) {
    Write-Warning "Azure CLI is not installed. Please install it from https://aka.ms/azure-cli"
    exit 1
}

# Check if Node.js is installed
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Warning "Node.js is not installed. Please install it from https://nodejs.org"
    exit 1
}

# Check if .NET SDK is installed
if (!(Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Write-Warning ".NET SDK is not installed. Please install it from https://dotnet.microsoft.com"
    exit 1
}

# Check if Docker is installed
if (!(Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Warning "Docker is not installed. Please install Docker Desktop"
    exit 1
}

Write-Host "All prerequisites are installed!" -ForegroundColor Green

# Install Azure Developer CLI if not present
if (!(Get-Command azd -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Azure Developer CLI..." -ForegroundColor Yellow
    powershell -ex AllSigned -c "Invoke-RestMethod 'https://aka.ms/install-azd.ps1' | Invoke-Expression"
}

# Install Azure Functions Core Tools if not present
if (!(Get-Command func -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Azure Functions Core Tools..." -ForegroundColor Yellow
    npm install -g azure-functions-core-tools@4 --unsafe-perm true
}

# Login to Azure
Write-Host "Please login to Azure..." -ForegroundColor Yellow
az login

# Initialize Git repository if not already initialized
if (!(Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    git add .
    git commit -m "Initial commit: Center of Excellence workspace setup"
}

# Create environment file template
Write-Host "Creating environment configuration..." -ForegroundColor Yellow
@"
# Azure Environment Variables
AZURE_SUBSCRIPTION_ID=
AZURE_TENANT_ID=
AZURE_LOCATION=eastus
AZURE_ENV_NAME=evolution-abu-dev

# Application Settings
NODE_ENV=development
LOG_LEVEL=info

# Database Settings (if applicable)
DATABASE_CONNECTION_STRING=

# External Service Settings
API_BASE_URL=
"@ | Out-File -FilePath ".env.template" -Encoding utf8

Write-Host "`nSetup completed successfully!" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Copy .env.template to .env and fill in your values"
Write-Host "2. Review the templates in the ./templates directory"
Write-Host "3. Check the standards in the ./standards directory"
Write-Host "4. Start building your applications using the provided templates"
Write-Host "`nFor more information, see the README.md file" -ForegroundColor Cyan
