# macOS Client Scripts

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Scripts that run on managed Macs, mostly as Jamf Pro policy scripts: local accounts, certificates and configuration profiles, the Jamf framework, LaunchDaemons, Wi-Fi troubleshooting, FileVault and Secure Token, and system settings.

## Before you run anything

- **Fill in the placeholders.** Values such as `https://yourInstance.jamfcloud.com`, `yourApiUser` or `yourApiPassword` stand in for your own server, accounts and credentials.
- **Keep credentials out of scripts.** Prefer Jamf Pro API Roles and Clients with only the privileges a script needs, and pass secrets as script parameters, environment variables or prompts rather than saving them in the file.
- **Test first.** Run against a test instance or a test Mac before production. Scripts marked *Destructive* delete data.

Most expect to run as root (as Jamf Pro runs policy scripts). Where a script reads `$4`, `$5`... it takes Jamf Pro script parameters.

## Contents

<!-- CONTENTS:START -->
### [Accounts-Users](Accounts-Users)

Local accounts and the logged-in user.

| File | What it does |
|---|---|
| [`Delete_User_Profiles.sh`](Accounts-Users/Delete_User_Profiles.sh) | Delete every local account and home folder except administrator, Guest and Shared. Destructive |
| [`Delete_User_Profiles_Numeric_Names.sh`](Accounts-Users/Delete_User_Profiles_Numeric_Names.sh) | Delete local accounts (and home folders) whose names contain digits. Destructive |
| [`Get_Logged_In_User.sh`](Accounts-Users/Get_Logged_In_User.sh) | Get the console user and their UID |
| [`Run_Command_As_Logged_In_User.sh`](Accounts-Users/Run_Command_As_Logged_In_User.sh) | Snippet: run a command as the console user with su -l |

### [Certificates-Profiles](Certificates-Profiles)

Keychain certificates and configuration profiles.

| File | What it does |
|---|---|
| [`Delete_Keychain_Certificate.sh`](Certificates-Profiles/Delete_Keychain_Certificate.sh) | Remove every matching certificate from the System keychain |
| [`Remove_User_Configuration_Profile.sh`](Certificates-Profiles/Remove_User_Configuration_Profile.sh) | Remove a user-level configuration profile |
| [`Remove_User_Configuration_Profile_Prompt.sh`](Certificates-Profiles/Remove_User_Configuration_Profile_Prompt.sh) | Remove a user-level profile, prompting for the user's password |

### [Jamf-Framework](Jamf-Framework)

The Jamf binary, management account and Self Service.

| File | What it does |
|---|---|
| [`Delete_And_Recreate_Management_Account.sh`](Jamf-Framework/Delete_And_Recreate_Management_Account.sh) | Delete the management account, then recreate it through a policy |
| [`Get_APNS_Topic.sh`](Jamf-Framework/Get_APNS_Topic.sh) | Report the MDM APNs topic from apsctl (EA format) |
| [`Jamf_Manage.sh`](Jamf-Framework/Jamf_Manage.sh) | Run jamf manage and log when it ran |
| [`Offload_Network_State_Change_Trigger.sh`](Jamf-Framework/Offload_Network_State_Change_Trigger.sh) | Proof of concept: run a local script on every network change via a LaunchDaemon |
| [`Remove_And_Reinstall_Self_Service.sh`](Jamf-Framework/Remove_And_Reinstall_Self_Service.sh) | Remove Self Service and its support folder, then run jamf policy to reinstall it |

### [LaunchDaemons-Plists](LaunchDaemons-Plists)

Build LaunchDaemons and plists from a script.

| File | What it does |
|---|---|
| [`Check_Running_Service.sh`](LaunchDaemons-Plists/Check_Running_Service.sh) | Check whether a launchd service is loaded |
| [`Create_LaunchDaemon_And_Script_Heredoc.sh`](LaunchDaemons-Plists/Create_LaunchDaemon_And_Script_Heredoc.sh) | Write a LaunchDaemon and its script with heredocs |
| [`Create_LaunchDaemon_With_Defaults.sh`](LaunchDaemons-Plists/Create_LaunchDaemon_With_Defaults.sh) | Build a LaunchDaemon key by key with defaults write |
| [`Create_Script_And_LaunchDaemon_Heredoc.sh`](LaunchDaemons-Plists/Create_Script_And_LaunchDaemon_Heredoc.sh) | Write a script and the LaunchDaemon that runs it |
| [`Create_Script_And_LaunchDaemon_Heredoc_v2.sh`](LaunchDaemons-Plists/Create_Script_And_LaunchDaemon_Heredoc_v2.sh) | Version 2 of the script and LaunchDaemon builder |
| [`Make_Plist_Uber_File.sh`](LaunchDaemons-Plists/Make_Plist_Uber_File.sh) | PlistBuddy reference: create and edit plist keys |

### [Logs-Diagnostics](Logs-Diagnostics)

Collect and upload diagnostics.

| File | What it does |
|---|---|
| [`Upload_File_To_Jamf.sh`](Logs-Diagnostics/Upload_File_To_Jamf.sh) | Upload a file from the Mac to its computer record as an attachment |

### [Network-WiFi](Network-WiFi)

Wi-Fi troubleshooting.

| File | What it does |
|---|---|
| [`WiFi_Debug_Logging.sh`](Network-WiFi/WiFi_Debug_Logging.sh) | Turn Wi-Fi debug logging on |

### [Security-FileVault](Security-FileVault)

FileVault, Secure Token and Bootstrap Token.

| File | What it does |
|---|---|
| [`Enable_FileVault_User_Prompt.sh`](Security-FileVault/Enable_FileVault_User_Prompt.sh) | Prompt the user to turn FileVault on |
| [`Repair_Bootstrap_Token.sh`](Security-FileVault/Repair_Bootstrap_Token.sh) | Remove and re-escrow the Bootstrap Token with profiles (scripted with expect) |
| [`Reset_Secure_Token.sh`](Security-FileVault/Reset_Secure_Token.sh) | Turn a user's Secure Token off and on, prompting in Terminal |
| [`Toggle_Secure_Token.sh`](Security-FileVault/Toggle_Secure_Token.sh) | Turn a user's Secure Token off and on, prompting with dialogs |

### [System-Settings](System-Settings)

System configuration.

| File | What it does |
|---|---|
| [`Enable_Remote_Management.sh`](System-Settings/Enable_Remote_Management.sh) | Turn on SSH and Remote Management (ARD) for one admin user |
| [`Remove_Files_By_Path.sh`](System-Settings/Remove_Files_By_Path.sh) | Delete files or folders passed as Jamf script parameters |
| [`Rename_Computer.sh`](System-Settings/Rename_Computer.sh) | Rename the Mac from its model and serial number |

### [User-Prompts](User-Prompts)

Ask the user for input.

| File | What it does |
|---|---|
| [`Prompt_For_Email.sh`](User-Prompts/Prompt_For_Email.sh) | Ask the user for their email address and submit it with jamf recon |
| [`Prompt_For_Username.sh`](User-Prompts/Prompt_For_Username.sh) | Ask the user for their username and submit it with jamf recon |
<!-- CONTENTS:END -->

## License

[MIT](LICENSE). Provided as-is, without warranty. These are personal scripts, not official Jamf products.
