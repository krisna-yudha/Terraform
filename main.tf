terraform {
  required_providers {
    proxmox = {
      source = "Telmate/proxmox"
      version = "3.0.2-rc06"
    }
  }
}

provider "proxmox" {
 pm_api_url   = "https://192.168.88.10:8006/api2/json"
 pm_user      = "root@pam"
 pm_password  = "pemkot123"
 pm_tls_insecure = true
}

resource "proxmox_vm_qemu" "gen"{
    name = "gen"
    description = "Terraform managed VM"
    target_node = "pve"
    cpu {
        cores = 2
        sockets = 1
        limit = 0
        type = "host"
    }
    memory = 1024
    disk {
        size = "25"
        type = "disk"
        storage = "local-lvm"
        slot = "sata0"
    }
}