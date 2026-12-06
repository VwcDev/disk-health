# disk-health

SSD/HDD health, wear, temperature and error counters from Windows itself. No CrystalDiskInfo needed.

Pulls the health data Windows already collects for every physical disk (`Get-PhysicalDisk` + `Get-StorageReliabilityCounter`): health status, wear level, temperature, power-on hours and read/write errors.

## Usage

```
disk-health
```

Run it from an **administrator** terminal (right-click > Run as administrator).

## Notes

- Run it as administrator, otherwise some counters (wear, temperature) come back empty.
- USB enclosures often hide SMART data, so external drives may show less.
- "Warning" or "Unhealthy" means back that disk up today.

## Install

Download `disk-health.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
