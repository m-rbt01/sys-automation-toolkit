# Define Variables
$logs = "System", "Application"

$errors = foreach($log in $logs){
    Get-EventLog -LogName $log -EntryType "Error" -Newest 20
}

$warnings = foreach($log in $logs){
    Get-EventLog -LogName $log -EntryType "Warning" -Newest 20
}
# Export Result to CSV Report
$errors | Select-Object TimeGenerated, EventID, Source, Message | export-csv event-error-report.csv -NoTypeInformation
$warnings | Select-Object TimeGenerated, EventID, Source, Message | export-csv event-warning-report.csv -NoTypeInformation