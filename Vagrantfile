Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  # =========================
  # CONTROL NODE
  # =========================
  config.vm.define "control-node" do |control|
    control.vm.hostname = "control-node"
    control.vm.network "private_network", ip: "192.168.100.4"

    control.vm.synced_folder ".", "/home/vagrant/proyecto"

    control.vm.provider "virtualbox" do |vb|
      vb.memory = 2048
      vb.cpus = 2
    end

    control.vm.provision "shell", inline: <<-SHELL
      apt-get update
      apt-get install -y unzip curl git openssh-client

      curl -fsSL https://apt.releases.hashicorp.com/gpg | apt-key add -
      apt-add-repository "deb https://apt.releases.hashicorp.com jammy main"
      apt-get update
      apt-get install -y terraform
    SHELL
  end

  # =========================
  # VM TARGET
  # =========================
  config.vm.define "vm-target" do |target|
    target.vm.hostname = "vm-target"
    target.vm.network "private_network", ip: "192.168.100.3"

    target.vm.provider "virtualbox" do |vb|
      vb.memory = 2048
      vb.cpus = 2
    end
  end
end