# Define Variables
$computerName = $Env:ComputerName
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$memory = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
$IPAddress = (Get-NetIPAddress | Where-Object {
    $_.AddressFamily -eq "IPv4" -and
    $_.InterfaceAlias -notmatch "Loopback|Virtual|vEthernet" -and
    $_.IPAddress -notlike "169.254.*"
}).IPAddress

# Create Inventory Object
$inventoryReport = [PSCustomObject]@{
    ComputerName = $computerName
    OS = $os.Caption
    CPU = "$($cpu.Name) $([math]::Round($cpu.MaxClockSpeed / 1000, 2)) GHz"
    RAM = "$([math]::Round($memory.TotalPhysicalMemory / 1GB, 2)) GB"
    DiskSpace = "$([math]::Round($disk.Size / 1GB, 2)) GB"
    IPAddress = $IPAddress
}

# Export Result to CSV Report
$inventoryReport | export-csv inventory-report.csv -NoTypeInformation