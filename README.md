# AD-home-lab

Windows Active Directory home lab in Microsoft Azure
I built this lab to learn Active Directory and practice things IT support and sysadmins do every day. It runs on two Windows Server VMs in Microsoft Azure.

# Setup

- DC01 (10.0.0.4): domain controller, DNS and file server
- WS01 (10.0.0.5): joined to the domain, used to test logins as normal users
- Domain: lab.local


# What I set up

- OUs for 4 departments (IT, Sales, HR, Finance) and a security group for each
- 20 test users created from a CSV file with PowerShell
- A Helpdesk group that can only reset passwords and unlock accounts
- Password policy: at least 12 characters, account locks after 5 wrong tries
- Shared folders where each department can only see its own folder
- Group Policies:
  - S: and P: network drives for everyone
  - Control Panel and Command Prompt blocked for Sales, HR and Finance
  - Screen locks after 10 minutes on workstations

# Scripts

- scripts/ - setup scripts, run in order on DC01
- helpdesk/ - scripts for unlocking accounts, resetting passwords, finding inactive users and offboarding
- gpo-reports/ - exported Group Policy settings

