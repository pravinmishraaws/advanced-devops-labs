# Set up Windows

Run the whole course inside **WSL2 with Ubuntu**. Then every command works exactly as shown in the videos. Open the Ubuntu terminal and stay there: do not mix it with PowerShell or Git Bash.

You need Windows 11, or Windows 10 version 2004 or later.

1. Open **PowerShell as administrator**, run `wsl --install`, and restart.
2. Open **Ubuntu** from the Start menu and create your Linux user.
3. Install [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/). In its settings, turn on **WSL integration** for Ubuntu.
4. In the Ubuntu terminal, follow the [Linux steps](linux.md) and skip the Docker step.

Clone the repo into your Linux home folder (`cd ~`), not under `/mnt/c`, where everything is much slower. Open it in VS Code with `code .`
