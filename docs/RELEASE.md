# Panduan rilis Nexim

Dokumen ini menjelaskan cara merilis Nexim sebagai aplikasi Anda sendiri:
identitas aplikasi, kunci tanda tangan, pipeline CI, dan langkah menuju
Google Play / App Store.

## 1. Identitas aplikasi

| Platform | ID |
| --- | --- |
| Android (utama) | `com.pakteguh.nexim` |
| Android (rooted / privileged) | `com.pakteguh.nexim.rooted` |
| iOS & macOS (bundle ID) | `com.pakteguh.nexim` |
| Linux (application ID) | `com.pakteguh.nexim` |
| Windows | Publisher `pakteguhcom`, installer AppId GUID baru, data di `%LOCALAPPDATA%\Nexim` |

Karena ID-nya berbeda, Nexim terpasang **berdampingan** dengan NekokoLPA dan
tidak berbagi data dengannya.

> **ID Android tidak bisa diganti setelah aplikasi terbit di Google Play.**
> Kalau ingin ID lain, ganti sekarang di `android/app/build.gradle.kts`
> (`applicationId`) dan di file iOS/macOS/Linux yang sama.

Yang sengaja **tidak** diubah (internal, tidak terlihat pengguna):
- Nama paket Kotlin `ee.nekoko.nlpa2` (`namespace`) dan nama kanal
  Flutter↔native (`ee.nekoko.*_plugin`). Ini bukan identitas toko.
- OTBridge (`otbridge/`, `ee.nekoko.nbridge`) adalah aplikasi pendamping
  milik proyek asli; Nexim tetap bisa memakainya bila terpasang, tetapi
  Nexim tidak membangun atau menerbitkannya.

## 2. Hal penting sebelum rilis

1. **Akses eSIM internal lewat OMAPI (Android)**: lihat bagian 2a.
2. **Layanan server milik proyek asli dinonaktifkan.** Nekoko Cloud
   (statistik & prediksi ukuran berbasis server), unduhan ikon operator,
   pencarian status ICCID eSIM.gg, proxy CORS untuk versi web, dan tautan
   toko `nekoko.lpa.ee` semuanya mati lewat satu sakelar `kUpstreamServices`
   di `lib/config.dart`. Menyalakannya kembali
   (`--dart-define=NEXIM_UPSTREAM_SERVICES=true`) hanya boleh dengan izin
   pemilik server tersebut. Prediksi ukuran profil tetap bekerja dari data
   lokal (`data/reference_sizes_simple.json`).
3. **Merek.** Patuhi `BRANDING.md`: jangan menyebut Nexim sebagai produk
   resmi NekokoLPA. Menyebut "berbasis NekokoLPA2 (MIT)" diperbolehkan dan
   sudah tercantum di README, `LICENSE` dan rilis. Nexim memperkenalkan diri
   ke server SM-DP+ sebagai `Nexim/...`.
4. Nexim tidak lagi mengklaim tautan `install.lpa.ee` / `esimsetup.lpa.ee`.
   Tautan seperti itu yang ditempel atau dipindai di dalam aplikasi tetap
   dikenali; skema `lpa:` tetap bekerja.

## 2a. Akses eSIM internal (OMAPI) dan ARA-M

Pada Android, aplikasi biasa hanya boleh berbicara dengan chip eSIM/eUICC
di dalam ponsel bila **sertifikat tanda tangan aplikasinya** tercantum dalam
aturan **ARA-M** di kartu. Kartu yang dijual "kompatibel NekokoLPA" biasanya
hanya mendaftarkan sertifikat NekokoLPA (`c47350c7…` dan `d1c0f48b…`).
Nexim memakai sertifikat Anda, jadi kartu itu menolak Nexim dengan pesan
*Access denied*. Pembaca eksternal (Bluetooth, USB/CCID, remote) **tidak**
terpengaruh karena tidak melewati OMAPI.

Cara mengatasinya, dari yang paling disarankan:

