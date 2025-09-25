Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  # Give it a private IP
  config.vm.network "private_network", ip: "192.168.56.20"

  # Sync repo folder with VM
  config.vm.synced_folder ".", "/home/vagrant/project"

  # Run provisioning script
  config.vm.provision "shell", path: "provision.sh"
end
