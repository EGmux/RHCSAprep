# Build project

VM_NAME ?= ServerA ServerB
SCRIPTS ?= vmmain.sh vmhelper.sh

destroy: 
	$(foreach vm,$(VM_NAME),virsh -c qemu:///system destroy $(vm) || true;)

undefine:
	$(foreach vm,$(VM_NAME),virsh -c qemu:///system undefine $(vm) || true;)

start:
	$(foreach vm,$(VM_NAME),(virsh -c qemu:///system start $(vm) || true;) &)

clean: destroy undefine

init:
	$(foreach script,$(SCRIPTS),(bash $(script) || true;) &)

main-full: clean
	./vmmain.sh 

make-full: clean
	./vmhelper.sh 

main:
	virsh -c qemu:///system destroy ServerA ; virsh -c qemu:///system start ServerA ; virt-viewer --connect qemu:///system ServerA

helper:
	virsh -c qemu:///system destroy ServerB ; virsh -c qemu:///system start ServerB ; virt-viewer --connect qemu:///system ServerB

snapshots-create:
	$(foreach vm,$(VM_NAME),(virsh -c qemu:///system snapshot-create $(vm) || true;) &)

snapshots-restore:
	$(foreach vm,$(VM_NAME),(virsh -c qemu:///system snapshot-restore $(vm) || true;) &)


help:
	@echo "Usage: make [target]"
	@echo "Targets:"
	@echo "  destroy   - Destroy the virtual machines"
	@echo "  undefine  - Undefine the virtual machines"
	@echo "  start     - Start the virtual machines"
	@echo "  clean     - Destroy and undefine the virtual machines"
	@echo "  main      - Start one virtual machine (ServerA) and open virt-viewer"
	@echo "  helper    - Start one virtual machine (ServerB) and open virt-viewer"
	@echo "  init      - Run all scripts (vmmain.sh and vmhelper.sh)"
	@echo "  main-full - Clean and run vmmain.sh"
	@echo "  helper-full - Clean and run vmhelper.sh"
	@echo "  snapshots-create - Create snapshots for all virtual machines"
	@echo "  snapshots-restore - Restore snapshots for all virtual machines"