1. **Daftarkan sertifikat Nexim ke ARA-M kartu.** Ini satu-satunya jalan
   untuk pengguna biasa tanpa root.
   - Ambil SHA-1 sertifikat yang **benar-benar** ada di APK pengguna:
     - Rilis lewat Google Play (Play App Signing): Play Console → *Test and
       release → App integrity → App signing key certificate* → SHA-1.
     - Rilis APK langsung dari GitHub: SHA-1 kunci Anda sendiri
       (`keytool -list -v -keystore nexim-upload.jks -alias nexim`).
     - Atau dari aplikasi: halaman **Tentang ARA-M** menampilkan SHA-1
       sertifikat Nexim yang terpasang, lengkap dengan tombol salin.
   - Kirim SHA-1 itu ke **vendor/penjual kartu eUICC** (mis. pembuat kartu
     eSIM isi-ulang) dan minta ditambahkan ke ARA-M produk mereka, sama
     seperti yang mereka lakukan untuk NekokoLPA (`BRANDING.md` bagian 6).
     Kartu baru dari vendor itu akan langsung mendukung Nexim; kartu lama
     hanya bisa diubah bila vendornya menyediakan pembaruan ARA-M.
   - Bila Anda bekerja sama dengan vendor kartu, cantumkan "kompatibel
     dengan Nexim" di listing mereka.
   - Gunakan **satu** kunci yang sama selamanya. Mengganti kunci berarti
     semua vendor harus menambahkan hash baru.
2. **Kartu tanpa ARA-M atau dengan aturan "izinkan semua".** Sebagian kartu
   eUICC tidak membatasi akses; kartu seperti ini langsung bekerja dengan
   Nexim tanpa langkah tambahan.
3. **Perangkat ber-root (Magisk/KernelSU):**
   - Build **Nexim Rooted** (`com.pakteguh.nexim.rooted`) dipasang sebagai
     *privileged app* lewat modul Magisk (`scripts/package_rooted_android.py`)
     dan mendapat izin sistem `SECURE_ELEMENT_PRIVILEGED_OPERATION`, sehingga
     tidak terikat ARA-M.
   - Atau pasang **OTBridge** (helper kecil di folder `otbridge/`); Nexim
     otomatis memakainya untuk OMAPI/Telephony bila terpasang.
4. **Shizuku (SE HAL, eksperimental, tanpa root)**: di sebagian perangkat
   Nexim bisa memakai Secure Element HAL lewat Shizuku. Aktifkan di
   pengaturan jenis pembaca; dukungan bergantung pada perangkat.
5. **Pembaca eksternal**: pembaca Bluetooth atau USB tidak memerlukan ARA-M
   sama sekali, jadi selalu bisa dijadikan alternatif.

6. **eXim (varian kompatibel)**: aplikasi yang sama dengan nama **eXim**
   dan paket `com.pakteguh.nexim.compat`, ditandatangani dengan kunci
   Community NekokoLPA2 yang memang sengaja dipublikasikan
   (`android/app/community-public.jks`, SHA-1 `c47350c7…`). Kartu yang
   ARA-M-nya hanya mengizinkan NekokoLPA akan menerimanya. Dirilis otomatis
   bersama Nexim sebagai `eXim-<versi>-*.apk`.

   Batasannya:
   - Kuncinya publik, jadi siapa pun bisa membuat APK bertanda tangan sama
     dengan paket `com.pakteguh.nexim.compat`. Pasang eXim **hanya** dari
     halaman rilis resmi; jangan pernah memakai kunci ini untuk Nexim utama.
   - Hanya untuk unduhan langsung, tidak untuk Google Play.
   - Jangan memakai nama/paket NekokoLPA (`ee.nekoko.nlpa2`) dan jangan
     menyebut eXim sebagai produk resmi NekokoLPA (`BRANDING.md`).
   - Update eXim dari feed hanya muncul untuk entri yang mencantumkan
     `c47350c7ba682b34a3e584a0d58463ea42b1ad73` di `signatures`.

## 3. Membuat kunci tanda tangan (sekali saja)

Lakukan di **komputer Anda sendiri**, bukan di layanan cloud:

```sh
keytool -genkeypair -v -keystore nexim-upload.jks -keyalg RSA \
  -keysize 4096 -validity 10000 -alias nexim
```

Simpan file `.jks` dan kata sandinya di tempat aman (password manager +
cadangan offline). Jika hilang, Anda tidak bisa memperbarui APK yang
didistribusikan langsung.

Build lokal: salin `android/key.properties.example` ke
`android/key.properties` dan isi. File itu sudah di-*ignore* git.

## 4. Secret GitHub untuk CI

Di `github.com/pakteguhcom/nexim` → Settings → Secrets and variables →
Actions → New repository secret:

| Secret | Isi |
| --- | --- |
| `NEXIM_KEYSTORE_BASE64` | hasil `base64 -w0 nexim-upload.jks` (macOS: `base64 -i nexim-upload.jks`) |
| `NEXIM_KEYSTORE_PASSWORD` | kata sandi keystore |
| `NEXIM_KEY_ALIAS` | `nexim` |
| `NEXIM_KEY_PASSWORD` | kata sandi kunci |

