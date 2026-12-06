# IMRANx PC APP INSTALLER

A Windows Batch-based software installer with a simple numbered terminal menu. It uses WinGet for supported packages, Microsoft Store for the ChatGPT package configured in the script, and opens web pages for selected AI services.

## Features

- Numbered menu with 42 software/service choices
- Install All option
- WinGet availability check
- Installation log saved beside the batch file
- Oracle Java SE JDK 25 Windows x64 download, signature check, and silent installer flow
- Windows 10 / Windows 11 target

## Important behavior

- **Claude, Gemini, DeepSeek, and Grok:** the current script opens their web pages; it does not install desktop applications for these entries.
- **ChatGPT:** the script requests the configured Microsoft Store package ID.
- **Install All:** installs the regular application list, opens the four AI service pages, installs ChatGPT and Oracle JDK, and intentionally skips the six listed security products to reduce the risk of antivirus conflicts.
- The menu offers individual installation choices for the security products. Avoid installing multiple antivirus suites together.
- The script does not currently include an **Update All** command; it has Install All, Check WinGet, and Open Install Log.

## Requirements

- Windows 10 or Windows 11
- Internet connection
- WinGet (normally provided by Microsoft App Installer)
- PowerShell, included with supported Windows installations
- Permissions required by the selected installers

## Run

1. Download this repository as a ZIP file and extract it.
2. Double-click `IMRANx-Installer.bat`.
3. Select an item by entering its number.
4. Read installer prompts and review the log file if an installation fails.

You can also launch it from Command Prompt.

## Files

- `IMRANx-Installer.bat` — main installer script
- `README.md` — project documentation
- `LICENSE` — MIT License
- `.gitignore` — ignores common temporary files
- `CONTRIBUTING.md` — contribution guide
- `SECURITY.md` — security reporting guidance

## Notes

WinGet package IDs, package availability, Store availability, and silent-install behavior can change. The script checks WinGet package availability for regular packages, but the maintainer should periodically verify package IDs and test installations on clean Windows 10 and Windows 11 systems before publishing releases.

The Oracle JDK installer is downloaded from Oracle's download domain and its Authenticode signature is checked before execution. Verify Oracle's current licensing and distribution terms for your use case.

## Disclaimer

This is an independent community project. All third-party product names and trademarks belong to their respective owners. Review software publishers, package sources, and license terms before installation.

## License

MIT. See [LICENSE](LICENSE).

---

**Made with ❤️ by IMRANx**
