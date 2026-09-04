#!/usr/bin/env bash

# Node 1 – Main Exam Server (ServerA)
virt-install \
  --connect qemu:///system \
  --name ServerA \
  --ram 2048 \
  --vcpus 2 \
  --os-variant rhel10.2 \
  --disk size=20,format=qcow2,target=vda \
  --disk size=5,format=qcow2,target=vdb \
  --disk size=10,format=qcow2,target=vdc \
  --location /home/egb2/git/RHCSAprep/rhel-10.2-x86_64-boot.iso \
  --network network=rhcsa_net,mac=52:54:00:6b:3c:58 \
  --initrd-inject=/home/egb2/git/RHCSAprep/kickmain.cfg \
  --extra-args "inst.ks=file:/kickmain.cfg"  \
  --graphics spice
