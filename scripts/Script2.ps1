$ErrorActionPreference = "Stop"

# 1. Identifiants
$GroupId = "<YOUR_GROUP_OBJECT_ID>"
$AppId = "<YOUR_ENTERPRISE_APP_SERVICE_PRINCIPAL_OBJECT_ID>"

# 2. Créer le catalogue Finance
$Catalog = New-MgEntitlementManagementCatalog `
    -DisplayName "CAT-Finance" `
    -Description "Identity Governance - Finance resources"

Write-Host "Catalogue créé : $($Catalog.Id)"

# 3. Ajouter SG-Finance au catalogue
$GroupParams = @{
    requestType = "adminAdd"
    resource = @{
        originId = $GroupId
        originSystem = "AadGroup"
    }
    catalog = @{
        id = $Catalog.Id
    }
}

New-MgEntitlementManagementResourceRequest `
    -BodyParameter $GroupParams

# 4. Ajouter Demo App au catalogue
$AppParams = @{
    requestType = "adminAdd"
    resource = @{
        originId = $AppId
        originSystem = "AadApplication"
    }
    catalog = @{
        id = $Catalog.Id
    }
}

New-MgEntitlementManagementResourceRequest `
    -BodyParameter $AppParams

# 5. Vérifier les ressources
Get-MgEntitlementManagementCatalogResource `
    -AccessPackageCatalogId $Catalog.Id -All |
    Select-Object DisplayName, OriginSystem, OriginId
