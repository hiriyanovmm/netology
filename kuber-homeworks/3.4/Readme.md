### Задание 1
В Kubernetes у Deployment встроены только две стратегии: Recreate и RollingUpdate. 
Blue-Green и Canary собирают вручную.
#### Recreate 
Это единственная стратегия, при которой две несовместимые версии не работают одновременно и не нужны дополнительные ресурсы: старые поды освобождают ресурсы, новые их занимают.

### Задание 2
#### Развернул версию 1.19 
kubectl apply -f deployment.yaml -f service.yaml

kubectl get pods -l app=netology-app -o wide
``` bash
NAME                            READY   STATUS    RESTARTS   AGE   IP               NODE     NOMINATED NODE   READINESS GATES
netology-app-7ff4774ffc-7842t   2/2     Running   0          15m   10.233.103.135   k8s-w1   <none>           <none>
netology-app-7ff4774ffc-7knkw   2/2     Running   0          15m   10.233.110.1     k8s-w2   <none>           <none>
netology-app-7ff4774ffc-7m6ff   2/2     Running   0          15m   10.233.103.191   k8s-w1   <none>           <none>
netology-app-7ff4774ffc-7x76c   2/2     Running   0          15m   10.233.110.2     k8s-w2   <none>           <none>
netology-app-7ff4774ffc-vphwc   2/2     Running   0          15m   10.233.103.134   k8s-w1   <none>           <none>
```

#### Запустил мониторинг во втором терминале

kubectl run checker --image=wbitt/network-multitool --restart=Never -- sleep infinity

kubectl exec -it checker -- sh -c 'while true; do curl -sI -m 1 http://netology-app | grep -E "Server|HTTP" | tr "\n" " "; echo; sleep 0.5; done'

#### Обновил до 1.20:

kubectl set image deployment/netology-app nginx=nginx:1.20

kubectl annotate deployment netology-app kubernetes.io/change-cause="nginx 1.20" --overwrite

kubectl rollout status deployment netology-app

``` text
deployment.apps/netology-app image updated
deployment.apps/netology-app annotated
Waiting for deployment spec update to be observed...
Waiting for deployment "netology-app" rollout to finish: 0 out of 5 new replicas have been updated...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 5 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 3 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 3 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 3 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 2 old replicas are pending termination...
Waiting for deployment "netology-app" rollout to finish: 2 old replicas are pending termination...
deployment "netology-app" successfully rolled out
```

В терминале с мониторингом видно как переключается версия

<img width="282" height="873" alt="image" src="https://github.com/user-attachments/assets/4e2451cd-9840-43f0-88ae-2d5af8bebd1c" />

#### Сломанное обновление до 1.50

kubectl set image deployment/netology-app nginx=nginx:1.50

kubectl annotate deployment netology-app kubernetes.io/change-cause="nginx 1.50 (broken)" --overwrite

kubectl get pods -l app=netology-app
``` text
NAME                            READY   STATUS             RESTARTS   AGE
netology-app-6f8c44479b-97cl8   1/2     ImagePullBackOff   0          23s
netology-app-6f8c44479b-b7pzf   1/2     ImagePullBackOff   0          23s
netology-app-6f8c44479b-f8pgt   1/2     ImagePullBackOff   0          23s
netology-app-6f8c44479b-lnl8p   1/2     ImagePullBackOff   0          23s
netology-app-6f8c44479b-tx947   1/2     ImagePullBackOff   0          23s
netology-app-78cdf7f84f-6htcl   2/2     Running            0          6m33s
netology-app-78cdf7f84f-dd5bm   2/2     Running            0          6m34s
netology-app-78cdf7f84f-g7dcs   2/2     Running            0          6m34s
netology-app-78cdf7f84f-gk4s7   2/2     Running            0          6m34s
netology-app-78cdf7f84f-rx6kk   2/2     Running            0          6m33s
```

Продолжает отвечать версия 1.20

<img width="218" height="695" alt="image" src="https://github.com/user-attachments/assets/4c211e6f-3c9f-4fb5-aad7-b1d7e417b8de" />

#### Откат

kubectl rollout undo deployment netology-app

kubectl rollout status deployment netology-app
kubectl get pods -l app=netology-app

``` text
NAME                            READY   STATUS        RESTARTS   AGE
netology-app-6f8c44479b-97cl8   1/2     Terminating   0          17m
netology-app-6f8c44479b-b7pzf   1/2     Terminating   0          17m
netology-app-6f8c44479b-f8pgt   1/2     Terminating   0          17m
netology-app-6f8c44479b-lnl8p   1/2     Terminating   0          17m
netology-app-6f8c44479b-tx947   1/2     Terminating   0          17m
netology-app-78cdf7f84f-6htcl   2/2     Running       0          23m
netology-app-78cdf7f84f-dd5bm   2/2     Running       0          23m
netology-app-78cdf7f84f-g7dcs   2/2     Running       0          23m
netology-app-78cdf7f84f-gk4s7   2/2     Running       0          23m
netology-app-78cdf7f84f-rx6kk   2/2     Running       0          23m
```

### Задание 3
