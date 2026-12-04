Follow these steps when setting up the vault script on a new Arch Linux system.

### Step 1: Install Required Dependencies
Your script relies on gocryptfs for file encryption, fuse3 (fusermount3) for mount management, and gum for the interactive terminal UI.

```bash
sudo pacman -S gocryptfs fuse3 gum
```

### Step 2: Create the Required Directories
Create the encrypted storage directory and the mount point directory:

```bash
mkdir -p "$HOME/Personal/.vault-encrypted"
mkdir -p "$HOME/Personal/vault"
```
### Step 3: Initialize the gocryptfs Vault
Before you can mount and use the vault, you must initialize the encrypted directory with gocryptfs.
Run the following command and enter a strong password when prompted:

```bash
gocryptfs -init "$HOME/Personal/.vault-encrypted"
```

Note: Save your password securely or use a password manager. Without it, your encrypted files cannot be recovered.

### Step 4: Place and Configure the Script
Save your vault.fish script to your preferred script directory (for example, inside your local bin or dotfiles directory, e.g., ~/.local/bin/vault.fish).

Make the script executable:

```bash
chmod +x ~/.local/bin/vault.fish
```
Add an alias to your ~/.config/fish/config.fish file to easily run it from anywhere:

```shell
alias vault="~/.local/bin/vault.fish"
```
