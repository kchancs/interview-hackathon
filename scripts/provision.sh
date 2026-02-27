#!/bin/bash

sudo apt update

# install docker
echo "---------- INSTALLING DOCKER ----------"
sudo apt --yes install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update
sudo apt --yes install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "dckr_pat_Ucp5CIxAW9yyrfCd24PkVaLH-Yo" | docker login --username kchancs --password-stdin

# install k3s
echo "---------- INSTALLING K3s ----------"
curl -sfL https://get.k3s.io | sh -

# add RO dockerhub PAT so kube-system images dont get pull errors
echo "Adding RO pat for initial kube-system pod image pull"
sudo mkdir -p /etc/rancher/k3s
sudo tee /etc/rancher/k3s/registries.yaml <<EOF
configs:
  "docker.io":
    auth:
      username: "kchancs"
      password: "dckr_pat_Ucp5CIxAW9yyrfCd24PkVaLH-Yo"
EOF
sudo systemctl restart k3s

sudo k3s kubectl create ns dev
sudo k3s kubectl create ns prod
