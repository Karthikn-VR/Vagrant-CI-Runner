#!/usr/bin/env bash
set -e

# Update system
sudo apt-get update -y
sudo apt-get upgrade -y

# Install required packages
sudo apt-get install -y git curl nginx

# Clone your repo (or pull latest if exists)
if [ ! -d "/home/vagrant/project_repo" ]; then
  git clone https://github.com/Karthikn-VR/vagrant-project.git /home/vagrant/project_repo
else
  cd /home/vagrant/project_repo && git pull
fi

# Deploy index.html to nginx
sudo cp /home/vagrant/project_repo/index.html /var/www/html/index.html
sudo systemctl restart nginx

# Setup GitHub Actions runner (as vagrant user)
RUNNER_DIR=/home/vagrant/actions-runner
if [ ! -d "$RUNNER_DIR" ]; then
  mkdir -p $RUNNER_DIR
  cd $RUNNER_DIR

  # Download GitHub runner
  curl -o actions-runner-linux-x64.tar.gz -L https://github.com/actions/runner/releases/download/v2.328.0/actions-runner-linux-x64-2.328.0.tar.gz
  tar xzf ./actions-runner-linux-x64.tar.gz
fi

cd $RUNNER_DIR

# ⚠️ Replace with fresh registration token each time
sudo -u vagrant ./config.sh --url https://github.com/Karthikn-VR/vagrant-project \
  --token BASAMPJF4OF7SMH5UMDNVN3I2QFCS \
  --labels self-hosted,vagrant-vm

# Install and start runner service (as root for systemd)
./svc.sh install
sudo ./svc.sh start
