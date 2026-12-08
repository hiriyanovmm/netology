kubectl get pods,svc -n app -o wide
``` bash
NAME                            READY   STATUS    RESTARTS   AGE   IP               NODE     NOMINATED NODE   READINESS GATES
pod/backend-5bb7d7d96c-m9jmv    1/1     Running   0          47s   10.233.103.189   k8s-w1   <none>           <none>
pod/cache-564f8cd5d9-lf54x      1/1     Running   0          44s   10.233.103.190   k8s-w1   <none>           <none>
pod/frontend-7b9d484cf9-s4zln   1/1     Running   0          48s   10.233.103.188   k8s-w1   <none>           <none>

NAME               TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)   AGE   SELECTOR
service/backend    ClusterIP   10.233.30.126   <none>        80/TCP    47s   app=backend
service/cache      ClusterIP   10.233.49.142   <none>        80/TCP    43s   app=cache
service/frontend   ClusterIP   10.233.52.200   <none>        80/TCP    49s   app=frontend
```


#### Запрещённые подключения
``` bash
kubectl exec -n app deploy/frontend -- curl -s --max-time 3 http://cache
kubectl exec -n app deploy/backend  -- curl -s --max-time 3 http://frontend
kubectl exec -n app deploy/cache    -- curl -s --max-time 3 http://backend
kubectl exec -n app deploy/cache    -- curl -s --max-time 3 http://frontend
command terminated with exit code 28
command terminated with exit code 28
command terminated with exit code 28
command terminated with exit code 28
```
curl exit code 28 как раз говорит о timeout, подключение запрещено

#### Разрешённые подключения
``` bash
kubectl exec -n app deploy/frontend -- curl -s --max-time 3 http://backend
kubectl exec -n app deploy/backend  -- curl -s --max-time 3 http://cache
WBITT Network MultiTool (with NGINX) - backend-5bb7d7d96c-m9jmv - 10.233.103.189 - HTTP: 80 , HTTPS: 443 . (Formerly praqma/network-multitool)
WBITT Network MultiTool (with NGINX) - cache-564f8cd5d9-lf54x - 10.233.103.190 - HTTP: 80 , HTTPS: 443 . (Formerly praqma/network-multitool)
```
