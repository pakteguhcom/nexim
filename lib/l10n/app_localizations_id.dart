// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get addBluetoothReader => 'Tambahkan pembaca Bluetooth';

  @override
  String get bluetoothSetupFailed =>
      'Tidak dapat menyiapkan pembaca Bluetooth. Pastikan Bluetooth aktif dan pembaca berada di dekat Anda, lalu coba lagi.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get displaySettings => 'Pengaturan Tampilan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get appearanceSubtitle =>
      'Sesuaikan tema, tata letak, dan preferensi tampilan';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get themeStyle => 'Gaya Tema';

  @override
  String get themeStyleSubtitle => 'Pilih antara gaya Kustom dan MD3';

  @override
  String get customDesign => 'Gaya Nexim';

  @override
  String get stockMD3 => 'MD3 Bawaan';

  @override
  String get waterfallLayout => 'Tata Letak Waterfall';

  @override
  String get waterfallLayoutSubtitle =>
      'Gunakan tata letak gaya Masonry di layar lebar';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Terang';

  @override
  String get dark => 'Gelap';

  @override
  String get language => 'Bahasa';

  @override
  String get systemLanguage => 'Bahasa Sistem';

  @override
  String get general => 'Umum';

  @override
  String get ui => 'UI';

  @override
  String get autoLoadProfiles => 'Muat Profil Otomatis';

  @override
  String get autoLoadProfilesSubtitle => 'Muat profil saat pembaca dipilih';

  @override
  String get loadProfileIcons => 'Muat Ikon Profil';

  @override
  String get loadProfileIconsSubtitle =>
      'Ambil ikon profil dari eUICC (lebih lambat)';

  @override
  String get useNekokoIcons => 'Gunakan Ikon Operator';

  @override
  String get useNekokoIconsSubtitle =>
      'Ambil ikon operator dari operator-icons';

  @override
  String get forceDeviceDropdown => 'Paksa Dropdown Perangkat';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Selalu gunakan dropdown untuk memilih perangkat';

  @override
  String get sizeDisplayUnit => 'Satuan Tampilan Ukuran';

  @override
  String get sizeDisplayUnitSubtitle =>
      'Format satuan untuk menampilkan ukuran penyimpanan';

  @override
  String get phoneFormat => 'Format Nomor Telepon';

  @override
  String get phoneFormatSubtitle => 'Format untuk menampilkan nomor telepon';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get notificationSettings => 'Pengaturan Notifikasi';

  @override
  String get notificationSettingsSubtitle =>
      'Konfigurasi pemrosesan dan penghapusan otomatis';

  @override
  String get notificationHistory => 'Riwayat Notifikasi';

  @override
  String get notificationHistorySubtitle =>
      'Cari, kelola, dan kirim ulang notifikasi terkirim';

  @override
  String get tagsAndReminders => 'Tag & Pengingat';

  @override
  String get tagManager => 'Pengelola Tag';

  @override
  String get tagManagerSubtitle => 'Buat dan edit tag profil';

  @override
  String get tagReminders => 'Pengingat Tag';

  @override
  String get tagRemindersSubtitle =>
      'Notifikasi terjadwal berdasarkan tag tanggal';

  @override
  String get manageTagsAndReminders => 'Kelola Tag & Pengingat';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Konfigurasi tag, izin, dan uji peringatan';

  @override
  String get viewScheduledReminders => 'Lihat Pengingat Terjadwal';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Kelola notifikasi berbasis tag yang akan datang';

  @override
  String get connectivity => 'Konektivitas';

  @override
  String get remoteReaders => 'Pembaca Jarak Jauh';

  @override
  String get remoteReadersSubtitle =>
      'Konfigurasi aplikasi pendamping RemoCard';

  @override
  String get enableBle => 'Konektor Bluetooth';

  @override
  String get enableBleSubtitle =>
      'Aktifkan pemindaian dan koneksi ke pembaca Bluetooth';

  @override
  String get enableCcid => 'Konektor USB CCID';

  @override
  String get enableCcidSubtitle => 'Aktifkan pembaca kartu pintar USB (CCID)';

  @override
  String get enableOmapi => 'Konektor OMAPI';

  @override
  String get enableOmapiSubtitle =>
      'Aktifkan fungsi Open Mobile API untuk pengelolaan eUICC berbasis OMAPI.';

  @override
  String get enableTmapi => 'Konektor Telephony API';

  @override
  String get enableTmapiSubtitle =>
      'Aktifkan fungsi Telephony API untuk pengelolaan eUICC berbasis SIM.';

  @override
  String get readerTypes => 'Jenis Pembaca';

  @override
  String get readerTypesSubtitle =>
      'Kelola jenis pembaca yang aktif (CCID, Bluetooth, Jarak Jauh, dll.)';

  @override
  String get enabledReaderTypes => 'Jenis Pembaca Aktif';

  @override
  String get enabledReaderTypesSubtitle =>
      'Atur jenis pembaca yang tersedia di aplikasi';

  @override
  String get remoteReaderSettings => 'Pengaturan Pembaca Jarak Jauh';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Konfigurasi server dan koneksi pembaca jarak jauh';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle =>
      'Pembaca kartu pintar USB dan perangkat PC/SC';

  @override
  String get phoenixReaderTitle => 'Pembaca serial Phoenix';

  @override
  String get phoenixReaderSubtitle =>
      'Pembaca Phoenix/Smartmouse RS-232 pada port COM (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle =>
      'Pembaca dan penulis kartu pintar Bluetooth LE';

  @override
  String get remoteReadersTitle => 'Pembaca Jarak Jauh';

  @override
  String get remoteReadersConnectorSubtitle =>
      'Pembaca kartu pintar jarak jauh yang terhubung melalui jaringan';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Slot kartu SIM bawaan melalui Open Mobile API';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle =>
      'Slot kartu SIM bawaan melalui Telephony API';

  @override
  String get remoteServerConfiguration => 'Konfigurasi Server Jarak Jauh';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Kelola server pembaca jarak jauh dan pengaturan koneksi';

  @override
  String get enableBrowser => 'Aktifkan Browser';

  @override
  String get enableBrowserSubtitle =>
      'Tampilkan tab browser tambahan seperti Toko, Beli, atau Bantuan';

  @override
  String get transport => 'Transport';

  @override
  String get disableRefreshFlags => 'Nonaktifkan Flag Refresh';

  @override
  String get disableRefreshFlagsSubtitle =>
      'Tidak berlaku untuk pembaca eksternal';

  @override
  String get apduMaxSegmentSize => 'Ukuran Segmen Maks. APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'Ukuran data maksimum per potongan APDU';

  @override
  String get ensureSingleChannel => 'Pastikan Saluran Tunggal';

  @override
  String get ensureSingleChannelSubtitle =>
      'Tutup saluran logis lain sebelum membuka yang baru';

  @override
  String get analytics => 'Analitik & Layanan Cloud';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle =>
      'Analisis data instalasi untuk prediksi yang lebih baik';

  @override
  String get developer => 'Pengembang';

  @override
  String get developerMode => 'Mode Pengembang';

  @override
  String get developerModeSubtitle => 'Aktifkan fitur debugging lanjutan';

  @override
  String get exportDatabase => 'Ekspor Database';

  @override
  String get exportDatabaseSubtitle =>
      'Simpan salinan database aplikasi ke penyimpanan eksternal.';

  @override
  String get openDatabaseFolder => 'Buka Folder Database';

  @override
  String get openDatabaseFolderSubtitle =>
      'Tampilkan folder penyimpanan lokal di penjelajah file';

  @override
  String get decodeAsn1 => 'Dekode Log ASN.1 (Lambat)';

  @override
  String get decodeAsn1Subtitle => 'Sangat memengaruhi performa';

  @override
  String get viewAppLogs => 'Lihat Log Aplikasi';

  @override
  String get viewAppLogsSubtitle => 'Lihat log aplikasi yang dikumpulkan';

  @override
  String get about => 'Tentang';

  @override
  String get version => 'Versi';

  @override
  String get build => 'Build';

  @override
  String get checkUpdates => 'Periksa Pembaruan';

  @override
  String get checkUpdatesSubtitle =>
      'Periksa versi baru secara otomatis saat aplikasi dibuka';

  @override
  String get licenses => 'Lisensi Open Source';

  @override
  String get licensesSubtitle =>
      'Informasi lisensi pustaka open source yang digunakan';

  @override
  String get noUpdatesFound => 'Tidak ada pembaruan';

  @override
  String get profilesTitle => 'Profil';

  @override
  String get switchEstkSlot => 'Ganti Slot eSTK';

  @override
  String get notificationsButton => 'Notifikasi';

  @override
  String get downloadProfile => 'Unduh Profil';

  @override
  String get reconnect => 'Hubungkan Ulang';

  @override
  String get bluetoothNotConnected => 'Bluetooth Tidak Terhubung';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Pastikan Bluetooth aktif dan perangkat berada di dekat Anda. Ketuk Hubungkan untuk mulai menggunakan perangkat ini.';

  @override
  String get bluetoothConnectionFailed => 'Koneksi Bluetooth Gagal';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Gagal terhubung ke perangkat Bluetooth.\n\n$error';
  }

  @override
  String get removeDevice => 'Hapus Perangkat';

  @override
  String get retryConnection => 'Hubungkan';

  @override
  String get remoteConnectionFailed => 'Koneksi Pembaca Jarak Jauh Gagal';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Pastikan server jarak jauh berjalan dan dapat diakses.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'Waktu operasi Bluetooth habis. Silakan coba lagi.';

  @override
  String get errorOmapiSecurity =>
      'Kesalahan keamanan: Akses ke kartu ditolak oleh OS atau aturan ARA-M.';

  @override
  String get errorApplicationNotFound =>
      'Aplikasi pengelola eUICC (ISD-R) tidak ditemukan. Kartu ini mungkin bukan eUICC yang valid.';

  @override
  String get changeSettings => 'Ubah Pengaturan';

  @override
  String get connectCompatibleReader =>
      'Hubungkan pembaca yang kompatibel untuk memulai.';

  @override
  String get connectReaderMessageBle =>
      'Anda juga dapat memindai perangkat Bluetooth yang kompatibel jika memiliki eUICC dengan Bluetooth.';

  @override
  String get connectReaderMessageNoBle =>
      'Pastikan pembaca CCID Anda terhubung ke komputer.';

  @override
  String get downloadSmartCardExtension => 'Unduh Ekstensi Smart Card';

  @override
  String get smartCardExtensionMessage =>
      'Ekstensi ini diperlukan untuk mengakses pembaca USB CCID di browser ini.';

  @override
  String get scanForBluetooth => 'Pindai Bluetooth';

  @override
  String get connectRemote => 'Hubungkan Jarak Jauh';

  @override
  String get noCardDetected => 'Kartu Tidak Terdeteksi';

  @override
  String get noCardDetectedMessage =>
      'Tidak ada eUICC aktif atau yang tidak didukung di slot ini.';

  @override
  String get noDataLoaded => 'Tidak terhubung';

  @override
  String get loadProfiles => 'Hubungkan';

  @override
  String get disconnect => 'Putuskan';

  @override
  String get disconnecting => 'Memutuskan...';

  @override
  String get profilesEmpty => 'Tidak Ada Profil di Kartu';

  @override
  String get profilesEmptyMessage => 'Kartu eUICC ini kosong.';

  @override
  String get renameProfile => 'Ganti Nama Profil';

  @override
  String get nickname => 'Nama Panggilan';

  @override
  String get enterProfileNickname => 'Masukkan nama panggilan profil';

  @override
  String get profileNicknameNote =>
      'Catatan: Tag dikelola terpisah melalui menu \'Kelola Tag\'.';

  @override
  String get useProfileIcon => 'Gunakan Ikon Profil';

  @override
  String get useProfileIconSubtitle => 'Ikon dari kartu eSIM';

  @override
  String get removeCustomIcon => 'Hapus Ikon Kustom';

  @override
  String get noRemoteIcon => 'Tidak ada ikon jarak jauh untuk operator ini';

  @override
  String get cancel => 'Batal';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get refresh => 'Muat Ulang';

  @override
  String get initializing => 'Menginisialisasi...';

  @override
  String get refreshingProfiles => 'Memuat ulang profil...';

  @override
  String get retrievingEid => 'Mengambil EID dan Info...';

  @override
  String get updatingProfile => 'Memperbarui profil...';

  @override
  String get manageIsdR => 'Kelola AID ISD-R';

  @override
  String get manageIsdRSubtitle =>
      'Konfigurasi Application ID default untuk eUICC';

  @override
  String get transportFailed => 'Transport Gagal';

  @override
  String get remoteTransportFailedMessage =>
      'Terhubung ke server jarak jauh, tetapi perintah gagal. Biasanya ini berarti perangkat jarak jauh sedang sibuk atau terputus dari kartu. Coba lagi?';

  @override
  String get retry => 'Coba lagi';

  @override
  String get scanningForReaders => 'Memindai pembaca...';

  @override
  String get switchedEstkSlot => 'Slot eSTK Diganti';

  @override
  String get scanningForUnresponsiveDevices =>
      'Memindai perangkat yang tidak merespons...';

  @override
  String get resettingConnection => 'Mengatur ulang koneksi...';

  @override
  String get connectingToReader => 'Menghubungkan ke pembaca...';

  @override
  String get waitingForBluetooth => 'Menunggu Bluetooth menyala...';

  @override
  String get connectingOverBluetooth => 'Menghubungkan melalui Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Menghubungkan melalui Bluetooth (percobaan $attempt dari $total)...';
  }

  @override
  String get discoveringReaderServices => 'Mencari layanan pembaca...';

  @override
  String get settingUpBluetoothLink => 'Menyiapkan tautan Bluetooth...';

  @override
  String get authenticatingWithReader => 'Mengautentikasi dengan pembaca...';

  @override
  String get initializingReader => 'Menginisialisasi pembaca...';

  @override
  String get switchingReaderToEuiccMode =>
      'Mengalihkan pembaca ke mode eUICC...';

  @override
  String get waitingForReaderRestart => 'Menunggu pembaca dimulai ulang...';

  @override
  String get moreOptions => 'Opsi lainnya';

  @override
  String get retrievingProfiles => 'Mengambil profil...';

  @override
  String get savingProfileMetadata => 'Menyimpan metadata profil...';

  @override
  String get enablingProfile => 'Mengaktifkan profil...';

  @override
  String get disablingProfile => 'Menonaktifkan profil...';

  @override
  String get deleteProfile => 'Hapus Profil';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'Yakin ingin menghapus profil $profileName?\nTindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get deletingProfile => 'Menghapus profil...';

  @override
  String get deleting => 'Menghapus...';

  @override
  String get dataUsage => 'Penggunaan Data';

  @override
  String get details => 'Detail';

  @override
  String get rename => 'Ganti Nama';

  @override
  String get changeIcon => 'Ganti Ikon';

  @override
  String get manageTags => 'Kelola Tag';

  @override
  String get copyIccid => 'Salin ICCID';

  @override
  String get notificationProcessingError =>
      'Tidak dapat menjalankan operasi saat notifikasi sedang diproses';

  @override
  String get operationInProgressError =>
      'Operasi sedang berlangsung, harap tunggu';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID disalin: $iccid';
  }

  @override
  String get operationRestricted => 'Operasi Dibatasi';

  @override
  String get notificationProcessingDownloadError =>
      'Notifikasi masih diproses. Harap tunggu hingga selesai sebelum mengunduh profil baru.';

  @override
  String get operational => 'Operasional';

  @override
  String get test => 'Uji';

  @override
  String get provisioning => 'Provisioning';

  @override
  String get profileDetails => 'Detail Profil';

  @override
  String get profileDetailsSubtitle =>
      'Informasi dari eUICC untuk slot profil ini.';

  @override
  String get enabled => 'Aktif';

  @override
  String get disabled => 'Nonaktif';

  @override
  String get tagsManagedSeparately =>
      'Catatan: Tag dikelola terpisah melalui menu \'Kelola Tag\'.';

  @override
  String get changeProfileIcon => 'Ganti Ikon Profil';

  @override
  String get selectFromGallery => 'Pilih dari Galeri';

  @override
  String get nekokoOperatorIcon => 'Ikon operator';

  @override
  String get iconFromEsim => 'Ikon dari kartu eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'Gagal memperbarui ikon: $error';
  }

  @override
  String get failedToReadImage => 'Gagal membaca file gambar';

  @override
  String get failedToProcessImage => 'Gagal memproses gambar';

  @override
  String get customIconSet => 'Ikon kustom berhasil dipasang';

  @override
  String get noMccMnc => 'Tidak ada MCC/MNC untuk profil ini';

  @override
  String get fetchingRemoteIcon => 'Mengambil ikon jarak jauh...';

  @override
  String get remoteIconSaved => 'Ikon jarak jauh disimpan sebagai ikon kustom';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Gagal mengambil ikon jarak jauh: $error';
  }

  @override
  String get noProfileIcon => 'Tidak ada ikon profil';

  @override
  String get profileIconSaved => 'Ikon profil disimpan sebagai ikon kustom';

  @override
  String get customIconRemoved => 'Ikon kustom dihapus';

  @override
  String get failed => 'Gagal';

  @override
  String euiccError(Object action) {
    return 'eUICC mengembalikan kesalahan saat mencoba $action profil.';
  }

  @override
  String get dismiss => 'Tutup';

  @override
  String get dataPlan => 'Paket Data';

  @override
  String get used => 'terpakai';

  @override
  String get total => 'total';

  @override
  String expires(Object date) {
    return 'Berakhir: $date';
  }

  @override
  String get close => 'Tutup';

  @override
  String get server => 'Server';

  @override
  String get switchFailed => 'Gagal beralih';

  @override
  String get deviceRefreshFailed => 'Gagal memuat ulang perangkat';

  @override
  String get euiccOptions => 'Opsi eUICC';

  @override
  String get euiccInfo => 'Info eUICC';

  @override
  String get hideEid => 'Sembunyikan EID';

  @override
  String get showEid => 'Tampilkan EID';

  @override
  String get copyEid => 'Salin EID';

  @override
  String get eidCopied => 'EID disalin ke papan klip';

  @override
  String get connectRemotes => 'Hubungkan Jarak Jauh';

  @override
  String get configureRemotes => 'Konfigurasi Jarak Jauh';

  @override
  String get connectingToRemoteReaders =>
      'Menghubungkan ke pembaca jarak jauh di latar belakang...';

  @override
  String get noRemoteReadersFound => 'Tidak ada pembaca jarak jauh ditemukan';

  @override
  String connectedRemoteReaders(Object count) {
    return '$count pembaca jarak jauh terhubung';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Gagal menghubungkan pembaca jarak jauh: $error';
  }

  @override
  String get remoteReaderPassword => 'Kata Sandi Pembaca Jarak Jauh';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Pembaca jarak jauh ini memerlukan kata sandi.';

  @override
  String get password => 'Kata Sandi';

  @override
  String get deleteConnection => 'Hapus Koneksi';

  @override
  String get connect => 'Hubungkan';

  @override
  String get remoteReaderConnectionFailed => 'Koneksi Pembaca Jarak Jauh Gagal';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Pastikan server jarak jauh berjalan dan dapat diakses.\n\n$error';
  }

  @override
  String get connectReader =>
      'Hubungkan pembaca yang kompatibel untuk memulai.';

  @override
  String get connectReaderSubtitleBle =>
      'Anda juga dapat memindai perangkat Bluetooth yang kompatibel jika memiliki eUICC yang mendukung Bluetooth.';

  @override
  String get connectReaderSubtitleCcid =>
      'Pastikan pembaca CCID Anda terhubung ke komputer.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Pastikan pembaca Phoenix (serial) Anda tercolok, lalu aktifkan di Pengaturan → Jenis pembaca.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Pastikan pembaca CCID Anda terhubung. Menggunakan pembaca serial Phoenix? Aktifkan di Pengaturan → Jenis pembaca.';

  @override
  String get downloadExtension => 'Unduh Ekstensi Smart Card';

  @override
  String get downloadExtensionSubtitle =>
      'Ekstensi ini diperlukan untuk mengakses pembaca USB CCID di browser ini.';

  @override
  String get cardUnsupported => 'Kartu Tidak Didukung';

  @override
  String get cardUnsupportedSubtitle =>
      'Kartu ini kemungkinan bukan eUICC, tidak didukung oleh pembaca ini, atau sedang digunakan oleh aplikasi lain.';

  @override
  String get omapiWelcome =>
      'Kabar baik — perangkat Anda mendukung OMAPI dan kemungkinan besar kompatibel dengan kartu yang dapat dilepas!';

  @override
  String get supportedDevices => 'Perangkat yang Didukung';

  @override
  String get aboutAram => 'Tentang ARA-M';

  @override
  String get accessDenied => 'Akses Ditolak';

  @override
  String get accessDeniedSubtitle =>
      'Hak istimewa operator diperlukan untuk mengakses eUICC ini. Daftar izin ARA-M kartu tidak cocok dengan tanda tangan aplikasi.';

  @override
  String get noCardDetectedSubtitle =>
      'Tidak ditemukan eUICC yang tidak didukung atau aktif di slot ini.';

  @override
  String get noProfilesInstalled => 'Tidak ada profil terpasang';

  @override
  String get noProfilesInstalledSubtitle => 'Kartu eUICC ini kosong.';

  @override
  String get cardRefreshingTitle => 'Kartu Sedang Diperbarui';

  @override
  String get cardRefreshingMessage =>
      'Kartu sedang memperbarui statusnya. Daftar profil tidak dapat diambil saat ini. Harap tunggu beberapa detik, lalu coba lagi.';

  @override
  String get useRemoteIcon => 'Gunakan Ikon Jarak Jauh';

  @override
  String get bleDisconnectedTitle => 'Koneksi Bluetooth Terputus';

  @override
  String get bleDisconnectedMessage =>
      'Koneksi ke pembaca kartu tiba-tiba terputus. Pastikan pembaca berada di dekat Anda dan dalam keadaan menyala.';

  @override
  String get cardStuckRefreshingMessage =>
      'Perubahan status profil sedang berlangsung - coba cabut dan pasang kembali kartu SIM secara manual jika macet.';

  @override
  String get cardNeedsReplugTitle => 'Pasang ulang kartu SIM';

  @override
  String get cardNeedsReplugMessage =>
      'Kartu tidak memberikan applet eUICC-nya, sehingga tidak dapat dikelola saat ini. Lepaskan kartu SIM dan masukkan kembali, lalu coba sekali lagi.';

  @override
  String get activationCodeTitle => 'Kode Aktivasi';

  @override
  String get activationCodeSubtitle =>
      'Pindai kode QR, letakkan gambar, atau masukkan string LPA secara manual.';

  @override
  String get fullActivationCodeLabel => 'Kode Aktivasi Lengkap';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Tempel dari Papan Klip';

  @override
  String get selectFromGalleryTooltip => 'Pilih dari Galeri';

  @override
  String get scanQrCodeTooltip => 'Pindai Kode QR';

  @override
  String get smdpAddressLabel => 'Alamat SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'Matching ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'OID SM-DP+';

  @override
  String get confirmationCodeLabel => 'Kode Konfirmasi';

  @override
  String get confirmationCodeHint => 'Masukkan kode rahasia';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get invalidLpaClipboard =>
      'Papan klip tidak berisi string LPA yang valid.';

  @override
  String get invalidFqdnFormat => 'Format FQDN tidak valid';

  @override
  String get invalidMatchingIdChars => 'Karakter tidak valid dalam Matching ID';

  @override
  String get invalidOidFormat => 'Format OID tidak valid (mis. 1.2.840...)';

  @override
  String get activationCodeRequired => 'Kode aktivasi wajib diisi';

  @override
  String get invalidLpaFormatGeneric => 'Format LPA tidak valid';

  @override
  String get smdpAddressRequired => 'Alamat SM-DP+ wajib diisi';

  @override
  String get loadingNotifications => 'Memuat notifikasi...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle =>
      'Eksperimental; memerlukan pembaca eksternal yang kompatibel';

  @override
  String get vowifiDisclaimerTitle => 'Aktifkan VoWiFi eksperimental?';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi masih eksperimental. Fitur ini berkomunikasi langsung dengan operator seluler Anda dan hanya berfungsi dengan pembaca SIM/eSIM eksternal yang kompatibel dan mendukung APDU mentah. Kompatibilitas operator dan pembaca dapat berbeda-beda.';

  @override
  String get vowifiAutoRenewTitle => 'Perpanjang sesi otomatis';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Perpanjang sesi yang waktunya tersisa kurang dari 10%, dengan beralih profil dan melakukan autentikasi bila diperlukan.';

  @override
  String get vowifiAutoRenewEnabled => 'Perpanjangan otomatis aktif';

  @override
  String get vowifiAutoRenewDue => 'Perlu diperpanjang (<10% tersisa)';

  @override
  String get processing => 'Memproses...';

  @override
  String get analyzingImage => 'Menganalisis gambar...';

  @override
  String get noQrFoundInImage => 'Tidak ada kode QR dalam gambar';

  @override
  String get invalidAcInImage => 'Kode aktivasi dalam gambar tidak valid';

  @override
  String get invalidAcFormatDetailed =>
      'Format Kode Aktivasi tidak valid. Harus diawali dengan LPA:1\$...';

  @override
  String get downloadProfileTitle => 'Unduh Profil';

  @override
  String get connectingToEuicc => 'Menghubungkan ke eUICC...';

  @override
  String get gettingChallenge => 'Mengambil Challenge eUICC...';

  @override
  String get authenticatingWithSmdp => 'Mengautentikasi dengan SM-DP+...';

  @override
  String get verifyingSignatures => 'Memverifikasi Tanda Tangan SM-DP+...';

  @override
  String get retrievingMetadata => 'Mengambil Metadata Profil...';

  @override
  String get preparingDownload => 'Menyiapkan unduhan...';

  @override
  String get preparingEuicc => 'Menyiapkan eUICC...';

  @override
  String get fetchingProfilePackage => 'Mengambil Paket Profil...';

  @override
  String installing(Object sent, Object total) {
    return 'Memasang ($sent / $total byte)...';
  }

  @override
  String get finalizing => 'Menyelesaikan (Memperbarui info penyimpanan)...';

  @override
  String get profileInstalledSuccessfully => 'Profil berhasil dipasang!';

  @override
  String get provider => 'Penyedia';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Penyimpanan';

  @override
  String get free => 'Kosong';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Ekspor Sertifikat';

  @override
  String get euiccCert => 'Sertifikat eUICC';

  @override
  String get eumCert => 'Sertifikat EUM';

  @override
  String get enterConfirmationCode =>
      'Masukkan kode yang diminta oleh operator Anda';

  @override
  String get confirmationCodeRequired => 'Kode konfirmasi wajib diisi';

  @override
  String get download => 'Unduh';

  @override
  String get installationSuccessful => 'Pemasangan Berhasil';

  @override
  String get installationSuccessMessage =>
      'Profil berhasil dipasang di eUICC Anda.';

  @override
  String get consumed => 'Terpakai';

  @override
  String get enableProfileNow => 'Aktifkan Profil Sekarang';

  @override
  String get done => 'Selesai';

  @override
  String get profileEnabledSuccessfully => 'Profil berhasil diaktifkan';

  @override
  String get enterNewProfileName =>
      'Masukkan nama baru untuk profil ini agar lebih mudah dikenali.';

  @override
  String get profileName => 'Nama Profil';

  @override
  String get profileNameHint => 'mis. Perjalanan Kerja';

  @override
  String get profileRenamedSuccessfully => 'Profil berhasil diganti nama';

  @override
  String get downloadFailed => 'Unduhan Gagal';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get savedSuccessfully => 'Berhasil disimpan';

  @override
  String get saveCertificate => 'Simpan Sertifikat';

  @override
  String get searchingForReaders => 'Mencari pembaca...';

  @override
  String get initializationError => 'Kesalahan Inisialisasi';

  @override
  String get noReadersFound => 'Pembaca Tidak Ditemukan';

  @override
  String get noReadersFoundMessage =>
      'Pasang pembaca yang kompatibel atau pindai perangkat BLE untuk mengelola profil eSIM Anda.';

  @override
  String get scanBle => 'Pindai BLE';

  @override
  String get reminderDetails => 'Detail Pengingat';

  @override
  String get profileNotFound => 'Profil tidak ditemukan';

  @override
  String get resending => 'Mengirim ulang...';

  @override
  String get noAddressInNotification =>
      'Tidak ada alamat dalam data notifikasi';

  @override
  String get sentSuccessfully => 'Berhasil dikirim';

  @override
  String get sendFailed => 'Gagal mengirim';

  @override
  String get copiedCurl => 'Perintah cURL disalin ke papan klip';

  @override
  String get noAddressToExport => 'Tidak ada alamat untuk diekspor';

  @override
  String get noHistoryAvailable => 'Tidak ada riwayat';

  @override
  String get searchByIccid => 'Cari berdasarkan ICCID...';

  @override
  String get resendNotification => 'Kirim ulang notifikasi';

  @override
  String get exportAsCurl => 'Ekspor sebagai cURL';

  @override
  String get viewDetails => 'Lihat detail';

  @override
  String get deleteEntry => 'Hapus entri';

  @override
  String activeReminders(int count) {
    return '$count pengingat aktif';
  }

  @override
  String get noScheduledReminders => 'Tidak ada pengingat terjadwal';

  @override
  String get remindersAppearWhen =>
      'Pengingat muncul saat Anda menambahkan tag tanggal ke profil.';

  @override
  String activeTagsCount(int count) {
    return '$count tag aktif di semua profil';
  }

  @override
  String get searchTagsOrProfiles => 'Cari tag atau profil...';

  @override
  String get noTagsFound => 'Tag tidak ditemukan';

  @override
  String get addTagsFromProfileMenu =>
      'Tambahkan tag ke profil Anda dari menu edit profil agar muncul di sini.';

  @override
  String get expired => 'Kedaluwarsa';

  @override
  String daysLeft(int count) {
    return 'Sisa $count hr';
  }

  @override
  String hoursLeft(int count) {
    return 'Sisa $count jam';
  }

  @override
  String get expiresSoon => 'Segera kedaluwarsa';

  @override
  String get soon => 'segera';

  @override
  String get activeTags => 'Tag Aktif';

  @override
  String get addNewTag => 'Tambah Tag Baru';

  @override
  String get noTagsAssigned => 'Profil ini belum memiliki tag';

  @override
  String get textTagHint => 'Tag teks (mis. Kerja, Perjalanan)';

  @override
  String get addDateExpiryTag => 'Tambah Tag Tanggal/Kedaluwarsa';

  @override
  String get addNoteOptional => 'Tambah Catatan (Opsional)';

  @override
  String get add => 'Tambah';

  @override
  String get noteHint => 'mis. Kedaluwarsa, 10GB, dll.';

  @override
  String get invalidHexString => 'String Hex Tidak Valid';

  @override
  String get resetToDefaults => 'Setel Ulang ke Default';

  @override
  String get resetToDefaultsSuccess => 'Disetel ulang ke default';

  @override
  String get addAidHex => 'Tambah AID (Hex)';

  @override
  String get manageAutoNotif => 'Kelola pemrosesan notifikasi otomatis';

  @override
  String get automaticProcessing => 'PEMROSESAN OTOMATIS';

  @override
  String get notifProcessingInfo =>
      'Memproses notifikasi membantu sinkronisasi antara eUICC Anda dan server SM-DP+ (operator). Menghapus notifikasi yang telah dikirim menjaga penyimpanan kartu tetap bersih.';

  @override
  String get enabling => 'Pengaktifan';

  @override
  String get afterEnabling => 'Setelah mengaktifkan profil';

  @override
  String get disabling => 'Penonaktifan';

  @override
  String get afterDisabling => 'Setelah menonaktifkan profil';

  @override
  String get installation => 'Pemasangan';

  @override
  String get afterDownload => 'Setelah mengunduh profil';

  @override
  String get deletion => 'Penghapusan';

  @override
  String get afterDeletion => 'Setelah menghapus profil';

  @override
  String get autoSend => 'Kirim Otomatis';

  @override
  String get autoSendSubtitle => 'Kirim ke server secara otomatis';

  @override
  String get autoRemove => 'Hapus Otomatis';

  @override
  String get autoRemoveSubtitle => 'Hapus dari kartu setelah dikirim';

  @override
  String get removeWithoutSending => 'Hapus Tanpa Mengirim';

  @override
  String get removeWithoutSendingSubtitle =>
      'Gunakan dengan hati-hati: server tidak akan diberi tahu';

  @override
  String get permissionsActive => 'Izin Aktif';

  @override
  String get permissionsRequired => 'Izin Diperlukan';

  @override
  String get appCanSendNotif => 'Aplikasi dapat mengirim notifikasi sistem';

  @override
  String get requiredForReminders => 'Diperlukan untuk peringatan pengingat';

  @override
  String get unsupportedPlatformCheck =>
      'Pemeriksaan izin tidak didukung di platform ini. Silakan uji secara manual.';

  @override
  String get couldNotVerifyStatus =>
      'Tidak dapat memverifikasi status. Silakan periksa Pengaturan secara manual.';

  @override
  String get testNotificationTitle => 'Uji Notifikasi';

  @override
  String get seconds => 'detik';

  @override
  String get startTest => 'Mulai Uji';

  @override
  String get sendingNotif => 'Mengirim...';

  @override
  String get hostIpLabel => 'Nama Host / IP';

  @override
  String get portLabel => 'Port';

  @override
  String get passwordOptionalLabel => 'Kata Sandi (Opsional)';

  @override
  String get configuredServers => 'Server yang Dikonfigurasi';

  @override
  String get secureHttps => 'Aman (HTTPS)';

  @override
  String get insecureHttp => 'Tidak Aman (HTTP)';

  @override
  String get urlCopied => 'URL disalin';

  @override
  String get serverAddedSuccessfully => 'Server berhasil ditambahkan';

  @override
  String get authFailedCheckPassword =>
      'Autentikasi gagal. Periksa kata sandi.';

  @override
  String get addNewServer => 'Tambah Server Baru';

  @override
  String get autoLoadRemotes => 'Muat Otomatis Perangkat Jarak Jauh';

  @override
  String get autoLoadRemotesSubtitle =>
      'Otomatis terhubung ke server yang dikonfigurasi saat aplikasi dimulai';

  @override
  String get getRemoCardGitHub => 'Dapatkan RemoCard dari GitHub';

  @override
  String get instructions => 'Petunjuk:';

  @override
  String get instruction1 =>
      '1. Pasang aplikasi RemoCard di perangkat Android Anda.';

  @override
  String get instruction2 => '2. Jalankan server di setiap aplikasi RemoCard.';

  @override
  String get instruction3 => '3. Masukkan alamat IP di sini.';

  @override
  String get instruction4 =>
      '4. Semua slot SIM jarak jauh akan muncul di daftar perangkat.';

  @override
  String get appLogsCopied => 'Log disalin ke papan klip';

  @override
  String get aramInfoTitle => 'Informasi ARA-M';

  @override
  String get aramInfoSubtitle => 'Detail Access Rule Applet';

  @override
  String get whatIsAram => 'Apa itu ARA-M?';

  @override
  String get aramDescription =>
      'Access Rule Applet (ARA-M) adalah mekanisme pada eUICC (eSIM) dan kartu SIM yang menentukan aplikasi mana yang diizinkan mengelola profil atau melakukan operasi tingkat rendah. Jika hash aplikasi tidak ada dalam daftar izin ARA-M kartu, sistem Android akan memblokir akses sehingga muncul kesalahan \'Akses Ditolak\'.';

  @override
  String get appCertHashes => 'Hash Sertifikat Aplikasi';

  @override
  String get aramHashInstruction =>
      'Untuk memberikan akses ke aplikasi ini, Anda mungkin perlu menambahkan hash sertifikat SHA-1 berikut ke aturan ARA-M kartu Anda. Hash ini unik untuk sertifikat build aplikasi Anda saat ini.';

  @override
  String get aramSigningHistoryInstruction =>
      'Demi kompatibilitas di berbagai versi Android, tambahkan semua hash sertifikat SHA-1 di bawah ke aturan ARA-M kartu Anda. Setelah peningkatan kunci penandatanganan aplikasi, versi Android yang berbeda dapat memeriksa sertifikat yang berbeda dari riwayat penandatanganan yang terverifikasi.';

  @override
  String get certSha1Hash => 'Hash SHA-1 Sertifikat';

  @override
  String get unavailable => 'Tidak tersedia';

  @override
  String get troubleshooting => 'Pemecahan Masalah';

  @override
  String get troubleStep1 =>
      'Pastikan Anda menggunakan Pembaca Kartu yang benar.';

  @override
  String get troubleStep2 =>
      'Jika menggunakan kartu fisik, periksa apakah itu kartu uji atau kartu produksi (kartu produksi sering mengunci ARA-M).';

  @override
  String get troubleStep3 =>
      'Hash di atas bergantung pada versi aplikasi yang Anda gunakan: Debug, Reguler, atau Privileged (Magisk).';

  @override
  String get troubleStep4 =>
      'Pertimbangkan untuk menggunakan build Privileged (Magisk) yang dapat melewati beberapa batasan API Android.';

  @override
  String get hashCopied => 'Hash disalin ke papan klip';

  @override
  String get aidCopied => 'AID disalin ke papan klip';

  @override
  String get lastSeen => 'Terakhir Terlihat';

  @override
  String get unknownProvider => 'Penyedia Tidak Dikenal';

  @override
  String get unknownProfile => 'Profil Tidak Dikenal';

  @override
  String get tags => 'Tag';

  @override
  String get noTags => 'Tidak ada tag';

  @override
  String records(int count) {
    return '$count catatan';
  }

  @override
  String get bytes => 'byte';

  @override
  String get responseCode => 'Kode Respons';

  @override
  String get responseBody => 'Isi Respons';

  @override
  String get type => 'Jenis';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profil',
      one: '1 profil',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'AID ISD-R';

  @override
  String get configureDefaultAids => 'Konfigurasikan Application ID default';

  @override
  String get addAidHexHint => 'Tambah AID (Hex)';

  @override
  String get notificationProcessing => 'Notifikasi';

  @override
  String get manageAutoNotification => 'Kelola pemrosesan notifikasi otomatis';

  @override
  String get notificationProcessingHelp =>
      'Memproses notifikasi membantu sinkronisasi antara eUICC Anda dan server SM-DP+ (operator). Menghapus notifikasi yang telah dikirim menjaga penyimpanan kartu tetap bersih.';

  @override
  String get notificationProcessingTimings => 'Waktu pemrosesan';

  @override
  String get notificationProcessingTimingsHelp =>
      'Pilih kapan pemrosesan notifikasi otomatis dijalankan. Beberapa waktu yang penting untuk keamanan hanya dapat dinonaktifkan saat Mode Pengembang aktif.';

  @override
  String get afterEnablingProfile => 'Setelah mengaktifkan profil';

  @override
  String get afterDisablingProfile => 'Setelah menonaktifkan profil';

  @override
  String get afterProfileDownload => 'Setelah mengunduh profil';

  @override
  String get afterProfileDeletion => 'Setelah menghapus profil';

  @override
  String get initialLoad => 'Pemuatan awal';

  @override
  String get processNotificationsOnInitialLoad =>
      'Proses notifikasi setelah profil selesai dimuat';

  @override
  String get afterSwitchingProfile => 'Setelah beralih profil';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Proses notifikasi setelah mengaktifkan atau menonaktifkan profil';

  @override
  String get beforeProfileDownload => 'Sebelum unduh profil';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Proses notifikasi sebelum memulai unduhan profil';

  @override
  String get afterProfileInstalled => 'Setelah profil terpasang';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Proses notifikasi setelah profil terpasang';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Proses notifikasi setelah profil dihapus';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Aktifkan Mode Pengembang untuk menonaktifkan waktu ini.';

  @override
  String get sendToServerAutomatically => 'Kirim ke server secara otomatis';

  @override
  String get removeFromCardAfterSending => 'Hapus dari kartu setelah dikirim';

  @override
  String get removeWithoutSendingCaution =>
      'Gunakan dengan hati-hati: server tidak akan diberi tahu';

  @override
  String get reminderSettings => 'Pengaturan Pengingat';

  @override
  String get appCanSendNotifications =>
      'Aplikasi dapat mengirim notifikasi sistem';

  @override
  String get requiredForReminderAlerts =>
      'Diperlukan untuk peringatan pengingat';

  @override
  String get enable => 'Aktifkan';

  @override
  String get permissionCheckNotSupported =>
      'Pemeriksaan izin tidak didukung di platform ini. Silakan uji secara manual.';

  @override
  String get testNotification => 'Uji Notifikasi';

  @override
  String get notificationsDisabledMessage =>
      'Notifikasi dinonaktifkan. Aktifkan di pengaturan sistem untuk menerima pengingat.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get applicationLogs => 'Log Aplikasi';

  @override
  String get refreshReload => 'Segarkan/Muat Ulang';

  @override
  String get toggleAutoScroll => 'Alihkan Gulir Otomatis';

  @override
  String get refreshDevices => 'Segarkan perangkat';

  @override
  String get scanBluetooth => 'Pindai Bluetooth';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => 'Koneksi gagal';

  @override
  String get downloadRemoCard => 'Unduh RemoCard';

  @override
  String get remoCardAndroidApp => 'Aplikasi Android untuk Remote Controller';

  @override
  String get resentSuccessfully => 'Berhasil dikirim ulang';

  @override
  String get resendFailed => 'Gagal mengirim ulang';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'Urutan';

  @override
  String get date => 'Tanggal';

  @override
  String errorWithDetails(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String exportFailed(String error) {
    return 'Gagal mengekspor database: $error';
  }

  @override
  String get sasAccreditation => 'Akreditasi SAS';

  @override
  String get firmwareVersion => 'Versi Firmware';

  @override
  String get beeSimFirmwareAction => 'Perbarui firmware BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'Pembaruan firmware BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'Pembaruan firmware BeeSIM tersedia. Pastikan kartu tetap menyala, Bluetooth terhubung, dan aplikasi tetap terbuka hingga selesai. Menghentikan pembaruan dapat membuat kartu untuk sementara tidak dapat digunakan.';

  @override
  String get beeSimFirmwareConfirm => 'Perbarui firmware';

  @override
  String get platformSupport => 'DUKUNGAN PLATFORM';

  @override
  String get rspVersion => 'Versi RSP';

  @override
  String get bppVersion => 'Versi BPP';

  @override
  String get gpVersion => 'Versi GlobalPlatform';

  @override
  String get certInfrastructure => 'INFRASTRUKTUR SERTIFIKAT';

  @override
  String get configuredAddresses => 'ALAMAT TERKONFIGURASI';

  @override
  String get defaultSmdpAddress => 'SM-DP+ Default';

  @override
  String get rootDsAddress => 'Root SM-DS';

  @override
  String get euiccSignCi => 'eUICC Sign CI';

  @override
  String get euiccVerifyCi => 'eUICC Verify CI';

  @override
  String get none => 'Tidak ada';

  @override
  String keysCount(int count) {
    return '$count kunci';
  }

  @override
  String get state => 'Status';

  @override
  String get profileClass => 'Kelas';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'SPESIFIKASI EUICC';

  @override
  String get sending => 'Mengirim...';

  @override
  String get failedToSaveTags => 'Gagal menyimpan tag';

  @override
  String get note => 'Catatan';

  @override
  String get notificationDetails => 'Detail Notifikasi';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String get status => 'Status';

  @override
  String get sent => 'Terkirim';

  @override
  String get pending => 'Tertunda';

  @override
  String get notifTypeInstall => 'Pasang';

  @override
  String get notifTypeDelete => 'Hapus';

  @override
  String get notifTypeEnable => 'Aktifkan';

  @override
  String get notifTypeDisable => 'Nonaktifkan';

  @override
  String get notifTypeRpmEnable => 'RPM Aktifkan';

  @override
  String get notifTypeRpmDisable => 'RPM Nonaktifkan';

  @override
  String get notifTypeRpmDelete => 'RPM Hapus';

  @override
  String get notifTypeLoadRpm => 'Muat RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return 'Yakin ingin menghapus notifikasi #$seq?';
  }

  @override
  String get notificationRemoved => 'Notifikasi dihapus';

  @override
  String failedToRemove(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get curlCopied => 'Perintah cURL disalin ke papan klip';

  @override
  String failedToGenerateCurl(String error) {
    return 'Gagal membuat cURL: $error';
  }

  @override
  String get noNotificationAddress => 'Tidak ada alamat notifikasi';

  @override
  String get sendingNotification => 'Mengirim notifikasi...';

  @override
  String get notifSentSuccessfully => 'Notifikasi berhasil dikirim';

  @override
  String get failedToSendNotification => 'Gagal mengirim notifikasi';

  @override
  String errorSendingNotification(String error) {
    return 'Kesalahan saat mengirim notifikasi: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count tertunda';
  }

  @override
  String get currentReader => 'Pembaca Saat Ini';

  @override
  String get errorLoadingNotifications => 'Gagal memuat notifikasi';

  @override
  String get allCaughtUp => 'Semua sudah beres';

  @override
  String get sequence => 'Urutan';

  @override
  String get operation => 'Operasi';

  @override
  String get profileNameLabel => 'Nama Profil';

  @override
  String get failedToSend => 'Gagal mengirim';

  @override
  String get onCard => 'Di kartu';

  @override
  String get sendNotification => 'Kirim notifikasi';

  @override
  String get deleteNotification => 'Hapus notifikasi';

  @override
  String get noNotifications => 'Tidak ada notifikasi';

  @override
  String get batchDownloadTitle => 'Unduh Massal';

  @override
  String get batchDownloadHint =>
      'Tempel beberapa kode LPA di sini (satu per baris, maks. 20)';

  @override
  String foundLpaCodes(int count) {
    return '$count kode LPA ditemukan';
  }

  @override
  String get startBatch => 'Mulai Unduh Massal';

  @override
  String get noLpaCodesFound => 'Tidak ada kode LPA yang valid';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Ruang tidak cukup. Menghentikan unduhan massal.';

  @override
  String get exportCsv => 'Ekspor ke CSV';

  @override
  String get exportedSuccessfully => 'Berhasil diekspor';

  @override
  String get exportResults => 'Ekspor Hasil';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Kode Konfirmasi';

  @override
  String get size => 'Ukuran';

  @override
  String get message => 'Pesan';

  @override
  String get remainingSpace => 'Ruang Tersisa';

  @override
  String get stopBatch => 'Hentikan Unduhan Massal';

  @override
  String get stopping => 'Menghentikan...';

  @override
  String get remove => 'Hapus';

  @override
  String get updateAvailable => 'Pembaruan Tersedia';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'Versi baru $appName tersedia (v$version b$build). Perbarui sekarang?';
  }

  @override
  String get updateAction => 'Perbarui';

  @override
  String get later => 'Nanti';

  @override
  String get changelog => 'Log Perubahan';

  @override
  String get sortBy => 'Urutkan menurut';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'Negara';

  @override
  String get sortAscending => 'Naik';

  @override
  String get sortDescending => 'Turun';

  @override
  String get searchProfiles => 'Cari profil...';

  @override
  String get noProfilesMatch =>
      'Tidak ada profil yang cocok dengan pencarian Anda.';

  @override
  String get sortDefault => 'Default';

  @override
  String get sortNickname => 'Nama panggilan';

  @override
  String get showProfileSearch => 'Tampilkan Pencarian Profil';

  @override
  String get showProfileSearchSubtitle =>
      'Tampilkan bilah cari dan urutkan di daftar profil';

  @override
  String get noReaderFound =>
      'Pembaca tidak ditemukan. Hubungkan adaptor eUICC Anda.';

  @override
  String get readyToInstallProfile => 'Siap memasang profil.';

  @override
  String get downloadHere => 'Unduh di Sini';

  @override
  String get manage => 'Kelola';

  @override
  String get buyCard => 'Kartu';

  @override
  String get buyData => 'Data';

  @override
  String get selectDevice => 'Pilih Perangkat';

  @override
  String get selectReaderTitle => 'Pilih Kartu';

  @override
  String get authorizeSigning => 'Otorisasi Penandatanganan';

  @override
  String get signingDescription =>
      'Sebuah situs web meminta tanda tangan aman dari eUICC Anda.';

  @override
  String get smdpAddress => 'Alamat SM-DP+';

  @override
  String get sign => 'Tanda tangani';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profil terpasang',
      one: '1 profil terpasang',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Perkiraan ukuran unduhan';

  @override
  String get phoneFormatInternationalOnly => 'Hanya Int\'l E.164';

  @override
  String get phoneFormatInternationalAndMobile => 'Int\'l & Seluler';

  @override
  String get phoneFormatInternationalAndAll => 'Int\'l & Nasional';

  @override
  String get phoneFormatOff => 'Nonaktif';

  @override
  String get settings_item_unit_b => 'Byte';

  @override
  String get settings_item_unit_kb => 'kB (1.000 Byte)';

  @override
  String get settings_item_unit_kib => 'kiB (1.024 Byte)';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB Adaptif';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB Adaptif';

  @override
  String get insufficientStorageWarning =>
      'Penyimpanan tidak cukup untuk pemasangan. Pemasangan mungkin gagal.';

  @override
  String get estimateProfileSize => 'Perkirakan Ukuran Profil';

  @override
  String get estimateProfileSizeSubtitle =>
      'Perkirakan ukuran metadata profil sebelum diunduh';

  @override
  String get customize => 'Sesuaikan';

  @override
  String get customizeDescription =>
      'Tentukan nama hex 6 karakter dan kata sandi baru untuk writer Anda.';

  @override
  String get customizeSuccess =>
      'Writer berhasil disesuaikan. Silakan pasangkan ulang perangkat.';

  @override
  String customizeFailed(String error) {
    return 'Gagal menyesuaikan writer: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'Kata sandi default akan berubah';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Perangkat ini terhubung dengan kata sandi default. Mengganti namanya akan mengatur kata sandi menjadi $password. Simpan kata sandi ini sebelum menghubungkan ulang.';
  }

  @override
  String get savedBleDevices => 'Perangkat BLE yang pernah terhubung';

  @override
  String get savedBleDevicesSubtitle =>
      'Lihat nama perangkat dan kata sandi yang tersimpan di perangkat ini';

  @override
  String get savedBleDevicesDescription =>
      'Setiap entri adalah kata sandi NBLESim yang tersimpan secara lokal. Kata sandi default juga disimpan.';

  @override
  String get noSavedBleDevices =>
      'Tidak ada perangkat BLE yang pernah terhubung.';

  @override
  String get deviceName => 'Nama Perangkat';

  @override
  String get success => 'Berhasil';

  @override
  String get devicePasswordHint => '6 karakter hex atau string kata sandi';

  @override
  String get sixHexChars => '6 karakter hex';

  @override
  String get database => 'Database';

  @override
  String exportSuccess(String path) {
    return 'Database diekspor ke $path';
  }

  @override
  String get importDatabase => 'Impor Database';

  @override
  String get importDatabaseSubtitle =>
      'Gabungkan baris dari file database lain';

  @override
  String get importDatabaseDialogTitle => 'Pilih file database untuk diimpor';

  @override
  String get importDatabaseTitle => 'Impor Database';

  @override
  String get importDatabaseContent =>
      'Ini akan menggabungkan baris dari database yang dipilih ke database Anda saat ini. Baris yang ada dengan kunci yang sama akan ditimpa. Lanjutkan?';

  @override
  String get import => 'Impor';

  @override
  String get importSuccess => 'Database berhasil diimpor';

  @override
  String importFailed(String error) {
    return 'Gagal mengimpor database: $error';
  }

  @override
  String get resetDatabase => 'Reset Database';

  @override
  String get resetDatabaseSubtitle =>
      'Hapus semua data aplikasi dan mulai ulang';

  @override
  String get resetDatabaseTitle => 'Reset Database Aplikasi';

  @override
  String get resetDatabaseContent =>
      'Ini akan menghapus sepenuhnya semua data, konfigurasi, dan log yang tersimpan secara lokal. Aplikasi akan ditutup. Lanjutkan?';

  @override
  String get deleteDatabase => 'Hapus Database';

  @override
  String resetFailed(String error) {
    return 'Gagal mereset database: $error';
  }

  @override
  String get deviceImei => 'TAC Perangkat';

  @override
  String get deviceImeiSubtitle => 'Digunakan untuk unduhan profil';

  @override
  String get editDeviceImei => 'Edit TAC Perangkat';

  @override
  String get editDeviceImeiInfo =>
      'Masukkan TAC 8 digit, atau IMEI 15 digit. TAC default: 35383741.';

  @override
  String get imeiDigits => 'Digit TAC atau IMEI';

  @override
  String get importAction => 'Impor';

  @override
  String get transferTitle => 'Transfer eSIM';

  @override
  String get transferAction => 'Transfer ke perangkat ini';

  @override
  String get transferCheckingEligibility => 'Memeriksa kelayakan…';

  @override
  String get transferReadingSource => 'Membaca SIM sumber…';

  @override
  String get transferContactingCarrier => 'Menghubungi operator…';

  @override
  String get transferIneligibleReader =>
      'Profil ini tidak dapat ditransfer pada pembaca ini. Autentikasi SIM sumber (EAP-AKA) tidak dapat dijangkau di sini.';

  @override
  String get transferNoEntitlement =>
      'Konfigurasi transfer operator untuk profil ini tidak ditemukan. Anda dapat memasukkan server entitlement secara manual.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Operator sumber: $carrier';
  }

  @override
  String get transferConfirmTitle => 'Transfer langganan ini?';

  @override
  String get transferConfirmBody =>
      'Operator akan menerbitkan ulang langganan ini ke eUICC ini. Profil sumber mungkin dihapus sebagai bagian dari transfer.';

  @override
  String get transferStart => 'Mulai transfer';

  @override
  String get transferDownloadingProfile => 'Mengunduh profil yang ditransfer…';

  @override
  String get transferDeleteSourceTitle => 'Hapus profil sumber';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'Operator mengharuskan profil sumber $iccid dihapus sebelum aktivasi. Hapus sekarang?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Hapus dan lanjutkan';

  @override
  String get transferUserInputSubmit => 'Kirim';

  @override
  String get transferAccept => 'Terima';

  @override
  String get transferReject => 'Tolak';

  @override
  String get transferPendingActivation =>
      'Operator masih mengaktifkan langganan ini. Proses akan segera selesai; Anda dapat menutup ini dan memeriksanya lagi nanti.';

  @override
  String get transferDismissed => 'Operator membatalkan transfer.';

  @override
  String get transferDelayedDownload =>
      'Operator akan segera mengirimkan profil. Setelah Anda memasangnya, masukkan ICCID yang terpasang untuk menyelesaikan.';

  @override
  String get transferInstalledIccid => 'ICCID Terpasang';

  @override
  String get transferSuccess => 'Transfer selesai';

  @override
  String transferFailed(String error) {
    return 'Transfer gagal: $error';
  }

  @override
  String get transferManualServerTitle => 'Server entitlement (lanjutan)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Menyiapkan profil sumber…';

  @override
  String get transferClose => 'Tutup';

  @override
  String get transferContinue => 'Lanjutkan';

  @override
  String get transferSmdsDiscovering => 'Menemukan profil melalui SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'Tidak ada profil tertunda yang ditemukan melalui penemuan SM-DS.';

  @override
  String get transferSelectProfile => 'Pilih profil untuk diunduh';

  @override
  String get discoverProfiles => 'Temukan profil (SM-DS)';

  @override
  String get discoveringProfiles => 'Menemukan profil…';

  @override
  String get discoveryNoProfiles =>
      'Tidak ada profil tertunda yang ditemukan melalui penemuan SM-DS.';

  @override
  String get transferSmdsServerTitle => 'Server SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId di $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Harap tunggu hingga operasi saat ini selesai.';

  @override
  String get qrtrReaderTitle => 'Modem Qualcomm (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Protokol modem tingkat rendah Qualcomm (memerlukan Shizuku)';

  @override
  String get voWifiCallHistory => 'Riwayat panggilan';

  @override
  String get voWifiRefreshCallHistory => 'Segarkan riwayat panggilan';

  @override
  String get voWifiKeypad => 'Keypad';

  @override
  String get voWifiAllCalls => 'Semua panggilan';

  @override
  String get voWifiMissed => 'Tak terjawab';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Tidak dapat memuat riwayat panggilan. Tarik ke bawah untuk mencoba lagi.';

  @override
  String get voWifiNoCallHistoryYet => 'Belum ada riwayat panggilan';

  @override
  String get voWifiCompleted => 'Selesai';

  @override
  String get voWifiInCall => 'Dalam panggilan';

  @override
  String get voWifiFailed => 'Gagal';

  @override
  String get voWifiDeclinedBusy => 'Ditolak / sibuk';

  @override
  String get voWifiNotAnswered => 'Tidak dijawab';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Terputus · status akhir tidak diketahui';

  @override
  String get voWifiConnecting => 'Menghubungkan';

  @override
  String get voWifiIncoming => 'Masuk';

  @override
  String get voWifiOutgoing => 'Keluar';

  @override
  String get voWifiUnknownCaller => 'Penelepon tidak dikenal';

  @override
  String get voWifiDuration => 'Durasi';

  @override
  String get voWifiUseNumberInDialer => 'Gunakan nomor di dialer';

  @override
  String get voWifiFilterMessages => 'Filter pesan';

  @override
  String get voWifiAll => 'Semua';

  @override
  String get voWifiInbox => 'Kotak masuk';

  @override
  String get voWifiSent => 'Terkirim';

  @override
  String get voWifiUnhideToSearch => 'Tampilkan untuk mencari';

  @override
  String get voWifiSearch => 'Cari';

  @override
  String get voWifiNewMessage => 'Pesan baru';

  @override
  String get voWifiMessages => 'Pesan';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Tidak dapat memuat pesan. Tarik ke bawah untuk mencoba lagi.';

  @override
  String get voWifiNoConversations => 'Tidak ada percakapan';

  @override
  String get voWifiNoReceivedMessagesYet => 'Belum ada pesan yang diterima';

  @override
  String get voWifiNoSentMessagesYet => 'Belum ada pesan yang dikirim';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Hubungkan panggilan Wi-Fi dan biarkan aplikasi tetap di latar depan untuk menerima panggilan dan SMS.';

  @override
  String get voWifiMessageHidden => 'Pesan disembunyikan';

  @override
  String get voWifiYesterday => 'Kemarin';

  @override
  String get voWifiConversations => 'Percakapan';

  @override
  String get voWifiReply => 'Balas';

  @override
  String get voWifiReceived => 'Diterima';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Dikirim, pengiriman belum dikonfirmasi';

  @override
  String get voWifiSubmitting => 'Mengirim';

  @override
  String get voWifiRecents => 'Terbaru';

  @override
  String get voWifiCall => 'Panggil';

  @override
  String get voWifiDeleteDigit => 'Hapus digit';

  @override
  String get voWifiIdle => 'Siaga';

  @override
  String get voWifiCalling => 'Memanggil';

  @override
  String get voWifiRinging => 'Berdering';

  @override
  String get voWifiIncomingCall => 'Panggilan masuk';

  @override
  String get voWifiEndingCall => 'Mengakhiri panggilan';

  @override
  String get voWifiCallEnded => 'Panggilan berakhir';

  @override
  String get voWifiDeclined => 'Ditolak';

  @override
  String get voWifiBusy => 'Sibuk';

  @override
  String get voWifiSubmitted => 'Dikirim';

  @override
  String get voWifiWiFiCalling => 'Panggilan Wi-Fi';

  @override
  String get voWifiDial => 'Tombol angka';

  @override
  String get voWifiBack => 'Kembali';

  @override
  String get voWifiConnectionSettings => 'Pengaturan koneksi';

  @override
  String get voWifiConnectionOverview => 'Ringkasan koneksi';

  @override
  String get voWifiOverview => 'Ringkasan';

  @override
  String get voWifiRecentCalls => 'Panggilan terbaru';

  @override
  String get voWifiIncomingOutgoingAndMissed =>
      'Masuk, keluar, dan tak terjawab';

  @override
  String get voWifiGroupedBySIMAndNumber =>
      'Dikelompokkan menurut SIM dan nomor';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'Pembaca kartu pintar USB CCID';

  @override
  String get voWifiBluetoothSIMReader => 'Pembaca SIM Bluetooth';

  @override
  String get voWifiMyNumber => 'Nomor saya';

  @override
  String get voWifiCopied => 'Disalin';

  @override
  String get voWifiCopyMyNumber => 'Salin nomor saya';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'Operator belum memberikan nomor telepon';

  @override
  String get voWifiConnectionDetails => 'Detail koneksi';

  @override
  String get voWifiStoppingWiFiCalling => 'Menghentikan panggilan Wi-Fi…';

  @override
  String get voWifiPleaseWait => 'Harap tunggu…';

  @override
  String get voWifiStopWiFiCalling => 'Hentikan panggilan Wi-Fi';

  @override
  String get voWifiConnect => 'Hubungkan';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Pengaturan operator terdeteksi dari SIM aktif';

  @override
  String get voWifiEPDGHostOptional => 'Host ePDG (opsional)';

  @override
  String get voWifiProxyURLOptional => 'URL proxy (opsional)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 merujuk ke iPhone ini, bukan Mac Anda. Untuk menggunakan proxy di Mac, masukkan alamat LAN-nya.';

  @override
  String get voWifiIMEIOptional => 'IMEI (opsional)';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Hentikan panggilan Wi-Fi sebelum mengelola profil atau mengganti pembaca.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Panggilan menggunakan layar panggilan sistem iPhone. SMS pembaca disimpan terpisah dari Apple Messages. iOS dapat menjeda koneksi yang tidak aktif setelah aplikasi masuk ke latar belakang atau perangkat dikunci. Kembali ke latar depan atau berganti jaringan akan memeriksa koneksi dan menghubungkan ulang bila perlu; panggilan dan SMS baru menunggu verifikasi. Menutup paksa aplikasi akan mengakhiri sesi, jadi hubungkan ulang secara manual setelah membukanya kembali.';

  @override
  String get voWifiPhoneNumber => 'Nomor telepon';

  @override
  String get voWifiCountryCodeAndNumber => '+ kode negara dan nomor';

  @override
  String get voWifiHideKeyboard => 'Sembunyikan keyboard';

  @override
  String get voWifiCalls => 'Panggilan';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Siap menerima panggilan · Jawab / Tolak sistem';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Hubungkan panggilan Wi-Fi untuk menerima panggilan';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'Riwayat panggilan tidak dapat disimpan di perangkat ini';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Panggilan masuk, keluar, dan tak terjawab';

  @override
  String get voWifiAllMessages => 'Semua pesan';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Pesan pembaca terbaru Anda akan muncul di sini.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Disimpan di perangkat ini. Pesan yang dikirim belum dikonfirmasi terkirim.';

  @override
  String get voWifiMessage => 'Pesan';

  @override
  String get voWifiWriteAMessage => 'Tulis pesan…';

  @override
  String get voWifiSending => 'Mengirim…';

  @override
  String get voWifiSendSMS => 'Kirim SMS';

  @override
  String get voWifiTo => 'Kepada';

  @override
  String get voWifiFrom => 'Dari';

  @override
  String get voWifiAudioConnected => 'Audio terhubung';

  @override
  String get voWifiAnswer => 'Jawab';

  @override
  String get voWifiDecline => 'Tolak';

  @override
  String get voWifiHangUp => 'Tutup';

  @override
  String get voWifiReader => 'Pembaca';

  @override
  String get voWifiReady => 'Siap';

  @override
  String get voWifiComplete => 'selesai';

  @override
  String get voWifiFailed2 => 'gagal';

  @override
  String get voWifiInProgress => 'sedang berlangsung';

  @override
  String get voWifiWaiting => 'menunggu';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Progres koneksi panggilan Wi-Fi';

  @override
  String get voWifiCheckingConnection => 'Memeriksa koneksi…';

  @override
  String get voWifiReadingTheActiveSIM => 'Membaca SIM aktif…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'Menyiapkan jalur jaringan ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'Menunggu respons ePDG pertama…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'Menunggu autentikasi operator…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Menanggapi permintaan identitas operator…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Memproses autentikasi SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'Menunggu hasil autentikasi operator…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Mengonfirmasi tunnel terautentikasi…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Menyiapkan tunnel terenkripsi…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Menghubungkan ke ePDG operator…';

  @override
  String get voWifiRegisteringWithIMS => 'Mendaftar ke IMS…';

  @override
  String get voWifiIMSRegistered => 'IMS terdaftar';

  @override
  String get voWifiWaitingForIMSRegistration => 'Menunggu pendaftaran IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Koneksi terputus; mencoba lagi…';

  @override
  String get voWifiConnectionFailed => 'Koneksi gagal';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Sesi berhenti saat aplikasi berada di latar belakang';

  @override
  String get voWifiDisconnected => 'Terputus';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Siap terhubung dengan SIM aktif';

  @override
  String get voWifiShowSensitiveInformation => 'Tampilkan informasi sensitif';

  @override
  String get voWifiHideSensitiveInformation => 'Sembunyikan informasi sensitif';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'Tindakan tidak dapat diselesaikan. Coba lagi.';

  @override
  String get voWifiSpeaker => 'Speaker';

  @override
  String get voWifiMute => 'Bisukan';

  @override
  String get voWifiHideKeypad => 'Sembunyikan keypad';

  @override
  String get voWifiEndCall => 'Akhiri panggilan';

  @override
  String get voWifiDeleteRecords => 'Hapus catatan?';

  @override
  String get voWifiCancel => 'Batal';

  @override
  String get voWifiDelete => 'Hapus';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Tidak dapat memperbarui catatan. Coba lagi.';

  @override
  String get voWifiDone => 'Selesai';

  @override
  String get voWifiEdit => 'Edit';

  @override
  String get voWifiDeselectAll => 'Batalkan semua pilihan';

  @override
  String get voWifiSelectAll => 'Pilih semua';

  @override
  String get voWifiDeleteSelected => 'Hapus yang dipilih';

  @override
  String get voWifiRead => 'Dibaca';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Hapus $count catatan yang dipilih dari perangkat ini? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count catatan dipilih';
  }

  @override
  String get voWifiIMEIMustContain15Digits =>
      'IMEI harus terdiri dari 15 digit';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI harus terdiri dari 15 digit dengan digit periksa yang valid';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Tidak dapat menyimpan pengaturan panggilan Wi-Fi';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'Mesin panggilan Wi-Fi native tidak tersedia di build ini';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit menolak transaksi karena aplikasi memerlukan mode latar belakang VoIP.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Sesi panggilan Wi-Fi sudah aktif';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Pembaca ini tidak mendukung panggilan Wi-Fi';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Hubungkan pembaca ini di Kelola sebelum memulai panggilan Wi-Fi';

  @override
  String get voWifiTheSIMReaderDisconnected => 'Pembaca SIM terputus';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'SIM aktif tidak memberikan IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Panggilan Wi-Fi belum siap';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'Pesan IMS belum terdaftar';

  @override
  String get voWifiSIMSessionChanged => 'Sesi SIM berubah';

  @override
  String get voWifiSIMSessionHasEnded => 'Sesi SIM telah berakhir';

  @override
  String get voWifiSIMSessionWasCancelled => 'Sesi SIM dibatalkan.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'SMS masuk tidak dapat disimpan di perangkat ini';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Izin mikrofon diperlukan untuk melakukan panggilan.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Buka aplikasi untuk menghubungkan VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Hentikan sesi VoWiFi saat ini sebelum menghubungkan.';

  @override
  String get voWifiConnectionCancelled => 'Koneksi dibatalkan.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'Pembaca SIM tidak merespons dalam 30 detik.';

  @override
  String get voWifiNewWiFiSMS => 'SMS Wi-Fi baru';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Buka aplikasi untuk membaca pesan Anda.';

  @override
  String get voWifiReaderInUse =>
      'Panggilan Wi-Fi sedang menggunakan pembaca. Hentikan terlebih dahulu sebelum mengelola profil.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Tidak dapat mengonfirmasi status koneksi saat ini';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'Tidak dapat mengoreksi panjang perintah SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'Respons SIM tidak lengkap';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Batch perintah SIM tidak valid';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Ukuran batch perintah SIM tidak valid';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Encoding perintah SIM tidak valid';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Respons panggilan Wi-Fi tidak valid';

  @override
  String get voWifiInvalidIncomingSMSSegments => 'Segmen SMS masuk tidak valid';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'Respons SIM melebihi batas ukuran';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'Pembaca SIM tidak terhubung kembali. Silakan coba lagi.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'Pembaca SIM terputus. Hubungkan kembali, lalu coba panggilan Wi-Fi lagi.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'Mesin native melaporkan kesalahan';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Terlalu banyak lanjutan respons SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Callback panggilan Wi-Fi tidak dikenal';

  @override
  String voWifiSimStatus(String status) {
    return 'Status SIM $status';
  }

  @override
  String get adbBridgeTitle => 'Hubungkan melalui komputer';

  @override
  String get adbBridgeSubtitle =>
      'Akses kartu melalui sesi ADB sekali pakai — tanpa root, tanpa Shizuku';

  @override
  String get adbBridgeDescription =>
      'Membuka kanal ke kartu memerlukan pemanggil yang dipercaya sistem, dan aplikasi ini bukan salah satunya. Pengguna shell dipercaya, dan komputer dapat menjalankan helper sebagai shell melalui ADB.\n\nDengan ponsel terhubung dan USB debugging aktif, buka koneksi, salin perintah, lalu jalankan di komputer selama timer berjalan. Biarkan terminal tersebut tetap terbuka — menutupnya akan mengakhiri sesi. Hubungkan ulang setelah reboot atau pembaruan aplikasi.';

  @override
  String get adbBridgeStart => 'Mulai koneksi';

  @override
  String get adbBridgeRestart => 'Mulai koneksi lagi';

  @override
  String get adbBridgeDisconnect => 'Putuskan';

  @override
  String get adbBridgeCopy => 'Salin perintah ADB';

  @override
  String get adbBridgeCopied => 'Perintah disalin';

  @override
  String get adbBridgeConnected => 'Terhubung';

  @override
  String get adbBridgeWaiting => 'Menunggu komputer…';

  @override
  String get adbBridgeDisconnected => 'Tidak terhubung';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Jalankan perintah dalam $seconds detik.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (akses langsung)';

  @override
  String get seHalReaderSubtitle =>
      'Kartu SIM dan eSIM bawaan melalui Secure Element HAL (memerlukan Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Pengaturan lanjutan SE HAL';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: pinjam kanal 1';
  }

  @override
  String get seHalBorrowHint =>
      'Jika nonaktif, kanal baru akan dibuka. Aktifkan hanya jika kanal 1 sudah memilih ISD-R.';

  @override
  String get seHalBorrowTitle => 'Pinjam kanal 1?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Aktifkan ini hanya jika kanal 1 pada SIM$slot sedang memilih ISD-R saat ini; perintah yang dikirim ke aplikasi lain dapat menimbulkan efek tak terduga. Nonaktifkan lagi setelah mengganti kartu.';
  }

  @override
  String get seHalBorrowConfirm => 'Pinjam';

  @override
  String get seHalDownloadTitle => 'SE HAL: unduhan eksperimental';

  @override
  String get seHalInstallWarning =>
      'Ini akan memasang profil dan mempertahankan profil yang sudah ada. Jangan gunakan LPA lain atau melepas SIM hingga selesai. Jika gagal, periksa daftar profil sebelum menggunakan kode aktivasi lagi.';

  @override
  String get seHalPreviewWarning =>
      'Pratinjau berkomunikasi dengan server dan kartu tetapi tidak memasang apa pun; Anda akan mengonfirmasi lagi sebelum memasang. Jangan gunakan LPA lain selama proses ini.';

  @override
  String get seHalAcceptInstall => 'Pasang';

  @override
  String get seHalContinuePreview => 'Lanjutkan ke pratinjau';

  @override
  String get seHalDownloadUnusedQr => 'Unduh (hanya QR yang belum dipakai)';

  @override
  String get seHalReturnToEnable => 'Kembali ke profil untuk mengaktifkan';

  @override
  String get seHalSwitchTitle => 'SE HAL: aktifkan profil';

  @override
  String get seHalDisableTitle => 'SE HAL: nonaktifkan profil';

  @override
  String get seHalEnableWarning =>
      'Profil yang sedang aktif akan dinonaktifkan, dan koneksi mungkin terputus sesaat. Jika hasilnya tidak jelas, mulai ulang perangkat dan periksa sebelum mencoba lagi.';

  @override
  String get seHalDisableWarning =>
      'Panggilan dan data melalui profil ini akan berhenti. Jika hasilnya tidak jelas, mulai ulang perangkat dan periksa sebelum mencoba lagi.';

  @override
  String get seHalAcceptSwitch => 'Aktifkan';

  @override
  String get seHalAcceptDisable => 'Nonaktifkan';

  @override
  String get seHalStateChanged =>
      'Status profil berubah. Mulai ulang perangkat jika koneksi tidak kembali.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nHasilnya tidak diketahui. Muat ulang untuk memeriksa status profil sebelum mencoba lagi.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: pemasangan tidak dapat dikonfirmasi. Periksa daftar profil sebelum menggunakan kode aktivasi lagi.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'Penghapusan tidak dapat dikonfirmasi: $error\nMuat ulang daftar profil untuk memeriksa.';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc Rewards';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc Portal';

  @override
  String get pluginEsimGgProfile => 'Profil eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg Portal';

  @override
  String get pluginEsimGgWelcome => 'Selamat datang di eSIM.gg Portal';

  @override
  String get pluginVisitWebsite => 'Kunjungi Situs Web';

  @override
  String get omapiEuiccDetectedTitle => 'Biarkan eUICC ini tetap tersedia';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Menonaktifkan slot SIM/eSIM ini di pengaturan sistem Android dapat membuat OMAPI tidak lagi mendeteksinya. Aktifkan atau ganti profil melalui aplikasi ini. Jika slot sudah dinonaktifkan, aktifkan kembali di pengaturan sistem dan muat ulang daftar pembaca.';

  @override
  String get deleteNotificationHistoryEntry => 'Hapus entri riwayat lokal';

  @override
  String get sendErrorReport => 'Kirim laporan';

  @override
  String get sendErrorReportTitle => 'Kirim laporan kesalahan?';

  @override
  String get sendErrorReportMessage =>
      'Ini akan mengirim kesalahan, model perangkat Anda, dan log terbaru aplikasi kepada pengembang untuk ditinjau. Log dapat berisi EID eSIM dan ICCID profil Anda.';

  @override
  String errorReportSent(String reference) {
    return 'Laporan terkirim. Referensi: $reference';
  }

  @override
  String get errorReportFailed =>
      'Gagal mengirim laporan. Periksa koneksi Anda dan coba lagi.';

  @override
  String get linklanPasswordHint =>
      'Sandi kartu 6 digit (default: enam digit terakhir EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'SIM dimuat ulang selama pergantian profil dan hasilnya tidak dapat dibaca kembali. Pergantian mungkin sudah berlaku; muat ulang daftar profil sebelum mencoba lagi.';

  @override
  String get aboutDeveloper => 'Tentang pengembang';

  @override
  String get aboutDeveloperSubtitle => 'Sosok di balik aplikasi ini';

  @override
  String get developerRole => 'Pendiri & pengembang utama';

  @override
  String get developerTagline =>
      'Membangun alat yang tenang dan andal untuk mengelola eSIM.';

  @override
  String get getInTouch => 'Hubungi';

  @override
  String get contactWebsite => 'Situs web';

  @override
  String get contactEmail => 'Email';

  @override
  String get contactWhatsApp => 'WhatsApp';

  @override
  String get contactHint => 'Ketuk untuk membuka · tekan lama untuk menyalin';

  @override
  String contactCopied(String value) {
    return 'Disalin: $value';
  }

  @override
  String get thisApp => 'Aplikasi ini';

  @override
  String get builtOnNekokoLpa =>
      'Dibangun di atas proyek open-source NekokoLPA2 (lisensi MIT). Bukan produk resmi NekokoLPA.';

  @override
  String get craftedInIndonesia => 'Dibuat di Indonesia';

  @override
  String get help => 'Bantuan';

  @override
  String get helpCenter => 'Pusat Bantuan';

  @override
  String get helpCenterSubtitle => 'Panduan, pemecahan masalah, dan FAQ';

  @override
  String get technicalDetails => 'Detail teknis';

  @override
  String get errorConnectionLostTitle => 'Koneksi ke kartu di-reset';

  @override
  String get errorConnectionLostMessage =>
      'Ponsel baru saja me-reset kartu SIM, biasanya setelah ganti profil. Tunggu beberapa detik, lalu ketuk Coba lagi.';

  @override
  String get errorCardBusyTitle => 'Kartu sedang sibuk';

  @override
  String get errorCardBusyMessage =>
      'Ada proses lain yang masih memakai kartu. Tunggu hingga selesai, lalu coba lagi.';

  @override
  String get errorNetworkTitle => 'Tidak ada koneksi internet';

  @override
  String get errorNetworkMessage =>
      'Server operator tidak dapat dihubungi. Periksa data seluler atau Wi-Fi, lalu coba lagi.';

  @override
  String get errorTimeoutTitle => 'Proses terlalu lama';

  @override
  String get errorTimeoutMessage =>
      'Kartu atau server tidak merespons tepat waktu. Coba lagi; jika terus terjadi, cabut lalu pasang kembali kartu.';

  @override
  String get errorGenericMessage =>
      'Terjadi kendala saat berkomunikasi dengan kartu. Coba lagi, atau buka Bantuan untuk solusi yang paling umum.';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingNext => 'Lanjut';

  @override
  String get onboardingStart => 'Mulai';

  @override
  String get onboardingWelcomeTitle => 'Pasang kartu eSIM Anda';

  @override
  String onboardingWelcomeBody(String appName) {
    return '$appName mengelola kartu eSIM lepas-pasang (eUICC). Masukkan kartu ke slot SIM ponsel ini, atau hubungkan pembaca kartu USB atau Bluetooth.';
  }

  @override
  String get onboardingSlotTitle => 'Pilih slot';

  @override
  String get onboardingSlotBody =>
      'Di bagian atas beranda, pilih letak kartu: SIM 1, SIM 2, atau pembaca Anda. Jika berhasil, EID kartu dan daftar profilnya akan tampil.';

  @override
  String get onboardingAccessTitle => 'Jika muncul “Access Denied”';

  @override
  String get onboardingAccessBody =>
      'Kartu terbaca, tetapi aturan aksesnya (ARA-M) tidak mengizinkan aplikasi ini. Kartu yang menentukan aplikasi mana yang boleh mengelolanya; ponsel tidak bisa mengubahnya. Kartu untuk NekokoLPA bisa dipakai dengan eXim. Penjelasan lengkap ada di Bantuan.';

  @override
  String get onboardingShowAgain => 'Tampilkan pengenalan';

  @override
  String get onboardingShowAgainSubtitle => 'Lihat lagi panduan awal';

  @override
  String get redactionTitle => 'Penyamaran data';

  @override
  String get redactionSubtitle =>
      'Atur privasi data profil yang tampil di layar';
}
