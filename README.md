# Linux Kernel Module Project

A systems programming project demonstrating Linux kernel module interaction, device file management, and virtual disk creation on Debian 13.

## Overview

This project demonstrates advanced systems programming concepts by interacting with a pre-compiled kernel module (`machine.ko`). The implementation includes creating device files, communicating with kernel modules, solving system-level problems, and managing virtual storage devices.

## Features

- **Kernel Module Interaction**: Load and communicate with a custom kernel module
- **Device File Management**: Create and manage character and block device files
- **Virtual Disk Creation**: Create and manage a 10MB ext4 virtual disk image
- **BASH Automation**: Automated scripts for module insertion, device management, and disk operations
- **System-Level Programming**: Low-level system operations and resource management

## Project Structure

```
├── storage_machine.img    # Virtual disk image (10MB, ext4 formatted)
├── report.pdf             # Project documentation
├── hash.txt               # Kernel log hash
├── Startup.sh             # Mounts virtual disk and creates block device
├── Terminate.sh           # Unmounts virtual disk and removes device file
├── Insert.sh              # Inserts kernel module with parameters
├── Detach.sh              # Removes kernel module from system
└── Q*.sh                  # Question solver scripts
```

## Kernel Module Parameters

The kernel module requires three parameters calculated from a student ID:

1. **char_key**: Sum of all digits in the ID (char type)
2. **short_key**: ID modulo 32767 (short type)
3. **user_string_key**: ID as string (char array)

**Example:**
- ID: `2017400021`
- char_key: `17` (2+0+1+7+4+0+0+0+2+1)
- short_key: `1365` (2017400021 % 32767)
- user_string_key: `"2017400021"`

## Device Files

### Character Device (`/dev/cmachine`)
- Major number: 444
- Minor number: 4
- Permissions: Read-Write-Not-Execute for all users
- Used for kernel module communication

### Block Device (`/dev/bmachine`)
- Created from virtual disk image
- Used for mounting the virtual disk
- Supports mount/unmount operations

## Virtual Disk

The project includes a 10MB virtual disk image (`storage_machine.img`) formatted as ext4:
- Created using `dd` and formatted with `mkfs.ext4`
- Mounted using loop devices
- Used to store project files and scripts

## Scripts

### Startup.sh
Mounts the virtual disk image and creates the block device file `/dev/bmachine`. Prepares the virtual disk for use.

### Terminate.sh
Unmounts the virtual disk and removes the device file. Cleans up all resources created by Startup.sh.

### Insert.sh
Inserts the kernel module with calculated parameters, creates the character device file `/dev/cmachine`, and sets proper permissions.

### Detach.sh
Removes the kernel module from the system and cleans up associated device files.

### Q*.sh
Individual solver scripts for specific problems presented by the kernel module.

## Usage

```bash
# Start virtual disk
chmod +x Startup.sh
./Startup.sh

# Insert kernel module
chmod +x Insert.sh
./Insert.sh

# Run question solvers
chmod +x Q1.sh Q2.sh ...
./Q1.sh
./Q2.sh

# Detach module
chmod +x Detach.sh
./Detach.sh

# Terminate virtual disk
chmod +x Terminate.sh
./Terminate.sh
```

## Key Concepts

- **Kernel Modules**: Loadable kernel objects that extend kernel functionality
- **Device Files**: Interface between user space and kernel space
- **Character Devices**: Sequential access devices for kernel communication
- **Block Devices**: Random access devices for storage
- **Virtual Disks**: File-based storage that acts like physical disks
- **Loop Devices**: Mechanism to mount files as block devices
- **System Calls**: Interface for user programs to request kernel services

## Technologies

- **Linux Kernel**: Kernel module development and interaction
- **BASH Scripting**: Automation of system tasks
- **Device Management**: Character and block device creation
- **File Systems**: ext4 formatting and mounting
- **System Administration**: Module insertion/removal, device management

## Environment

- **OS**: Debian 13
- **Architecture**: amd64 (Intel/AMD) or arm64 (ARM)
- **Kernel Module**: Pre-compiled `machine.ko`

## Author

Ceyda İrem Irwin
