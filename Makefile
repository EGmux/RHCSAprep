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

main:
	virsh -c qemu:///system destroy ServerA ; virsh -c qemu:///system start ServerA ; virt-viewer --connect qemu:///system ServerA

helper:
	virsh -c qemu:///system destroy ServerB ; virsh -c qemu:///system start ServerB ; virt-viewer --connect qemu:///system ServerB

help:
	@echo "Usage: make [target]"
	@echo "Targets:"
	@echo "  destroy   - Destroy the virtual machines"
	@echo "  undefine  - Undefine the virtual machines"
	@echo "  start     - Start the virtual machines"
	@echo "  clean     - Destroy and undefine the virtual machines"
	@echo "  main      - Run the main script (vmmain.sh)"
	@echo "  helper    - Run the helper script (vmhelper.sh)"
	@echo "  init      - Run all scripts (vmmain.sh and vmhelper.sh)"