Tanpa secret ini, job Android **sengaja gagal** agar tidak pernah merilis
APK bertanda tangan debug.

## 5. Merilis versi baru

1. Naikkan `version:` di `pubspec.yaml`, misalnya `1.0.1+2`
   (angka setelah `+` harus selalu naik; Google Play menolak angka yang sama).
2. Tambahkan catatan di `CHANGELOG.md`.
3. Commit, lalu buat dan push tag yang sama persis:
   ```sh
   git tag v1.0.1+2
   git push origin main v1.0.1+2
   ```
4. Workflow **Nexim release** (`.github/workflows/release.yml`) membangun:
   - `com.pakteguh.nexim-<versi>-arm64-v8a.apk` (±29 MB): instal langsung, cocok untuk hampir semua HP
   - `com.pakteguh.nexim-<versi>-armeabi-v7a.apk`: HP lama 32-bit
   - `com.pakteguh.nexim-<versi>-universal.apk` (±62 MB): semua perangkat, kalau ragu
   - `com.pakteguh.nexim-<versi>-play.aab`: unggah ke Google Play
   - installer + zip Windows, tar.gz Linux

   lalu membuat GitHub Release.
5. (Opsional) Perbarui `updates/nexim.json` agar pengguna APK langsung,
   Windows dan Linux mendapat notifikasi update. Formatnya ada di
   `updates/README.md`.

Anda juga bisa menjalankan workflow secara manual (Actions → Nexim release
→ Run workflow) untuk mencoba build tanpa menerbitkan rilis.

Workflow lama proyek asli (yang menandatangani dengan kunci community dan
menerbitkan ke server NekokoLPA) dipindahkan ke `docs/upstream-workflows/`
dan tidak berjalan.

## 6. Google Play

1. Daftar akun Google Play Console (biaya satu kali).
2. Buat aplikasi baru; nama **Nexim**, paket `com.pakteguh.nexim`.
3. Aktifkan **Play App Signing**; kunci di atas menjadi *upload key*.
   Setelah aktif, salin SHA-1 *app signing key* dari Play Console. Itulah
   sertifikat yang dilihat kartu (ARA-M) dan yang dipakai feed update.
4. Unggah `*-play.aab` ke jalur *Internal testing* dulu.
5. Lengkapi:
   - **Kebijakan privasi** (URL publik). Sebutkan data yang dikirim ke
     layanan pihak ketiga di bagian 2.2, izin lokasi (untuk pemindaian
     Bluetooth) dan notifikasi.
   - **Data safety** form.
   - Deklarasi izin **`SCHEDULE_EXACT_ALARM`** (pengingat kedaluwarsa
     profil) dan izin lokasi.
   - Ikon 512×512: `docs/assets/nexim-icon.png` (ubah ukuran), grafis fitur
     1024×500, dan tangkapan layar ponsel.
6. Akun pribadi baru wajib menjalankan *closed testing* (sejumlah penguji
   selama beberapa hari) sebelum bisa rilis ke *production*. Cek syarat
   terbaru di Play Console.

## 7. App Store (iOS / macOS)

CI di atas tidak membangun iOS/macOS karena memerlukan akun Apple dan Mac.

1. Daftar Apple Developer Program.
2. Di developer.apple.com buat App ID `com.pakteguh.nexim`.
3. Buka `ios/Runner.xcworkspace` di Xcode → target Runner → *Signing &
   Capabilities* → pilih Team Anda (tim proyek asli sudah dihapus).
4. Pastikan teks izin di `ios/Runner/Info.plist` (Bluetooth, kamera,
   lokasi, mikrofon, jaringan lokal) sesuai perilaku aplikasi; App Review
   memeriksanya. Daftar nama pembaca di `NSAccessorySetupBluetoothNames`
   dipakai AccessorySetupKit dan tidak memerlukan program MFi.
5. `flutter build ipa --dart-define=APP_VARIANT=std`, lalu unggah dengan
   Xcode Organizer atau Transporter.

## 8. Daftar periksa singkat

- [ ] Keystore dibuat dan dicadangkan
- [ ] 4 secret GitHub diisi
- [ ] Versi di `pubspec.yaml` dinaikkan, tag dibuat
- [ ] Workflow sukses, APK diuji di perangkat nyata
- [ ] Layanan server proyek asli tetap nonaktif (bagian 2)
- [ ] Kebijakan privasi online
- [ ] Listing Play Store / App Store dilengkapi
