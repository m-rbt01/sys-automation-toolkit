# Define Variables
$freeSpace = [math]::Round((Get-PSDrive -Name C).Free / 1GB, 2)
$diskMsg = ""
if($freeSpace -lt 10){
    $diskMsg = "Warning: Low Disk Space"
}
else{
    $diskMsg = "Disk Space OK"
}

$uptime = (Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime

$pingStatus = ""
if((Test-Connection google.com -Count 1).StatusCode -eq 0){
    $pingStatus = "Success"
}
else{
    $pingStatus = "Failed"
}

# Create Health Object
$healthReport = [PSCustomObject]@{
    FreeSpace = "$freeSpace GB"
    DiskHealth = $diskMsg
    SystemUptime = "$($uptime.Days) days, $($uptime.Hours) hours, $($uptime.Minutes) minutes"
    Ping = "Destination: google.com, Status: $pingStatus"
}

# Export Result to CSV Report
$healthReport | export-csv health-report.csv -NoTypeInformation
Get-Service | Where-Object{
    $_.Status -eq "Running"
} | Select-Object Name, DisplayName, Status, StartType | export-csv running-services-report.csv -NoTypeInformation