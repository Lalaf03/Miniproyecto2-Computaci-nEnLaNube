terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
    }
  }
}

provider "null" {}

resource "null_resource" "target_setup" {

  connection {
    type        = "ssh"
    host        = "192.168.100.3"
    user        = "vagrant"
    private_key = file("/home/vagrant/proyecto/.vagrant/machines/vm-target/virtualbox/private_key")
  }

  provisioner "file" {
    source      = "../Miniproyecto1"
    destination = "/home/vagrant/"
  }

  provisioner "file" {
    source      = "scripts/setup.sh"
    destination = "/home/vagrant/setup.sh"
  }

  provisioner "file" {
    source      = "scripts/haproxy.cfg"
    destination = "/home/vagrant/haproxy.cfg"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo systemctl disable --now unattended-upgrades || true",
      "sudo systemctl disable --now apt-daily.timer || true",
      "sudo systemctl disable --now apt-daily-upgrade.timer || true",
      "sudo kill -9 $(sudo lsof /var/lib/dpkg/lock-frontend 2>/dev/null | awk 'NR>1{print $2}') 2>/dev/null || true",
      "sudo rm -f /var/lib/dpkg/lock-frontend /var/lib/dpkg/lock /var/cache/apt/archives/lock",
      "echo 'docker.io docker.io/restart boolean true' | sudo debconf-set-selections",
      "sudo DEBIAN_FRONTEND=noninteractive dpkg --configure -a",
      "chmod +x setup.sh",
      "sudo DEBIAN_FRONTEND=noninteractive ./setup.sh"
    ]
  }
}