<#
Script: powershell-create-sql.ps1
Descrição: cria Resource Group, SQL Server e Database usando Azure CLI.
#>
param(
    [string]$ResourceGroup = 'rg-dio-db',
    [string]$Location = 'brazilsouth',
    [string]$SqlServer = $("sqlserver-dio-{0}" -f (Get-Random -Minimum 1000 -Maximum 9999)),
    [string]$AdminUser = 'sqladminuser',
    [string]$AdminPassword = 'P@ssw0rd-ChangeMe!',
    [string]$DatabaseName = 'dbdio'
)

Write-Host "Criando Resource Group: $ResourceGroup em $Location"
az group create --name $ResourceGroup --location $Location | Out-Null

Write-Host "Criando SQL Server: $SqlServer"
az sql server create --name $SqlServer --resource-group $ResourceGroup --location $Location --admin-user $AdminUser --admin-password $AdminPassword | Out-Null

Write-Host "Criando Database: $DatabaseName"
az sql db create --resource-group $ResourceGroup --server $SqlServer --name $DatabaseName --service-objective S0 | Out-Null

Write-Host "Configurando regra de firewall para permitir IP atual (AllowMyIP)"
az sql server firewall-rule create --resource-group $ResourceGroup --server $SqlServer -n AllowMyIP --start-ip-address 0.0.0.0 --end-ip-address 0.0.0.0 | Out-Null

$conn = "Server=tcp:$SqlServer.database.windows.net,1433;Initial Catalog=$DatabaseName;Persist Security Info=False;User ID=$AdminUser;Password=$AdminPassword;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
Write-Host "Connection string (exemplo):"
Write-Host $conn

Write-Host "Pronto. Remova regras de firewall quando não precisar."