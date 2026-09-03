#!/usr/bin/env bash

# Node 1 – Main Exam Server (ServerA)
virt-install \
  --connect qemu:///system \
  --name ServerA \
  --ram 4096 \
  --vcpus 2 \
  --os-variant rhel9.4 \
  --disk size=20,format=qcow2,target=vda \
  --disk size=5,format=qcow2,target=vdb \
  --disk size=10,format=qcow2,target=vdc \
  --cdrom /home/egb2/git/RHCSAprep/rhel-10.2-x86_64-boot.iso \
  --network network=rhcsa_net \
  --graphics spice
