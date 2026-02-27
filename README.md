# interview-hackathon

## architecture:
1. vagrant VM using virtualbox for ARM
2. docker installed in VM for build/deployment
    1. dockerhub account (PAT) used for image repository.
3. k3s for kubernetes within the VM
4. python flask app serving 3 routes (ping, system-info, home)
5. deployed using kubernetes manifefts, traefik gateway api to serve the content

## platform design
1. host machine installs virtualbox and vagrant from pkg. 
2. examine Vagrantfile for desired configuration
    1. since host machine is ARM, must use ARM vagrant box, (bento/ubuntu-22.04)
    2. 2 cpu, ~4gb ram to handle the k3s cluster comfortably
3. run `vagrant up` from the top level repo with the Vagrantgile
4. provison.sh will install docker, k3s, and some scaffolding within the VM
5. (NOT YET DONE) for hackathon, was going to utilize Makefile targets for build, push, deploy-dev, deploy-prod, and clean
    1. build - would build the flaskapp from Dockerfile
    2. push - would push to designated container registry
    3. deploy-* - would deploy via kubectl apply -f (for hackathon purposes) by editing the deployment yaml image tag using sed
    4. clean - resets the deployment.yaml image tag back to a clean state for sed.

## trade-offs
1. k3s comes with traefik out of the box, so installing nginx ingress or Envoy gateway not needed
    1. gateway api instead of nginx ingress because nginx ingress is now end of life.
2. dockerhub PAT credentials in provision.sh for hackathon, ideally would like to use a secrets manager or even manually input kubernetes secrets
3. normally would use helm to deploy, but going with Makefile to keep things more lightweight, 
    1. would have liked to implement a more proper pipeline script using all Makefile targets.