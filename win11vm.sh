#!/usr/bin/env bash

# a winserver vm
virt-install \
	--connect qemu:///system \
	--name win11vm \
	--ram 2048 \
	--vcpus 2 \
	--os-variant win2k25 \
	--disk path=/home/egb2/.local/share/libvirt/images/win11vm.qcow2,size=50 \
	--cdrom /home/egb2/git/RHCSAprep/26100.32230.260111-0550.lt_release_svc_refresh_SERVER_EVAL_x64FRE_en-us.iso \
	--graphics spice



