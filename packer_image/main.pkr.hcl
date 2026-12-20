packer {
  required_plugins {
    qemu = {
      version = ">= 1.1.0"
      source  = "github.com/hashicorp/qemu"
    }
    ansible = {
      version = ">= 1.1.1"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

source "qemu" "ubuntu_flask" {
  iso_url          = "https://cloud-images.ubuntu.com/noble/20261215/noble-server-cloudimg-amd64.img"
  iso_checksum     = "file:https://cloud-images.ubuntu.com/noble/current/SHA256SUMS"
  disk_image       = true

  output_directory = "output-ubuntu_flask"
  vm_name          = "flask-app.qcow2"
  format           = "qcow2"
  disk_size        = "10G"

  accelerator      = "kvm"
  headless         = true
  cpus             = 2
  memory           = 2048
  net_device       = "virtio-net"
  disk_interface   = "virtio"

  cd_files         = ["./cloud-init/meta-data", "./cloud-init/user-data"]
  cd_label         = "cidata"

  ssh_username         = "ubuntu"
  ssh_private_key_file = "./packer_key"
  ssh_timeout          = "10m"

  shutdown_command     = "sudo shutdown -P now"
}

build {
  name    = "local-qemu-flask-build"
  sources = ["source.qemu.ubuntu_flask"]

  provisioner "ansible" {
    playbook_file = "./playbook.yml"
    user          = "ubuntu"
    extra_arguments = [
      "--scp-extra-args", "'-O'"
    ]
  }
}
