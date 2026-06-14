# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Use Ubuntu 22.04 LTS (Jammy Jellyfish)
  config.vm.box = "ubuntu/jammy64"

  # Network configuration: Port Forwarding from 8080 on host to 80 on guest.
  # Binding to 127.0.0.1 on host for security.
  config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"

  # VM Resources Configuration
  config.vm.provider "virtualbox" do |vb|
    # Allocate 1024 MB of RAM and 1 CPU core
    vb.memory = "1024"
    vb.cpus = 1
    
    # Give the VM a descriptive name in VirtualBox
    vb.name = "khoshov-homework-1-vm"
  end

  # Enable provisioning with a shell script
  config.vm.provision "shell", path: "provision.sh"
end
