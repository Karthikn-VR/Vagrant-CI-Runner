
# Vagrant GitHub Actions Runner Setup

This repository contains a Vagrant-based setup for provisioning a virtual machine that installs and configures a **self-hosted GitHub Actions runner**. It automates downloading the runner, registering it with your GitHub repository, and starting it as a service.

The setup also includes basic provisioning for deploying a simple web project (copying `index.html` to `/var/www/html/` and restarting Nginx).

This is useful for developers who want to host their own GitHub Actions runners on a VM for continuous integration and deployment.



## Repository Structure

```

my-vagrant-project/
├── Vagrantfile            # Vagrant VM configuration
├── provision.sh           # Shell script to provision VM and setup GitHub Actions runner
└── .vagrant/              # Vagrant internal files (auto-generated)

````

---

## Features

- Automatically sets up a Vagrant VM.
- Installs GitHub Actions self-hosted runner.
- Registers the runner with your repository using a token.
- Configures and starts the runner as a **systemd service**.
- Deploys `index.html` to `/var/www/html/` and restarts Nginx.

---

## Usage

### Start the VM and provision
```bash
vagrant up --provision
````

### SSH into the VM

```bash
vagrant ssh
```

The GitHub Actions runner will be installed and registered automatically.

### Stop the VM

```bash
vagrant halt
```

---

## Notes

* Replace the GitHub repository URL and token in `provision.sh` before running.
* Ensure your VM has internet access for downloading the runner.
* This setup assumes a **Linux VM with Nginx installed**.

---

## Live Demo

You can see this setup deployed live at:
[https://karthikn-vr.github.io/vagrant-project/](https://karthikn-vr.github.io/vagrant-project/)



