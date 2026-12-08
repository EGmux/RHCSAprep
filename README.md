# RHCSAprep

Automated **KVM/libvirt**, **virt-install**, and **Kickstart** lab environment for hands-on preparation for the **Red Hat Certified System Administrator (RHCSA - RHEL 10.2)** exam.

Provides fast, reproducible, and isolated virtual machines ready for Linux system administration practice, with integrated VM snapshot creation and restoration via `Makefile`.

## Repository Structure

```text
.
├── Makefile             # Automated targets for provisioning, cleanup, and snapshot management
├── rhcsa_net_nat.xml    # Dedicated libvirt NAT virtual network definition
├── vmmain.sh            # Provisioning script for the primary VM (ServerA) using virt-install
├── vmhelper.sh          # Provisioning script for the secondary/helper VM using virt-install
├── kickmain.cfg         # Unattended Kickstart configuration for the primary VM
├── kickhelper.cfg       # Unattended Kickstart configuration for the secondary VM
├── LICENSE              # AGPL-3.0 license
└── README.md
