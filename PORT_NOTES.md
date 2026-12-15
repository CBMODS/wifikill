# Modern port notes for net.ponury.wifikill

Original: WiFiKill 1.7 (versionCode 17), built 2011-11-05, minSdk 7.
Target after port: Android 11 (API 30) and newer.

## What was broken

| # | Problem | Why it broke | Fix |
|---|---------|--------------|-----|
| 1 | `assets/wfk` is ELF32 ARM `ET_EXEC` (non-PIE) | Android 10+ refuses non-PIE executables; arm64-only devices cannot run 32-bit code at all | Native engine rewritten in C as AArch64 PIE (`native/wfk.c`) |
| 2 | `Executor.getPID()` reflects on `Process.id` | `Process.id` is hidden; field access fails under ART + hidden-API enforcement | Use `Process.pid()` where available, fall back to `ProcessHandle`/reflection guarded by try |
| 3 | `Notification.setLatestEventInfo()` | Removed in API 23 | Build with `Notification.Builder` |
| 4 | `PendingIntent` flags without mutability | API 31+ throws for implicit mutability | Add `FLAG_IMMUTABLE` |
| 5 | `startForeground` attempted via reflection | Worked, but service must declare `foregroundServiceType` on API 34+ | Direct call + `foregroundServiceType` in the manifest |
| 6 | Service started without `POST_NOTIFICATIONS` | API 33+ needs runtime permission to show the FGS notification | Request permission at runtime |
| 7 | Reflection on `startForeground`/`setForeground` | Dead weight; `setForeground` gone since API 14 | Removed |
| 8 | Google AdMob 2011 SDK (`com.google.ads`) | Ancient SDK, network calls fail, ANR-ish stalls | Ad view removed |
| 9 | Hardcoded `/data/data/<pkg>` | Wrong on adopted/other storage and for clones | Use `ApplicationInfo.dataDir` (already present) |
| 10 | `killall -9 wfk` | Process name changed | Kept, matches new binary name |
| 11 | `android:targetSdkVersion` absent | Defaults to minSdk; app gets legacy behaviour and Play install blocks | Set explicit targetSdk |
| 12 | Missing `android:exported` on launcher activity | API 31+ manifest parse failure | Explicit `exported` |

## Protocol contract preserved

`WFKService` writes/reads these lines, so the new engine keeps them byte-for-byte:

```
stdin : 1<ip>   0<ip>   stop_search   exit
stdout: *** PID:<pid>
        *** subnet scan initiating
        *** subnet scan <percent>
        *** subnet scan complete (<n> ips pinged)
        *** found=<ip>|<mac>
        *** kill confirmed: <ip>
        *** kill confirmed
        ERROR : <reason>
        stopped
```
