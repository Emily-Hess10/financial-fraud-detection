
# Financial Fraud Detection Compiler Benchmark
# Compare GCC optimization levels -O0, -O2, and -O3

$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

# Make GCC available
$env:Path = "C:\msys64\ucrt64\bin;$env:Path"

$levels = @("O0", "O2", "O3")
$size = 1000000
$trials = 5
$expectedCount = 499900

$rawResults = @()
$summary = @()
$medianTimes = @{}

# Compile each optimization level
foreach ($level in $levels) {

    Write-Host "Compiling optimized program with -$level"

    gcc -Wall -Wextra "-$level" optimized.c -o "optimized_$level.exe"

    if ($LASTEXITCODE -ne 0) {
        throw "Compilation failed for -$level"
    }
}

# Run five trials at each optimization level
for ($trial = 1; $trial -le $trials; $trial++) {

    foreach ($level in $levels) {

        $output = & ".\optimized_$level.exe" $size

        if ($LASTEXITCODE -ne 0) {
            throw "Program failed at -$level"
        }

        $outputText = $output -join "`n"

        if ($outputText -notmatch "Execution Time: ([0-9.]+) seconds") {
            throw "Execution time not found."
        }

        $time = [double]$Matches[1]

        if ($time -le 0) {
            throw "Invalid execution time."
        }

        if ($outputText -notmatch "Suspicious Transactions: (\d+)") {
            throw "Suspicious count not found."
        }

        $count = [int]$Matches[1]

        if ($count -ne $expectedCount) {
            throw "Incorrect suspicious transaction count."
        }

        Write-Host "-$level Trial $trial : $time seconds"

        $rawResults += [PSCustomObject]@{
            Optimization = "-$level"
            Transactions = $size
            Trial = $trial
            ExecutionTime = $time
            SuspiciousTransactions = $count
        }
    }
}

# Calculate median execution times
foreach ($level in $levels) {

    $times = @(
        $rawResults |
        Where-Object { $_.Optimization -eq "-$level" } |
        Select-Object -ExpandProperty ExecutionTime |
        Sort-Object
    )

    $medianTimes[$level] = $times[2]
}

# Calculate speedups relative to -O0
foreach ($level in $levels) {

    $median = $medianTimes[$level]
    $speedup = $medianTimes["O0"] / $median

    $summary += [PSCustomObject]@{
        Optimization = "-$level"
        Transactions = $size
        MedianTime = $median.ToString("F9")
        SpeedupVsO0 = [math]::Round($speedup, 2)
    }
}

# Compare -O2 and -O3
$improvement = (
    1 - ($medianTimes["O3"] / $medianTimes["O2"])
) * 100

# Save results
$rawResults | Export-Csv compiler_raw_results.csv -NoTypeInformation

$summary | Export-Csv compiler_results.csv -NoTypeInformation

Write-Host "`nFINAL COMPILER BENCHMARK RESULTS"

$summary | Format-Table -AutoSize

Write-Host "O3 time reduction compared to O2: $([math]::Round($improvement, 2))%"

Write-Host "`nResults saved to compiler_results.csv"
Write-Host "Individual trials saved to compiler_raw_results.csv"
