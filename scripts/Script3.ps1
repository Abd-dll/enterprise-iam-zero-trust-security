$ErrorActionPreference = "Stop"

# Prevent context inheritance
Disable-AzContextAutosave -Scope Process

# Authenticate using the Managed Identity
$Context = (Connect-AzAccount -Identity).Context

$Context = Set-AzContext `
    -SubscriptionId "<YOUR_AZURE_SUBSCRIPTION_ID>" `
    -DefaultProfile $Context

# Display authentication context
$Context | Format-List Account, Tenant, Subscription

# Read the authorized Resource Group
Get-AzResourceGroup `
    -Name "RG-Automation-Target" `
    -DefaultProfile $Context

# Inventory resources within the authorized scope
Get-AzResource `
    -ResourceGroupName "RG-Automation-Target" `
    -DefaultProfile $Context |
    Select-Object Name, ResourceType, Location

# Inventory a resource within an unauthorized scope
Get-AzResource `
    -ResourceGroupName "RG-Finance" `
    -DefaultProfile $Context |
    Select-Object Name, ResourceType, Location
