# WiFiKill — port moderno para Android 11+

Port de **WiFiKill 1.7** (`net.ponury.wifikill`, versionCode 17, 2011) para
Android actual: el original no arranca en Android 10+ (su motor
`assets/wfk` es un ELF ARM32 no-PIE) ni en dispositivos solo-arm64.
El detalle completo de roturas y fixes está en [`PORT_NOTES.md`](PORT_NOTES.md).

- `versionName` **1.7** · minSdk **30** · targetSdk **35**
- Última build: release **`v1.7-android11plus`** →
  `WiFiKill-1.7-android11plus.apk` (485.612 bytes, firmada)
  - sha256 `ad6db2e7081c457365990a5110b2498484f18e19dc8090c03ad5e412eb81b10c`
  - Las builds anteriores (t1…t30, info, crashfix, inst, …) quedaron solo en
    local; en Releases se publica únicamente la última.

![WiFiKill](Screenshot_20261122-213835_WiFiKill.png)

## Estructura

| Ruta | Qué es |
|------|--------|
| `native/wfk.c` | Motor nativo reescrito en C (AArch64 PIE, «for Android 24»): mismo protocolo stdin/stdout byte-a-byte para `WFKService` (ver `PORT_NOTES.md`). El binario compilado va como asset en `dec/assets/wfk` |
| `dec/` | Proyecto apktool **portado** (smali editado: `Process.pid()`, `Notification.Builder`, `FLAG_IMMUTABLE`, FGS con tipo, permiso `POST_NOTIFICATIONS`, sin AdMob 2011, `exported=true`, targetSdk 35…). `apktool.yml` conserva `versionCode 17 / versionName 1.7` pero con `targetSdkVersion 35` en el manifest |
| `dec.orig/` | Decode apktool del APK original de 2011, como referencia para diffs |
| `final_test.sh` | Script de prueba en dispositivo (limpia iptables/wfk, arranca la app, verifica forward + procesos) |
| `PORT_NOTES.md` | Tabla de las 12 roturas/fixes y el contrato de protocolo |

## Build

```bash
# 1) Motor nativo (NDK, aarch64 PIE para Android) y colocarlo como asset
$NDK/toolchains/llvm/prebuilt/*/bin/aarch64-linux-android24-clang -O2 -pie -o \
    dec/assets/wfk native/wfk.c -lpthread
# 2) Rebuild con apktool (dec/ ya trae el smali/res portados)
apktool b dec -o WiFiKill-1.7-android11plus-unsigned.apk
# 3) Alinear + firmar con tu keystore (la keystore de este port NO está en el repo)
zipalign -p -f 4 WiFiKill-1.7-android11plus-unsigned.apk aligned.apk
apksigner sign --ks <tu-keystore> --out WiFiKill-1.7-android11plus.apk aligned.apk
```

> Requiere root en el dispositivo: el motor usa sockets `AF_PACKET` crudos
> (ARP spoofing) e instala reglas iptables, igual que el original.
> Herramienta original de Bartosz Ponurkiewicz (2011); port (c) 2026.
