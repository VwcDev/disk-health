@echo off
setlocal

:: disk-health.cmd
:: Health, wear and temperature for every physical disk, straight
:: from Windows' storage stack - no CrystalDiskInfo needed.
:: Some values need admin; run elevated for the full picture.

powershell -NoProfile -Command ^
  "$rows = foreach ($d in Get-PhysicalDisk | Sort-Object DeviceId) {" ^
  "  $r = $d | Get-StorageReliabilityCounter -ErrorAction SilentlyContinue;" ^
  "  [pscustomobject]@{" ^
  "    Disk    = $d.DeviceId;" ^
  "    Model   = $d.FriendlyName;" ^
  "    Type    = $d.MediaType;" ^
  "    SizeGB  = [math]::Round($d.Size/1GB);" ^
  "    Health  = $d.HealthStatus;" ^
  "    Wear    = if ($r.Wear -ne $null) { '{0}%%' -f $r.Wear } else { '-' };" ^
  "    TempC   = if ($r.Temperature) { $r.Temperature } else { '-' };" ^
  "    Hours   = if ($r.PowerOnHours) { $r.PowerOnHours } else { '-' };" ^
  "    Errors  = [int]$r.ReadErrorsUncorrected + [int]$r.WriteErrorsUncorrected" ^
  "  }" ^
  "};" ^
  "$rows | Format-Table -AutoSize | Out-String -Width 200;" ^
  "if ($rows | Where-Object { $_.Health -ne 'Healthy' -or $_.Errors -gt 0 }) { Write-Host '  !! at least one disk reports problems - back up your data' -ForegroundColor Red } else { Write-Host '  all disks report healthy' -ForegroundColor Green }"
exit /b 0
