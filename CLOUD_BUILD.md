# Building Your Custom Pill-UI Helium on a Cloud VM

This fork of `helium-linux` points its `helium-chromium` submodule at [`warnasooriyapasan-ai/helium`](https://github.com/warnasooriyapasan-ai/helium), which includes custom C++ UI patches for:

- **Full pill-shaped URL bar** (`LocationBarView::ComputeBorderRadius` → `views::Emphasis::kMaximum`, pill focus/highlight path)
- **Pill-rounded inner URL bar icons & chips** (`IconLabelBubbleView::GetCornerRadii()` + `kLocationBarChildCornerRadius = 12`)
- **Safari-like pill-shaped horizontal & vertical tabs** (`TabStyle::GetTopCornerRadius = 16`, `GetBottomCornerRadius = 16`, `kVerticalTabCornerRadius = 14`)
- **16px rounded URL bar dropdown** (`RoundedOmniboxResultsFrame` `corner_radius = 16`)

Combined with Helium's built-in **Zen Mode auto-hide** (`helium://flags/#helium-zen-mode`), **Compact/Dynamic layout**, and **Centered short URL bar** (**Settings → Appearance**).

---

## Step 1: Spin Up a Temporary Cloud VM (Free Trial Credits)

Create a temporary Ubuntu 24.04 or Debian 12/13 **x86_64** VM on Google Cloud ($300 free trial), Azure ($200 free trial), or DigitalOcean ($200 free trial):

- **CPU:** 16–32 vCPUs (~1.5–2 hours total build time)
- **RAM:** 32–64 GB
- **Disk:** 150 GB SSD

*(Costs only ~$1–$3 of free trial credit, and you delete the VM right after downloading the `.deb`.)*

---

## Step 2: Run the One-Command Build on the VM

SSH into the VM and run:

```bash
git clone --recurse-submodules https://github.com/warnasooriyapasan-ai/helium-linux.git
cd helium-linux
chmod +x cloud-build.sh
./cloud-build.sh
```

When finished, your ready-to-install packages will be in `build/`:
- `helium-*.deb` (for Debian / Cutefish / Ubuntu)
- `helium-*.AppImage` (portable, no install needed)
- `helium-*.tar.xz`

---

## Step 3: Download & Install on Your Laptop

From your laptop, copy the `.deb` (or `AppImage`) via `scp`:

```bash
scp user@YOUR_VM_IP:~/helium-linux/build/*.deb ~/Downloads/
sudo apt install ~/Downloads/helium-*.deb
```

Then **delete the cloud VM** so it stops using credits!

---

## Step 4: Enable Helium's Built-In Auto-Hide & Centered Short URL Bar

Inside your newly installed Helium:
1. Open **`helium://flags/#helium-zen-mode`** → set to **Enabled** → Relaunch.
2. Open **Settings → Appearance**:
   - Pick **Compact** or **Dynamic** layout.
   - Enable **Centered address bar**.
   - Optionally set **Theme → GTK** to match your Cutefish/GTK window borders.
