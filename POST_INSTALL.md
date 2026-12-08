# Post-Fresh-Installation Guide (`laptop` as `annmaro`)

This guide covers everything needed to bring up the `nixri` configuration on a fresh NixOS installation for the `laptop` host with user `annmaro`.

---

## 1. Clone the Repository

Clone `nixri` to `/home/annmaro/nixri` (expected by `modules/nixos/core/nh.nix` and shell aliases in `modules/home/dev/shells.nix`):

```bash
git clone https://codeberg.org/annmaro/nixri.git ~/nixri
cd ~/nixri
```

> If you clone it elsewhere (e.g., `~/Projects/nixri`), update `flakePath` in `modules/nixos/core/nh.nix` and the `nhb`, `nhu`, and `dots` aliases in `modules/home/dev/shells.nix`.

If `flake.lock` still references the old `localhost:3000` URL for `sysc-greet`, refresh the lock entry first:

```bash
nix flake update sysc-greet
```

---

## 2. Regenerate Hardware Configuration

Fresh partitioning creates new disk UUIDs, so replace `hosts/laptop/hardware-configuration.nix`:

```bash
sudo nixos-generate-config --show-hardware-config > hosts/laptop/hardware-configuration.nix
```

Also verify `modules/nixos/core/boot.nix` matches your fresh install's bootloader setup (`systemd-boot` with EFI mounted at `/boot`).

---

## 3. Restore Agenix Secrets (`~/.config/agenix/key.txt`)

All encrypted files in `secrets/` are decrypted using `/home/annmaro/.config/agenix/key.txt` (referenced by `modules/home/security/agenix.nix`, `modules/nixos/services/forgejo.nix`, and `modules/nixos/services/pihole.nix`).

### Case A: You have the original `key.txt`

1. Restore the backed-up key on the fresh install **before** rebuilding:

```bash
mkdir -p ~/.config/agenix
chmod 700 ~/.config/agenix
# Copy your backed-up key into ~/.config/agenix/key.txt, then:
chmod 600 ~/.config/agenix/key.txt
```

2. Verify decryption works:

```bash
nix shell nixpkgs#age -c age -d -i ~/.config/agenix/key.txt secrets/git_key_id.age
```

### Case B: The original `key.txt` is missing

If you no longer have the original private key matching `age18rjgfhahe36pc9ks2g5xmxlav5p2fdkjeml48ktj3wlw3v60rv6stel0ut` in `secrets/secrets.nix`, you cannot decrypt the existing `.age` files and must generate a new key and recreate the secrets:

1. **Generate a new age keypair:**

```bash
mkdir -p ~/.config/agenix
chmod 700 ~/.config/agenix
nix shell nixpkgs#age -c age-keygen -o ~/.config/agenix/key.txt
chmod 600 ~/.config/agenix/key.txt
```

Note the `age1...` public key printed by `age-keygen` (or retrieve it anytime with `nix shell nixpkgs#age -c age-keygen -y ~/.config/agenix/key.txt`).

2. **Update `secrets/secrets.nix`:**

Replace the `user1` public key in `secrets/secrets.nix` with your new `age1...` public key.

3. **Recreate and encrypt each secret:**

Remove or overwrite each `.age` file using `agenix` with your new key:

```bash
nix run github:ryantm/agenix -- -e secrets/<secret-name>.age -i ~/.config/agenix/key.txt
```

You will need to populate the following files in `secrets/`:

| Secret File | Used By | Expected Content |
| :--- | :--- | :--- |
| `private_ssh_key.age` | `agenix.nix` (`~/.ssh/id_ed25519`) | Your Ed25519 private SSH key |
| `git_key_id.age` | `modules/home/dev/git.nix` | GPG key ID / fingerprint used for `programs.git.signing.key` |
| `gemini_api_key.age` | `agenix.nix` (`GEMINI_API_KEY`) | Gemini API key string |
| `openrouter_api_key.age` | `agenix.nix` (`OPENROUTER_API_KEY`) | OpenRouter API key string |
| `rclone_gdrive_env.age` | `modules/home/apps/media/rclone.nix` | Environment file for `rclone` Google Drive (`mydrive:`) |
| `pihole_env.age` | `modules/nixos/services/pihole.nix` | Pi-hole container `EnvironmentFile` (e.g., `FTLCONF_webserver_api_password=...`) |
| `opodsync-password.age` | `modules/home/apps/media/cliamp.nix` | Plaintext password for oPodSync (`http://172.0.0.1:8081`) |
| `forgejo_admin_password.age` | `modules/nixos/services/forgejo.nix` | Password for the `localadmin` Forgejo user |
| `codeberg-runner-token.age` | `secrets/secrets.nix` | Codeberg Actions runner registration token |

---

## 4. Conditional Post-Install Checks

- **Komga / Data Drive (`modules/nixos/services/komga.nix`)**: If you reformatted the `/mnt/Data` partition or your LAN IP changed, update `fileSystems."/mnt/Data".device` (UUID `fcd8693d-39c7-49cc-a9de-c18d15f2d69d`) and the Pi-hole DNS record (`192.168.31.193` for `komga.lan`).
- **Syncthing (`modules/home/apps/media/syncthing.nix`)**: Pair your devices in the Syncthing Web UI after first boot to sync `~/Notes` and `~/Music`.

---

## 5. Rebuild and Verify

```bash
nix flake show
sudo nixos-rebuild switch --flake .#laptop
```

After rebooting, verify `sysc-greet`, `mango`, `dashq`, `~/.ssh/id_ed25519` permissions, and `rclone` mounts.
