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

1. **Akses eSIM internal lewat OMAPI (Android).** Banyak kartu eUICC hanya
   mengizinkan aplikasi yang sertifikatnya terdaftar di aturan ARA-M kartu
   (lihat `BRANDING.md` bagian 6). Nexim ditandatangani dengan kunci **Anda**,
   jadi kartu yang hanya mendaftarkan sertifikat NekokoLPA akan **menolak
   akses OMAPI** dari Nexim. Pembaca eksternal (Bluetooth, USB/CCID, remote)
   tidak terpengaruh. Untuk dukungan OMAPI, vendor kartu harus menambahkan
   SHA-1 sertifikat rilis Nexim ke ARA-M mereka.
   Jangan pernah menandatangani Nexim dengan kunci "community" NekokoLPA;
   itu sama saja menyamar sebagai aplikasi mereka.
2. **Layanan server milik proyek asli** yang masih dipakai kode:
   `nlpa-data.nekoko.ee` (Nekoko Cloud: statistik & prediksi ukuran profil,
   proxy web), `api.nekoko.tel` (plugin eSIM.gg), tautan produk
   `nekoko.lpa.ee/products`, dan ikon operator. Untuk rilis publik,
   sebaiknya minta izin pemiliknya atau nonaktifkan/ganti layanan tersebut.
3. **Merek.** Patuhi `BRANDING.md`: jangan menyebut Nexim sebagai produk
   resmi NekokoLPA. Menyebut "berbasis NekokoLPA2 (MIT)" diperbolehkan dan
   sudah tercantum di README, `LICENSE` dan rilis.
4. **Tautan aplikasi** `install.lpa.ee` / `esimsetup.lpa.ee` di manifest
   Android milik proyek asli; verifikasinya akan gagal untuk Nexim (tautan
   tidak otomatis membuka Nexim). Skema `lpa:` tetap bekerja.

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

1. Naikkan `version:` di `pubspec.yaml`, misalnya `2.9.0+620`
   (angka setelah `+` harus selalu naik; Google Play menolak angka yang sama).
2. Tambahkan catatan di `CHANGELOG.md`.
3. Commit, lalu buat dan push tag yang sama persis:
   ```sh
   git tag v2.9.0+620
   git push origin main v2.9.0+620
   ```
4. Workflow **Nexim release** (`.github/workflows/release.yml`) membangun:
   - `com.pakteguh.nexim-<versi>-android.apk`: instal langsung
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
- [ ] Keputusan soal layanan server proyek asli (bagian 2.2)
- [ ] Kebijakan privasi online
- [ ] Listing Play Store / App Store dilengkapi
