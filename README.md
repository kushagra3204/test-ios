# Vodacom Appointment

SwiftUI iOS app implementing the **Appointment details** screen from `detailed_appointment_screen.html`.

- iOS 16+, Swift 5.9, SwiftUI, MVVM, no third-party dependencies
- Swift Package layout, built with [xtool](https://xtool.sh) (works from Windows via WSL2). It also opens in Xcode on a Mac.

## Run on Windows with xtool

xtool runs inside **WSL2**, not PowerShell. You also need a **physical iPhone**: there is no iOS Simulator outside macOS.

1. Install WSL2 with Ubuntu: `wsl --install -d Ubuntu`
2. Install the Swift toolchain inside WSL (https://swift.org/install, or `swiftly`).
3. Install xtool inside WSL (see https://xtool.sh/docs/installation).
4. One-time setup (signs in with your Apple ID, downloads the iOS SDK from an Xcode `.xip`):
   ```bash
   xtool setup
   ```
5. Connect the iPhone over USB. For WSL to see it, install [usbipd-win](https://github.com/dorssel/usbipd-win), then:
   ```powershell
   usbipd list
   usbipd bind --busid <BUSID>
   usbipd attach --wsl --busid <BUSID>
   ```
   Inside WSL install and start `usbmuxd`, then unlock the phone and tap **Trust**.
6. Enable **Developer Mode** on the phone (Settings → Privacy & Security).
7. Build and install. Run it from inside this folder in WSL:
   ```bash
   cd /mnt/c/Users/<you>/Desktop/Client/Vodacom/"iOS Screens"/VodacomAppointment
   xtool dev
   ```
   If building from `/mnt/c` is slow or fails, copy the folder into the WSL home directory first.

With a free Apple ID the app expires after 7 days; run `xtool dev` again to reinstall.

## Build an .ipa with xtool

Same WSL environment and one-time `xtool setup` as above, but no iPhone needs to be connected to build:

```bash
cd /mnt/c/Users/<you>/Desktop/Client/Vodacom/"iOS Screens"/VodacomAppointment
xtool dev build --ipa
```

The `.ipa` is written to the `xtool/` folder inside the project. Check the command output for the exact path, and run
`xtool dev build --help` if the flag differs in your xtool version.

Signing limits:
- A free Apple ID produces an IPA signed for your own registered devices, valid for 7 days.
- Distributing to other people (TestFlight, App Store, ad hoc) needs a paid Apple Developer Program account.
- An IPA can be re-signed and installed from Windows with tools such as Sideloadly or AltStore.

## Screenshot and unsigned IPA from GitHub Actions (no Mac or iPhone needed)

[`.github/workflows/build.yml`](.github/workflows/build.yml) runs on a macOS runner. It uses [`ci/project.yml`](ci/project.yml)
(XcodeGen) to wrap the package sources in an iOS app target, then:

1. builds the app for the iOS Simulator and launches it,
2. saves a screenshot with a 9:41 status bar,
3. builds an **unsigned** `.ipa` for devices,
4. runs the unit tests.

To use it, make this `VodacomAppointment/` folder the root of a GitHub repository and push. Then open the **Actions** tab,
open the latest run and download the `screenshot` (`appointment-detail.png`) and `ipa-unsigned` artifacts.
The unsigned IPA must be re-signed (Sideloadly, AltStore) before it installs on a phone.


## Run on a Mac (Xcode)

```bash
open Package.swift
```
Choose an iPhone simulator and press Run (⌘R). Tests: ⌘U. If Xcode doesn't offer an app run target for the package,
create an iOS App project and add this package as a local dependency, or use XcodeGen/Tuist.

## Structure

```
VodacomAppointment/
├── Package.swift
├── xtool.yml                           bundle ID for xtool
├── Sources/VodacomAppointment/
│   ├── App/VodacomAppointmentApp.swift         @main entry point
│   ├── Core/
│   │   ├── DesignSystem/                       Theme.swift (tokens), CardStyle.swift
│   │   └── Extensions/Color+Hex.swift
│   ├── Models/                                 Appointment, Customer, ServiceAddress,
│   │                                           ServiceRequest, VisitStatus, Appointment+Sample
│   ├── ViewModels/AppointmentDetailViewModel.swift
│   └── Views/AppointmentDetail/
│       ├── AppointmentDetailView.swift
│       └── Components/                         StatusPill, ScheduleCard, CustomerCard,
│                                               ServiceAddressCard, VisitDetailsCard, PrimaryActionBar
└── Tests/VodacomAppointmentTests/AppointmentDetailViewModelTests.swift
```

## Behaviour

| Element | Action |
| --- | --- |
| Back chevron | Dismisses the screen |
| ••• menu | Copy service request number, get directions |
| Call button / phone number | Opens `tel:` link |
| Directions | Opens Apple Maps with driving directions to the address |
| Update visit status | Shows a status picker; selection updates the pill and "Current status" |

## Notes

- The status bar and home indicator in the HTML mock are drawn by iOS itself, so they are not recreated.
- The sample appointment is fixed to Tuesday 18 November 2025. The app passes that date as the reference
  date so the eyebrow reads `TODAY · VISIT 02` as in the design. In production, use the default (`Date()`).
- Unit tests need XCTest for iOS, so they run in Xcode on a Mac, not through xtool.
- There is no app icon; add one if you need it for distribution. The accent colour is set in code.
