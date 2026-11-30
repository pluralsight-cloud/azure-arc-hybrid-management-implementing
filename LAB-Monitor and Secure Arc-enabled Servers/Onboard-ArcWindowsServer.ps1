# Speed up Progress
$ProgressPreference = "SilentlyContinue"

# Configure Arc Test
[System.Environment]::SetEnvironmentVariable("MSFT_ARC_TEST",'true', [System.EnvironmentVariableTarget]::Machine)

# Install packages
Install-PackageProvider -Name Nuget -MinimumVersion 2.8.5.201 -Force
Install-Module -Name Az.ConnectedMachine -Force
Update-Module -Name Az.ConnectedMachine # doesn't seem to have any effect, but trying jic
Install-Module Az.Resources -Force
Connect-AzAccount -Identity
 
# Onboard to Azure Arc
$ResourceGroup = Get-AzResourceGroup
Connect-AzConnectedMachine -ResourceGroupName $ResourceGroup.ResourceGroupName -Name "Arc-$($env:COMPUTERNAME)" -Location $ResourceGroup.Location

# not a greaty idea, but running manually causes a foreach-object err that seems benign, so testing out
exit 0; 
