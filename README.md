# meta-custom

A custom Yocto layer for building embedded Linux images for Raspberry Pi 3 Model B.

This repository provides:
- A custom Yocto layer (`meta-custom`).
- A setup script to clone the required Yocto layers.
- Configuration files for building Raspberry Pi 3 images.
- Shared download and sstate cache directories.

## 1. Requirements

- Ubuntu 24.04
- Yocto Project 6.0.5 (Wrynose)
- Raspberry Pi 3 Model B
- Git

## 2. Setup Process

### Step 1: Create workspace

Create a workspace directory and a directory for Yocto layers.

```bash
mkdir yocto-workspace
cd yocto-workspace

mkdir layers
cd layers
```

### Step 2: Clone meta-custom

Clone this repository into the `layers` directory.

```bash
git clone -b wrynose https://github.com/ynguyen0404/meta-custom.git meta-custom
```

### Step 3: Run setup script

Navigate to the setup script directory and execute it.

```bash
cd meta-custom/docs/scripts

chmod +x setup.sh
./setup.sh
```

The script automatically clones the required Yocto layers and creates shared cache directories.

## 3. Workspace Structure

After running `setup.sh`, the workspace should look like this:

```text
yocto-workspace/
├── cache/
│   ├── downloads/
│   └── sstate-cache/
│
└── layers/
    ├── bitbake/
    ├── openembedded-core/
    ├── meta-yocto/
    ├── meta-openembedded/
    ├── meta-raspberrypi/
    └── meta-custom/
        ├── conf
        │   └── layer.conf
        ├── COPYING.MIT
        ├── docs
        │   ├── config
        │   │   └── raspberrypi3
        │   │       ├── bblayers.conf
        │   │       └── local.conf
        │   ├── guides
        │   │   └── Present.pptx
        │   └── scripts
        │       └── setup.sh
        ├── README
        ├── README.md
        └── recipes-core
            └── images
                └── core-image-minimal.bbappend     
```

## 4. Build Raspberry Pi 3 Image

### Step 1: Initialize Yocto build environment

Return to the workspace root directory.

```bash
cd ~/yocto-workspace
```

Initialize the build environment using OpenEmbedded's environment setup script.

```bash
source layers/openembedded-core/oe-init-build-env build-rpi
```

This command creates the `build-rpi` directory and changes the current working directory to it.

### Step 2: Copy configuration files

Copy the Raspberry Pi 3 configuration files from `meta-custom` into the build directory.

```bash
cp ../layers/meta-custom/docs/config/raspberrypi3/local.conf conf/local.conf

cp ../layers/meta-custom/docs/config/raspberrypi3/bblayers.conf conf/bblayers.conf
```

### Step 3: Build the image

Build the minimal Linux image for Raspberry Pi 3.

```bash
bitbake core-image-minimal
```

The first build may take a considerable amount of time because Yocto needs to download source code and compile the required packages.

## 5. Build Output

After a successful build, the generated images will be available in:

```text
build-rpi/tmp/deploy/images/raspberrypi3-64/
```

Look for the generated `.wic` image file to flash onto an SD card.

## 6. Shared Cache

This project uses shared cache directories outside the build directory:

- `cache/downloads`: Stores downloaded source archives and Git repositories.
- `cache/sstate-cache`: Stores previously built task outputs to accelerate subsequent builds.

These directories are configured through `DL_DIR` and `SSTATE_DIR` in `local.conf`.

Using shared caches helps reduce download and build time when creating multiple images or build configurations.
