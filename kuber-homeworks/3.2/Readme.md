Кластер развёрнут через Kubespray (Ansible). Версия Kubernetes — v1.33.7

На домашнем стенде (Proxmox) не хватает оперативной памяти ещё на две ВМ. Кластер собран по той же схеме, что нужна для 5 нод. 
Ноды k8s-w3 и k8s-w4 добавляются в инвентарь и подключаются одним плейбуком scale.yml

``` bash
ansible-playbook -i inventory/mycluster/inventory.ini --become scale.yml --limit=k8s-w3,k8s-w4
```

``` bash
kubectl get nodes -o wide
NAME      STATUS   ROLES           AGE   VERSION   INTERNAL-IP     EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION      CONTAINER-RUNTIME
k8s-cp1   Ready    control-plane   67d   v1.33.7   192.168.88.32   <none>        Ubuntu 24.04.1 LTS   6.8.0-151-generic   containerd://2.1.5
k8s-w1    Ready    <none>          67d   v1.33.7   192.168.88.31   <none>        Ubuntu 24.04.1 LTS   6.8.0-151-generic   containerd://2.1.5
k8s-w2    Ready    <none>          19h   v1.33.7   192.168.88.33   <none>        Ubuntu 24.04.1 LTS   6.8.0-155-generic   containerd://2.1.5
```

etcd
+------------------+---------+-------+----------------------------+----------------------------+------------+
|        ID        | STATUS  | NAME  |         PEER ADDRS         |        CLIENT ADDRS        | IS LEARNER |
+------------------+---------+-------+----------------------------+----------------------------+------------+
| 23c7caaa92b0502e | started | etcd1 | https://192.168.88.32:2380 | https://192.168.88.32:2379 |      false |
+------------------+---------+-------+----------------------------+----------------------------+------------+


``` bash
kubectl get pods -n kube-system -o wide
NAME                                       READY   STATUS    RESTARTS       AGE   IP              NODE      NOMINATED NODE   READINESS GATES
calico-kube-controllers-8445577b47-c8m9r   1/1     Running   1 (20h ago)    25h   10.233.69.6     k8s-cp1   <none>           <none>
calico-node-898v5                          1/1     Running   3 (21h ago)    67d   192.168.88.31   k8s-w1    <none>           <none>
calico-node-dk787                          1/1     Running   0              19h   192.168.88.33   k8s-w2    <none>           <none>
calico-node-j2sbw                          1/1     Running   3 (25h ago)    67d   192.168.88.32   k8s-cp1   <none>           <none>
coredns-5d784884df-bfxz7                   1/1     Running   0              25h   10.233.69.7     k8s-cp1   <none>           <none>
coredns-5d784884df-jk547                   1/1     Running   3 (25h ago)    67d   10.233.69.4     k8s-cp1   <none>           <none>
dns-autoscaler-56cb45595c-s9fsg            1/1     Running   0              25h   10.233.69.5     k8s-cp1   <none>           <none>
kube-apiserver-k8s-cp1                     1/1     Running   5 (25h ago)    67d   192.168.88.32   k8s-cp1   <none>           <none>
kube-controller-manager-k8s-cp1            1/1     Running   87 (84m ago)   67d   192.168.88.32   k8s-cp1   <none>           <none>
kube-proxy-6ndd9                           1/1     Running   0              19h   192.168.88.33   k8s-w2    <none>           <none>
kube-proxy-gl2jc                           1/1     Running   3 (21h ago)    67d   192.168.88.31   k8s-w1    <none>           <none>
kube-proxy-r5vfh                           1/1     Running   3 (25h ago)    67d   192.168.88.32   k8s-cp1   <none>           <none>
kube-scheduler-k8s-cp1                     1/1     Running   84 (15h ago)   67d   192.168.88.32   k8s-cp1   <none>           <none>
nginx-proxy-k8s-w1                         1/1     Running   3 (21h ago)    67d   192.168.88.31   k8s-w1    <none>           <none>
nginx-proxy-k8s-w2                         1/1     Running   0              19h   192.168.88.33   k8s-w2    <none>           <none>
nodelocaldns-7znql                         1/1     Running   3 (25h ago)    67d   192.168.88.32   k8s-cp1   <none>           <none>
nodelocaldns-bw7wt                         1/1     Running   0              19h   192.168.88.33   k8s-w2    <none>           <none>
nodelocaldns-wxnnz                         1/1     Running   3 (21h ago)    67d   192.168.88.31   k8s-w1    <none>           <none>
```
