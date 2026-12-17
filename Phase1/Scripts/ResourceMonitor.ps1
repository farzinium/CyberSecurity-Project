$duration = 60
$log = "$env:USERPROFILE\Desktop\baseline.csv"

$paths = @(
    '\Processor(_Total)\% Processor Time',
    '\Network Interface(*)\Bytes Received/sec',
    '\Network Interface(*)\Packets Received/sec',
    '\ICMP\Messages Received/sec'
)

"Timestamp,CPU,BytesReceived,PacketsReceived,ICMPReceived" |
    Out-File $log

for ($i = 0; $i -lt $duration; $i++) {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    $samples = (Get-Counter $paths).CounterSamples

    $cpu = ($samples | Where-Object {
        $_.Path -match '\\Processor\(_Total\)'
    } | Select-Object -First 1).CookedValue

    $bytes = ($samples | Where-Object {
        $_.Path -match '\\Network Interface.*\\Bytes Received/sec'
    } | Measure-Object CookedValue -Sum).Sum

    $packets = ($samples | Where-Object {
        $_.Path -match '\\Network Interface.*\\Packets Received/sec'
    } | Measure-Object CookedValue -Sum).Sum

    $icmp = ($samples | Where-Object {
        $_.Path -match '\\ICMP\\Messages Received/sec'
    } | Select-Object -First 1).CookedValue

    "$timestamp,$cpu,$bytes,$packets,$icmp" |
        Out-File $log -Append

    Start-Sleep -Seconds 1
}

Write-Host "Baseline saved: $log"