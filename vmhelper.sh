#!/usr/bin/env bash


# Node 2 - Help Server (ServerB)
virt-install \
  --connect qemu:///system \
  --name ServerB \
  --ram 2048 \
  --vcpus 2 \
  --os-variant rhel10.2 \
  --disk size=20,format=qcow2,target=vda \
  --cdrom /home/egb2/git/RHCSAprep/rhel-10.2-x86_64-boot.iso \
  --network network=rhcsa_net,mac="52:54:00:6b:3c:59" \
  --graphics spice

