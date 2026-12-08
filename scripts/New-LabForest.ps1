<#
.SYNOPSIS
    Builds the lab.home.arpa forest on DC01. Run once on a fresh Windows Server.
.NOTES
    The DSRM password is prompted for; nothing sensitive is stored in this script.
#>
[CmdletBinding()]
param(
    [string]$DomainName = 'lab.home.arpa',
    [string]$NetbiosName = 'LAB'
)

$ErrorActionPreference = 'Stop'

Install-WindowsFeature AD-Domain-Services, DNS, DHCP -IncludeManagementTools

$dsrm = Read-Host -AsSecureString -Prompt 'DSRM password'

Install-ADDSForest `
    -DomainName $DomainName `
    -DomainNetbiosName $NetbiosName `
    -InstallDns `
    -SafeModeAdministratorPassword $dsrm `
    -Force
