# Guia: Criando uma instância de Azure SQL (Server + Database)

Este documento mostra um passo-a-passo para criar um Resource Group, um servidor SQL e um banco de dados usando Azure CLI (via PowerShell).

Pré-requisitos

- Azure CLI instalada: https://aka.ms/install-az-cli
- Ter feito `az login` e ter uma subscription ativa

Passos resumo

1. Criar Resource Group
2. Criar servidor SQL
3. Criar base de dados
4. Configurar regras de firewall
5. Conectar e testar

Comandos (PowerShell)

```powershell
# defina variáveis
$resourceGroup = 'rg-dio-db'
$location = 'brazilsouth'
$sqlServer = 'sqlserver-dio-$(Get-Random -Minimum 1000 -Maximum 9999)'
$adminUser = 'sqladminuser'
$adminPassword = 'P@ssw0rd-ChangeMe!'
$databaseName = 'dbdio'

# criar resource group
az group create --name $resourceGroup --location $location

# criar server
az sql server create --name $sqlServer --resource-group $resourceGroup --location $location --admin-user $adminUser --admin-password $adminPassword

# criar database
az sql db create --resource-group $resourceGroup --server $sqlServer --name $databaseName --service-objective S0

# permitir acesso a partir do IP atual (gera regra com nome AllowMyIP)
az sql server firewall-rule create --resource-group $resourceGroup --server $sqlServer -n AllowMyIP --start-ip-address 0.0.0.0 --end-ip-address 0.0.0.0

# connection string (ADO.NET)
$conn = "Server=tcp:$sqlServer.database.windows.net,1433;Initial Catalog=$databaseName;Persist Security Info=False;User ID=$adminUser;Password=$adminPassword;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
Write-Output $conn
```

Notas: não use senhas no repositório. Use Key Vault para produção.
