Кластер развёрнут через Kubespray (Ansible). Версия Kubernetes — v1.33.7

На домашнем стенде (Proxmox) не хватает оперативной памяти ещё на две ВМ. Кластер собран по той же схеме, что нужна для 5 нод. 
Ноды k8s-w3 и k8s-w4 добавляются в инвентарь и подключаются одним плейбуком scale.yml

``` bash
ansible-playbook -i inventory/mycluster/inventory.ini --become scale.yml --limit=k8s-w3,k8s-w4
```

``` bash
kubectl get nodes -o wide
```
<img width="1351" height="90" alt="image" src="https://github.com/user-attachments/assets/90bc53eb-0d77-4642-b9ff-21fcc8f49aa7" />

etcd

<img width="1053" height="100" alt="image" src="https://github.com/user-attachments/assets/7d03719a-0c4d-425a-a534-764072ca5d23" />



``` bash
kubectl get pods -n kube-system -o wide
```
<img width="1351" height="370" alt="image" src="https://github.com/user-attachments/assets/f61edd33-3e14-434f-b59d-b3ff594d1b0b" />
