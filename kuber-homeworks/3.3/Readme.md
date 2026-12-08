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
