# Thesis Checker
[![Download for Windows](https://img.shields.io/badge/Windows-Download-brightgreen?style=for-the-badge)](https://github.com/NTU-KhPI-CMPS/thesis_checker/releases/latest/download/thesis_checker.msix)
[![Download for macOS](https://img.shields.io/badge/macos-Download-brightgreen?style=for-the-badge)](https://github.com/NTU-KhPI-CMPS/thesis_checker/releases/latest/download/thesis_checker.dmg)

A project to automatically verify thesis formatting.

## Project structure
- [java-thesis-checker](java-thesis-checker/README.md) - Java module that checks `.docx` formatting
- [thesis_checker_app](thesis_checker_app/README.md) - Flutter desktop app
- [react-thesis-checker](react-thesis-checker/README.md) - React/Next.js web site

## Running the web site
1. `cd react-thesis-checker`
2. `pnpm install`
3. `pnpm dev` (dev server at http://localhost:3000)
4. `pnpm build` (production build)

## Guides
- [How to add a new check](docs/HOW_TO_ADD_CHECK.md)

## Development environment requirements
- Flutter SDK 3.9.2
- Java 25 ([GraalVM](https://www.graalvm.org/downloads/))
- Maven
- Node.js 20+
- pnpm

## Building and Signing/Notarising an OS Installer/bundle
### Prerequisites for building
On Windows:
- Install Visual Studio with "Desktop development with C++" workload

On macOS:
- Install Xcode
- Install create-dmg executing `brew install create-dmg`

### Prerequisites for signing/notarising
On Windows:
- Azure Trusted Signing Certificate Profile
- SignTool installed
- Trusted Signing Client Tools installed
- Azure CLI installed and authenticated with your account

On macOS:
- Apple Developer Account
- Xcode Command Line Tools installed
- Developer ID certificate added to your Keychain
- `notarytool` authenticated with App Store Connect
- Sparkle EdDSA private key in your login Keychain (see below)

### Build and sign
1. Build java app executing `mvn install`
2. Set the signing config: on Windows `CodeSigningAccountName` and `CertificateProfileName` in [signing.json](tools/signing.json), on macOS `TEAM_ID` and `KEYCHAIN_PROFILE` in [build-macos.sh](tools/build-macos.sh)
3. Run `tools\build-windows.ps1 <version>` or `tools/build-macos.sh <version>` (e.g. `3.1.0`)
4. Upload everything from `thesis_checker_app/build/dist` to the `v<version>` GitHub release

Both apps update themselves from the latest release: Windows via the `.appinstaller` file, macOS via
[Sparkle](https://sparkle-project.org) and `appcast.xml`. Sparkle updates are signed with an EdDSA key whose
public half is `SPARKLE_PUBLIC_ED_KEY` in [AppInfo.xcconfig](thesis_checker_app/macos/Runner/Configs/AppInfo.xcconfig).
The private key lives only in the release builder's Keychain: move it with `generate_keys -x <file>` / `-f <file>`
(in `thesis_checker_app/build/macos/SourcePackages/artifacts/sparkle/Sparkle/bin` after a macOS build).
Never commit or lose it, or installed apps can't be updated.
