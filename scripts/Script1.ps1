
Connect-AzAccount
Connect-MgGraph -Scopes "User.ReadWrite.All", "Group.ReadWrite.All", "GroupMember.ReadWrite.All" 
$rgName = 'IAM-proj'
$location = "francecentral"

$departments = [ordered]@{
    IT      = @("IT-Admin-01", "IT-Operator-01")
    Finance = @("Finance-Manager-01", "Finance-Employee-01")
    HR      = @("HR-Manager-01", "HR-Employee-01")
}

foreach ($department in $departments.keys) {

    $rule = "(user.department -eq `"$department`")"

    New-MgGroup `
        -DisplayName "SG-$department" `
        -Description "Dynamic group for $department department" `
        -MailEnabled:$false `
        -MailNickname "SG-$department" `
        -SecurityEnabled:$true `
        -GroupTypes @("DynamicMembership") `
        -MembershipRule $rule `
        -MembershipRuleProcessingState "On"
}

$rule = '(user.userType -eq "Guest")'

New-MgGroup `
    -DisplayName "Contractor" `
    -Description "Dynamic group for Contractors" `
    -MailEnabled:$false `
    -MailNickname "SG-Contractor" `
    -SecurityEnabled:$true `
    -GroupTypes @("DynamicMembership") `
    -MembershipRule $rule `
    -MembershipRuleProcessingState "On"


$passwordProfile = @{
    Password = "<ENTER_A_TEMPORARY_LAB_PASSWORD>"
    ForceChangePasswordNextSignIn = $false
}

$SecGroups = @(
    "ACC-FIN-SENSITIVE",
    "ACC-HR-SENSITIVE",
    "ACC-CONTRACTORS"
)

foreach ($groupName in $SecGroups){
    New-MgGroup `
        -DisplayName "$groupName" `
        -Description "Group for Access Packages" `
        -MailEnabled:$False `
        -MailNickname:$groupName `
        -SecurityEnabled:$True
}


$domain = "<YOUR_TENANT_DOMAIN>"

foreach ($department in $departments.Keys) {

    foreach ($user in $departments[$department]) {

        New-MgUser `
            -DisplayName $user `
            -Department $department `
            -UserPrincipalName "$user@$domain" `
            -MailNickname $user `
            -AccountEnabled:$true `
            -PasswordProfile $passwordProfile
    }
}

New-MgUser `
    -DisplayName "Contractor-01" `
    -UserPrincipalName "Contractor-01@<YOUR_TENANT_DOMAIN>" `
    -MailNickname "Contractor-01" `
    -PasswordProfile $passwordProfile `
    -AccountEnabled:$true `
    -UserType "Guest"

New-AzResourceGroup -Name $rgName -location $location

New-AzAutomationAccount `
    -ResourceGroupName $rgName `
    -Name "Automation-Acc-01" `
    -Location $location `
    -AssignSystemIdentity

