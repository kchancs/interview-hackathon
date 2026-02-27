Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-22.04"

  config.vm.provider "virtualbox" do |vb|
    vb.name = "rhombushackathon"
    vb.memory = "4096"
    vb.cpus = 2
  end

  # Configure a forwarded port: access guest port 80 (e.g., a web server) via host port 8080
	config.vm.network "forwarded_port", guest: 80, host: 8090
  config.vm.network "forwarded_port", guest: 80, host: 8000
	config.vm.network "forwarded_port", guest: 6443, host: 6443

  # Provision the machine with a simple inline shell script
  config.vm.provision "shell", path: "scripts/provision.sh"
  config.vm.synced_folder "/tmp/mydata", "/mydata"
end