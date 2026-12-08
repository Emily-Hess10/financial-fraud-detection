
# Financial Fraud Detection Performance Benchmark
# Compares linked-list and array implementations
# Five trials for each of four transaction sizes

$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

# Make GCC available in PowerShell
$env:Path = "C:\msys64\ucrt64\bin;$env:Path"

# Compile both programs using the same optimization level
gcc -Wall -Wextra -O2 baseline.c -o baseline.exe
if ($LASTEXITCODE -ne 0) {
    throw "Baseline compilation failed."
}

gcc -Wall -Wextra -O2 optimized.c -o optimized.exe
if ($LASTEXITCODE -ne 0) {
    throw "Optimized compilation failed."
}

$sizes = @(10000, 50000, 100000, 1000000)
$trials = 5

$rawResults = @()
$summary = @()

function Get-Median($values) {
    $sorted = @($values | Sort-Object)
    return $sorted[2]
}

foreach ($size in $sizes) {

    Write-Host "`n======================================"
    Write-Host "Testing $size transactions"
    Write-Host "======================================"

    $baselineTimes = @()
    $optimizedTimes = @()

    # Expected count for the deterministic test dataset
    $expectedCount = 4999 * ($size / 10000)

    for ($trial = 1; $trial -le $trials; $trial++) {

        foreach ($program in @("baseline", "optimized")) {

            $output = & ".\$program.exe" $size

            if ($LASTEXITCODE -ne 0) {
                throw "$program failed."
            }

            $outputText = $output -join "`n"

            if ($outputText -notmatch "Execution Time: ([0-9.]+) seconds") {
                throw "Execution time not found."
            }

            $time = [double]$Matches[1]

            if ($outputText -notmatch "Suspicious Transactions: (\d+)") {
                throw "Suspicious count not found."
            }

            $count = [int]$Matches[1]

            if ($count -ne $expectedCount) {
                throw "Incorrect suspicious transaction count."
            }

            Write-Host "$program - Trial $trial : $time seconds"

            if ($program -eq "baseline") {
                $baselineTimes += $time
            }
            else {
                $optimizedTimes += $time
            }

            $rawResults += [PSCustomObject]@{
                Transactions = $size
                Program = $program
                Trial = $trial
                ExecutionTime = $time
                SuspiciousTransactions = $count
            }
        }
    }

    $baselineMedian = Get-Median $baselineTimes
    $optimizedMedian = Get-Median $optimizedTimes

    $speedup = $baselineMedian / $optimizedMedian

    $summary += [PSCustomObject]@{
        Transactions = $size
        BaselineMedian = $baselineMedian.ToString("F9")
        OptimizedMedian = $optimizedMedian.ToString("F9")
        Speedup = [math]::Round($speedup, 2)
    }
}

# Save all individual benchmark trials
$rawResults | Export-Csv benchmark_raw_results.csv -NoTypeInformation

# Save median execution times and speedups
$summary | Export-Csv benchmark_results.csv -NoTypeInformation

Write-Host "`nFINAL BENCHMARK RESULTS"
$summary | Format-Table -AutoSize

Write-Host "Results saved to benchmark_results.csv"
Write-Host "Individual trials saved to benchmark_raw_results.csv"
 