#!/bin/sh

# user-data.yaml
cat <<EOF >"${CI_USERDATA:?}"
#cloud-config
users:
  - name: ${USER:?}
    sudo: ALL=(ALL) NOPASSWD:ALL
    shell: /bin/bash
    lock_passwd: true
    ssh_authorized_keys:
      - $(cat "${KEY:?}.pub")
ssh:
  emit_keys_to_console: false
package_update: true
package_upgrade: false
packages:
- tree
- curl
allow_public_ssh_keys: true
disable_root: true
disable_root_opts: no-port-forwarding,no-agent-forwarding,no-X11-forwarding
ssh_deletekeys: true
ssh_quiet_keygen: true
mounts:
  - ["shared9p", "/mnt/${PROJECT_NAME:?}", "9p", "trans=virtio,version=9p2000.L,nofail,x-mount.mkdir", "0", "0"]
bootcmd:
  - printf "%s\n%s" "[Unit]" "After=cloud-init.target" | sudo systemctl edit sshd.service --stdin
  - systemctl daemon-reload
runcmd:
  - groupmod -g "$(id --group)" ${USER:?}
  - usermod -u "$(id --user)" ${USER:?}
  - chown ${USER:?}:${USER:?} /mnt/${PROJECT_NAME:?}
# install k3s
  - curl -sfL https://get.k3s.io | sh -
  - mkdir -p /home/${USER:?}/.kube
  - cp /etc/rancher/k3s/k3s.yaml /home/${USER:?}/.kube/config
  - chown -R ${USER:?}:${USER:?} /home/${USER:?}/.kube
  - su - ${USER:?} -c 'echo "export KUBECONFIG=~/.kube/config" >> ~/.bashrc'
# install helm
  - curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-4
  - chmod 700 get_helm.sh
  - ./get_helm.sh
  - rm get_helm.sh
final_message: Wubba Lubba dub-dub!
EOF
