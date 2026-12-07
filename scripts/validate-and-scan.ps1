param(
    [Parameter(Mandatory=$false)]
    [string]$WorkingDir = "."
)

Write-Host "Running Terraform Format & Validation in $WorkingDir..." -ForegroundColor Cyan
Push-Location $WorkingDir
try {
    terraform fmt -check -recursive
    terraform init -backend=false
    terraform validate
    Write-Host "Validation passed!" -ForegroundColor Green
} finally {
    Pop-Location
}
