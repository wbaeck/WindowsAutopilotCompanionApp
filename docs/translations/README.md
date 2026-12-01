# Autopilot Companion – Documentation in 30 languages

| | |
|---|---|
| **Product** | Autopilot Companion App (Android, iOS, Windows) |
| **Version** | 1.0.0 |
| **Back to** | [Project README](../../README.md) · [Projekt-README (Deutsch)](../../README.de.md) |

**Document history**

| Version | Date | Author | Change |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Index of the user manual and the Microsoft Entra setup guide in 30 languages. |

The app itself is available in the same 30 languages (see `lib/l10n/`). English and German are the maintained
originals; the other 28 manuals were translated with AI assistance and should be reviewed by a native speaker before
they are given to end users. The translated manuals use the English screenshots; button and field names in the text
follow the wording of the app in that language.

| Code | Language | User manual | Entra setup guide |
|---|---|---|---|
| en | English | [USER_MANUAL.md](../USER_MANUAL.md) | [ENTRA_SETUP.md](../ENTRA_SETUP.md) |
| de | Deutsch | [BENUTZERHANDBUCH.md](../BENUTZERHANDBUCH.md) | [ENTRA_SETUP.md](de/ENTRA_SETUP.md) |
| fr | Français | [USER_MANUAL.md](fr/USER_MANUAL.md) | [ENTRA_SETUP.md](fr/ENTRA_SETUP.md) |
| es | Español | [USER_MANUAL.md](es/USER_MANUAL.md) | [ENTRA_SETUP.md](es/ENTRA_SETUP.md) |
| it | Italiano | [USER_MANUAL.md](it/USER_MANUAL.md) | [ENTRA_SETUP.md](it/ENTRA_SETUP.md) |
| zh | 中文（简体） | [USER_MANUAL.md](zh/USER_MANUAL.md) | [ENTRA_SETUP.md](zh/ENTRA_SETUP.md) |
| hi | हिन्दी | [USER_MANUAL.md](hi/USER_MANUAL.md) | [ENTRA_SETUP.md](hi/ENTRA_SETUP.md) |
| ar | العربية | [USER_MANUAL.md](ar/USER_MANUAL.md) | [ENTRA_SETUP.md](ar/ENTRA_SETUP.md) |
| bn | বাংলা | [USER_MANUAL.md](bn/USER_MANUAL.md) | [ENTRA_SETUP.md](bn/ENTRA_SETUP.md) |
| pt | Português (Brasil) | [USER_MANUAL.md](pt/USER_MANUAL.md) | [ENTRA_SETUP.md](pt/ENTRA_SETUP.md) |
| ru | Русский | [USER_MANUAL.md](ru/USER_MANUAL.md) | [ENTRA_SETUP.md](ru/ENTRA_SETUP.md) |
| ur | اردو | [USER_MANUAL.md](ur/USER_MANUAL.md) | [ENTRA_SETUP.md](ur/ENTRA_SETUP.md) |
| id | Bahasa Indonesia | [USER_MANUAL.md](id/USER_MANUAL.md) | [ENTRA_SETUP.md](id/ENTRA_SETUP.md) |
| ja | 日本語 | [USER_MANUAL.md](ja/USER_MANUAL.md) | [ENTRA_SETUP.md](ja/ENTRA_SETUP.md) |
| mr | मराठी | [USER_MANUAL.md](mr/USER_MANUAL.md) | [ENTRA_SETUP.md](mr/ENTRA_SETUP.md) |
| te | తెలుగు | [USER_MANUAL.md](te/USER_MANUAL.md) | [ENTRA_SETUP.md](te/ENTRA_SETUP.md) |
| tr | Türkçe | [USER_MANUAL.md](tr/USER_MANUAL.md) | [ENTRA_SETUP.md](tr/ENTRA_SETUP.md) |
| ta | தமிழ் | [USER_MANUAL.md](ta/USER_MANUAL.md) | [ENTRA_SETUP.md](ta/ENTRA_SETUP.md) |
| vi | Tiếng Việt | [USER_MANUAL.md](vi/USER_MANUAL.md) | [ENTRA_SETUP.md](vi/ENTRA_SETUP.md) |
| ko | 한국어 | [USER_MANUAL.md](ko/USER_MANUAL.md) | [ENTRA_SETUP.md](ko/ENTRA_SETUP.md) |
| fa | فارسی | [USER_MANUAL.md](fa/USER_MANUAL.md) | [ENTRA_SETUP.md](fa/ENTRA_SETUP.md) |
| th | ไทย | [USER_MANUAL.md](th/USER_MANUAL.md) | [ENTRA_SETUP.md](th/ENTRA_SETUP.md) |
| sw | Kiswahili | [USER_MANUAL.md](sw/USER_MANUAL.md) | [ENTRA_SETUP.md](sw/ENTRA_SETUP.md) |
| fil | Filipino | [USER_MANUAL.md](fil/USER_MANUAL.md) | [ENTRA_SETUP.md](fil/ENTRA_SETUP.md) |
| ms | Bahasa Melayu | [USER_MANUAL.md](ms/USER_MANUAL.md) | [ENTRA_SETUP.md](ms/ENTRA_SETUP.md) |
| pl | Polski | [USER_MANUAL.md](pl/USER_MANUAL.md) | [ENTRA_SETUP.md](pl/ENTRA_SETUP.md) |
| uk | Українська | [USER_MANUAL.md](uk/USER_MANUAL.md) | [ENTRA_SETUP.md](uk/ENTRA_SETUP.md) |
| nl | Nederlands | [USER_MANUAL.md](nl/USER_MANUAL.md) | [ENTRA_SETUP.md](nl/ENTRA_SETUP.md) |
| ro | Română | [USER_MANUAL.md](ro/USER_MANUAL.md) | [ENTRA_SETUP.md](ro/ENTRA_SETUP.md) |
| pa | ਪੰਜਾਬੀ | [USER_MANUAL.md](pa/USER_MANUAL.md) | [ENTRA_SETUP.md](pa/ENTRA_SETUP.md) |

## Adding a language

1. Copy `lib/l10n/app_en.arb` to `lib/l10n/app_<code>.arb`, translate the values and set `@@locale`.
2. Add the language to `supportedLanguages` in `lib/l10n/locale_controller.dart`, to
   `android/app/src/main/res/xml/locales_config.xml` and to `CFBundleLocalizations` in `ios/Runner/Info.plist`.
   The language must be supported by Flutter's Material localizations.
3. Run `flutter gen-l10n` and `flutter test test/l10n_test.dart`; the tests check keys, placeholders and the layout.
4. Copy the manual and the Entra guide to `docs/translations/<code>/` and add the row above.
