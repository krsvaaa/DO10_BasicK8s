## Part 1. Использование готового манифеста

Запускаю окружение Kubernetes с памятью 4ГБ

![a](pics/minicube_start.png)

Применяю манифест ```src/example/microservices.yml```

![a](pics/manifest_1.png)

Вывожу сервисы

![a](pics/kube_service.png)

Запускаю панель управления командой ```minikube dashboard```

![a](pics/dash_1.png)

![a](pics/dash_2.png)

![a](pics/dash_3.png)

![a](pics/dash_4.png)

![a](pics/dash_5.png)


Прокидываю туннели для доступа к развернутым сервисам с помощью команды ```minikube service --all```


![a](pics/kube_service_1.png)

![a](pics/kube_service_2.png)

В браузере открылись страницы сервисов:

**apache**

![a](pics/service_1.png)

**order**

![a](pics/service_2.png)

**catalog**

![a](pics/service_3.png)

**customer**

![a](pics/service_4.png)


## Part 2. Написание собственного манифеста

Написала манифест и разбила его на файлы в папке ```/src/manifests```

Последовательно применила манифесты

![a](pics/2_apply_1.png)

![a](pics/2_apply_2.png)

Проверила сервисы

![a](pics/2_services.png)

![a](pics/2_pods.png)

**Проверяю статус созданных объектов (секреты, конфигурационная карта, поды и сервисы) в кластере с помощью команд kubectl get <тип_объекта> <имя_объекта> и kubectl describe <тип_объекта> <имя_объекта>.**

### booking_service

```
>>> kubectl get deployment booking-service
NAME              READY   UP-TO-DATE   AVAILABLE   AGE
booking-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap booking-config
NAME             DATA   AGE
booking-config   15     87m

============================================================

>>> kubectl get secret booking-secrets
NAME              TYPE     DATA   AGE
booking-secrets   Opaque   6      86m

============================================================

>>> kubectl get service booking-service
NAME              TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)    AGE
booking-service   ClusterIP   10.105.133.171   <none>        8083/TCP   86m

============================================================

>>> kubectl describe deployment booking-service
Name:                   booking-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:38 +0300
Labels:                 run=booking-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=booking-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=booking-service
  Containers:
   booking-service:
    Image:      booking-service:v3
    Port:       8083/TCP
    Host Port:  0/TCP
    Environment Variables from:
      booking-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'booking-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'booking-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'booking-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'booking-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'booking-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'booking-secrets'>          Optional: false
    Mounts:                <none>
  Volumes:                 <none>
  Node-Selectors:          <none>
  Tolerations:             <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   booking-service-6ccc774b88 (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap booking-config
Name:         booking-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_UUID:
----
uuid=911ccb4c-c055-11eb-8529-0242ac130003

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

HOTEL_SERVICE_HOST:
----
hotel-service

HOTEL_SERVICE_PORT:
----
8082

LOYALTY_SERVICE_HOST:
----
loyalty-service

LOYALTY_SERVICE_PORT:
----
8085

PAYMENT_SERVICE_HOST:
----
payment-service

PAYMENT_SERVICE_PORT:
----
8084

POSTGRES_DB:
----
reservations_db

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432

RABBIT_MQ_EXCHANGE:
----
messagequeue-exchange

RABBIT_MQ_HOST:
----
rabbitmq

RABBIT_MQ_PORT:
----
5672

RABBIT_MQ_QUEUE_NAME:
----
messagequeue


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret booking-secrets
Name:         booking-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:   8 bytes
POSTGRES_USER:       8 bytes
PRIVATE_KEY:         1624 bytes
PUBLIC_KEY:          392 bytes
RABBIT_MQ_PASSWORD:  5 bytes
RABBIT_MQ_USER:      5 bytes

============================================================

>>> kubectl describe service booking-service
Name:                     booking-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=booking-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.105.133.171
IPs:                      10.105.133.171
Port:                     <unset>  8083/TCP
TargetPort:               8083/TCP
Endpoints:                10.244.0.25:8083
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### database 

```

>>> kubectl get deployment database
NAME       READY   UP-TO-DATE   AVAILABLE   AGE
database   1/1     1            1           118m

============================================================

>>> kubectl get secret database-secrets
NAME               TYPE     DATA   AGE
database-secrets   Opaque   2      86m

============================================================

>>> kubectl get service database
NAME       TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)    AGE
database   ClusterIP   10.96.113.200   <none>        5432/TCP   119m

============================================================

>>> kubectl describe deployment database-service

Name:                   database
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:32 +0300
Labels:                 run=database
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=database
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=database
  Containers:
   database:
    Image:      database:v3
    Port:       5432/TCP
    Host Port:  0/TCP
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'database-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'database-secrets'>  Optional: false
    Mounts:               <none>
  Volumes:                <none>
  Node-Selectors:         <none>
  Tolerations:            <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Available      True    MinimumReplicasAvailable
  Progressing    True    NewReplicaSetAvailable
OldReplicaSets:  <none>
NewReplicaSet:   database-664fcff5b8 (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe secret database-secrets
Name:         database-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:  8 bytes
POSTGRES_USER:      8 bytes

============================================================


>>> kubectl describe service database-service
Name:                     database
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=database
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.96.113.200
IPs:                      10.96.113.200
Port:                     <unset>  5432/TCP
TargetPort:               5432/TCP
Endpoints:                10.244.0.24:5432
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>


```

### gateway-service

```

>>> kubectl get deployment gateway-service
NAME              READY   UP-TO-DATE   AVAILABLE   AGE
gateway-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap gateway-config
NAME             DATA   AGE
gateway-config   13     87m

============================================================

>>> kubectl get service gateway-service
NAME              TYPE        CLUSTER-IP    EXTERNAL-IP   PORT(S)    AGE
gateway-service   ClusterIP   10.98.41.66   <none>        8087/TCP   86m

============================================================

>>> kubectl describe deployment gateway-service
Name:                   gateway-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:43 +0300
Labels:                 run=gateway-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=gateway-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=gateway-service
  Containers:
   gateway-service:
    Image:      gateway-service:v3
    Port:       8087/TCP
    Host Port:  0/TCP
    Environment Variables from:
      gateway-config  ConfigMap  Optional: false
    Environment:      <none>
    Mounts:           <none>
  Volumes:            <none>
  Node-Selectors:     <none>
  Tolerations:        <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Available      True    MinimumReplicasAvailable
  Progressing    True    NewReplicaSetAvailable
OldReplicaSets:  <none>
NewReplicaSet:   gateway-service-f59fb95b9 (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap gateway-config
Name:         gateway-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_HOST:
----
booking-service

BOOKING_SERVICE_PORT:
----
8083

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

HOTEL_SERVICE_HOST:
----
hotel-service

HOTEL_SERVICE_PORT:
----
8082

LOYALTY_SERVICE_HOST:
----
loyalty-service

LOYALTY_SERVICE_PORT:
----
8085

PAYMENT_SERVICE_HOST:
----
payment-service

PAYMENT_SERVICE_PORT:
----
8084

REPORT_SERVICE_HOST:
----
report-service

REPORT_SERVICE_PORT:
----
8086

SESSION_SERVICE_HOST:
----
session-service

SESSION_SERVICE_PORT:
----
8081


BinaryData
====

Events:  <none>

============================================================


>>> kubectl describe service gateway-service
Name:                     gateway-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=gateway-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.98.41.66
IPs:                      10.98.41.66
Port:                     <unset>  8087/TCP
TargetPort:               8087/TCP
Endpoints:                10.244.0.26:8087
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>


```

### hotel-service

```

>>> kubectl get deployment hotel-service
NAME            READY   UP-TO-DATE   AVAILABLE   AGE
hotel-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap hotel-config
NAME           DATA   AGE
hotel-config   5      87m

============================================================

>>> kubectl get secret hotel-secrets
NAME            TYPE     DATA   AGE
hotel-secrets   Opaque   4      86m

============================================================

>>> kubectl get service hotel-service
NAME            TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)    AGE
hotel-service   ClusterIP   10.106.207.100   <none>        8082/TCP   86m

============================================================

>>> kubectl describe deployment hotel-service
Name:                   hotel-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:50 +0300
Labels:                 run=hotel-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=hotel-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=hotel-service
  Containers:
   hotel-service:
    Image:      hotel-service:v3
    Port:       8082/TCP
    Host Port:  0/TCP
    Environment Variables from:
      hotel-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'hotel-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'hotel-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'hotel-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'hotel-secrets'>         Optional: false
    Mounts:               <none>
  Volumes:                <none>
  Node-Selectors:         <none>
  Tolerations:            <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   hotel-service-79989b857c (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap hotel-config
Name:         hotel-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_UUID:
----
uuid=911ccb4c-c055-11eb-8529-0242ac130003

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

POSTGRES_DB:
----
hotels_db

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret hotel-secrets
Name:         hotel-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:  8 bytes
POSTGRES_USER:      8 bytes
PRIVATE_KEY:        1624 bytes
PUBLIC_KEY:         392 bytes

============================================================

>>> kubectl describe service hotel-service
Name:                     hotel-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=hotel-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.106.207.100
IPs:                      10.106.207.100
Port:                     <unset>  8082/TCP
TargetPort:               8082/TCP
Endpoints:                10.244.0.27:8082
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### loyalty-service

```

>>> kubectl get deployment loyalty-service
NAME              READY   UP-TO-DATE   AVAILABLE   AGE
loyalty-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap loyalty-config
NAME             DATA   AGE
loyalty-config   5      87m

============================================================

>>> kubectl get secret loyalty-secrets
NAME              TYPE     DATA   AGE
loyalty-secrets   Opaque   4      86m

============================================================

>>> kubectl get service loyalty-service
NAME              TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)    AGE
loyalty-service   ClusterIP   10.104.46.178   <none>        8085/TCP   86m

============================================================

>>> kubectl describe deployment loyalty-service
Name:                   loyalty-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:55 +0300
Labels:                 run=loyalty-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=loyalty-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=loyalty-service
  Containers:
   loyalty-service:
    Image:      loyalty-service:v3
    Port:       8085/TCP
    Host Port:  0/TCP
    Environment Variables from:
      loyalty-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'loyalty-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'loyalty-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'loyalty-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'loyalty-secrets'>         Optional: false
    Mounts:               <none>
  Volumes:                <none>
  Node-Selectors:         <none>
  Tolerations:            <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   loyalty-service-54f4489d84 (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap loyalty-config
Name:         loyalty-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_UUID:
----
uuid=911ccb4c-c055-11eb-8529-0242ac130003

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

POSTGRES_DB:
----
balances_db

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret loyalty-secrets
Name:         loyalty-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:  8 bytes
POSTGRES_USER:      8 bytes
PRIVATE_KEY:        1624 bytes
PUBLIC_KEY:         392 bytes

============================================================

>>> kubectl describe service loyalty-service
Name:                     loyalty-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=loyalty-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.104.46.178
IPs:                      10.104.46.178
Port:                     <unset>  8085/TCP
TargetPort:               8085/TCP
Endpoints:                10.244.0.28:8085
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### payment-service

```

>>> kubectl get deployment payment-service
NAME              READY   UP-TO-DATE   AVAILABLE   AGE
payment-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap payment-config
NAME             DATA   AGE
payment-config   5      87m

============================================================

>>> kubectl get secret payment-secrets
NAME              TYPE     DATA   AGE
payment-secrets   Opaque   4      86m

============================================================

>>> kubectl get service payment-service
NAME              TYPE        CLUSTER-IP       EXTERNAL-IP   PORT(S)    AGE
payment-service   ClusterIP   10.103.227.196   <none>        8084/TCP   86m

============================================================

>>> kubectl describe deployment payment-service
Name:                   payment-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:25:00 +0300
Labels:                 run=payment-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=payment-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=payment-service
  Containers:
   payment-service:
    Image:      payment-service:v3
    Port:       8084/TCP
    Host Port:  0/TCP
    Environment Variables from:
      payment-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'payment-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'payment-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'payment-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'payment-secrets'>         Optional: false
    Mounts:               <none>
  Volumes:                <none>
  Node-Selectors:         <none>
  Tolerations:            <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   payment-service-55b94cffcf (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap payment-config
Name:         payment-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_UUID:
----
uuid=911ccb4c-c055-11eb-8529-0242ac130003

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

POSTGRES_DB:
----
payments_db

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret payment-secrets
Name:         payment-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:  8 bytes
POSTGRES_USER:      8 bytes
PRIVATE_KEY:        1624 bytes
PUBLIC_KEY:         392 bytes

============================================================

>>> kubectl describe service payment-service
Name:                     payment-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=payment-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.103.227.196
IPs:                      10.103.227.196
Port:                     <unset>  8084/TCP
TargetPort:               8084/TCP
Endpoints:                10.244.0.29:8084
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### report-service

```

>>> kubectl get deployment report-service
NAME             READY   UP-TO-DATE   AVAILABLE   AGE
report-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap report-config
NAME            DATA   AGE
report-config   9      87m

============================================================

>>> kubectl get secret report-secrets
NAME             TYPE     DATA   AGE
report-secrets   Opaque   6      86m

============================================================

>>> kubectl get service report-service
NAME             TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)    AGE
report-service   ClusterIP   10.111.181.23   <none>        8086/TCP   86m

============================================================

>>> kubectl describe deployment report-service
Name:                   report-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:25:03 +0300
Labels:                 run=report-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=report-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=report-service
  Containers:
   report-service:
    Image:      report-service:v3
    Port:       8086/TCP
    Host Port:  0/TCP
    Environment Variables from:
      report-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'report-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'report-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'report-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'report-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'report-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'report-secrets'>          Optional: false
    Mounts:                <none>
  Volumes:                 <none>
  Node-Selectors:          <none>
  Tolerations:             <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   report-service-7ff7dd464c (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap report-config
Name:         report-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
BOOKING_SERVICE_UUID:
----
uuid=911ccb4c-c055-11eb-8529-0242ac130003

GATEWAY_SERVICE_UUID:
----
b51ceda2-bfa5-11eb-8529-0242ac130003

POSTGRES_DB:
----
statistics_db

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432

RABBIT_MQ_EXCHANGE:
----
messagequeue-exchange

RABBIT_MQ_HOST:
----
rabbitmq

RABBIT_MQ_PORT:
----
5672

RABBIT_MQ_QUEUE_NAME:
----
messagequeue


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret report-secrets
Name:         report-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:   8 bytes
POSTGRES_USER:       8 bytes
PRIVATE_KEY:         1624 bytes
PUBLIC_KEY:          392 bytes
RABBIT_MQ_PASSWORD:  5 bytes
RABBIT_MQ_USER:      5 bytes

============================================================

>>> kubectl describe service report-service
Name:                     report-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=report-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.111.181.23
IPs:                      10.111.181.23
Port:                     <unset>  8086/TCP
TargetPort:               8086/TCP
Endpoints:                10.244.0.30:8086
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### session-service

```

>>> kubectl get deployment session-service
NAME              READY   UP-TO-DATE   AVAILABLE   AGE
session-service   1/1     1            1           86m

============================================================

>>> kubectl get configmap session-config
NAME             DATA   AGE
session-config   5      87m

============================================================

>>> kubectl get secret session-secrets
NAME              TYPE     DATA   AGE
session-secrets   Opaque   6      86m

============================================================

>>> kubectl get service session-service
NAME              TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)    AGE
session-service   ClusterIP   10.98.227.87   <none>        8081/TCP   86m

============================================================

>>> kubectl describe deployment session-service
Name:                   session-service
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:25:08 +0300
Labels:                 run=session-service
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=session-service
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=session-service
  Containers:
   session-service:
    Image:      session-service:v3
    Port:       8081/TCP
    Host Port:  0/TCP
    Environment Variables from:
      session-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'session-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'session-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'session-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'session-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'session-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'session-secrets'>          Optional: false
    Mounts:                <none>
  Volumes:                 <none>
  Node-Selectors:          <none>
  Tolerations:             <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Progressing    True    NewReplicaSetAvailable
  Available      True    MinimumReplicasAvailable
OldReplicaSets:  <none>
NewReplicaSet:   session-service-bdc5874b (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe configmap session-config
Name:         session-config
Namespace:    default
Labels:       <none>
Annotations:  <none>

Data
====
POSTGRES_DB:
----
app

POSTGRES_HOST:
----
database

POSTGRES_PORT:
----
5432

RABBIT_MQ_HOST:
----
rabbitmq

RABBIT_MQ_PORT:
----
5672


BinaryData
====

Events:  <none>

============================================================

>>> kubectl describe secret session-secrets
Name:         session-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
POSTGRES_PASSWORD:   8 bytes
POSTGRES_USER:       8 bytes
PRIVATE_KEY:         1624 bytes
PUBLIC_KEY:          392 bytes
RABBIT_MQ_PASSWORD:  5 bytes
RABBIT_MQ_USER:      5 bytes

============================================================

>>> kubectl describe service session-service
Name:                     session-service
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=session-service
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.98.227.87
IPs:                      10.98.227.87
Port:                     <unset>  8081/TCP
TargetPort:               8081/TCP
Endpoints:                10.244.0.36:8081
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>


```

### rabbitmq

```

>>> kubectl get deployment rabbitmq
NAME       READY   UP-TO-DATE   AVAILABLE   AGE
rabbitmq   1/1     1            1           122m

============================================================

>>> kubectl get secret rabbitmq-secrets
NAME               TYPE     DATA   AGE
rabbitmq-secrets   Opaque   2      86m

============================================================

>>> kubectl get service rabbitmq
NAME       TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)              AGE
rabbitmq   ClusterIP   10.97.153.145   <none>        5672/TCP,15672/TCP   123m

============================================================

>>> kubectl describe deployment rabbitmq
Name:                   rabbitmq
Namespace:              default
CreationTimestamp:      Tue, 05 May 2026 15:24:27 +0300
Labels:                 run=rabbitmq
Annotations:            deployment.kubernetes.io/revision: 1
Selector:               run=rabbitmq
Replicas:               1 desired | 1 updated | 1 total | 1 available | 0 unavailable
StrategyType:           RollingUpdate
MinReadySeconds:        0
RollingUpdateStrategy:  25% max unavailable, 25% max surge
Pod Template:
  Labels:  run=rabbitmq
  Containers:
   rabbitmq:
    Image:       rabbitmq:v3
    Ports:       5672/TCP, 15672/TCP
    Host Ports:  0/TCP, 0/TCP
    Environment:
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'rabbitmq-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'rabbitmq-secrets'>  Optional: false
    Mounts:                <none>
  Volumes:                 <none>
  Node-Selectors:          <none>
  Tolerations:             <none>
Conditions:
  Type           Status  Reason
  ----           ------  ------
  Available      True    MinimumReplicasAvailable
  Progressing    True    NewReplicaSetAvailable
OldReplicaSets:  <none>
NewReplicaSet:   rabbitmq-65b4c6bdcd (1/1 replicas created)
Events:          <none>

============================================================

>>> kubectl describe secret rabbitmq-secrets
Name:         rabbitmq-secrets
Namespace:    default
Labels:       <none>
Annotations:  <none>

Type:  Opaque

Data
====
RABBIT_MQ_PASSWORD:  5 bytes
RABBIT_MQ_USER:      5 bytes

============================================================

>>> kubectl describe service rabbitmq

Name:                     rabbitmq
Namespace:                default
Labels:                   <none>
Annotations:              <none>
Selector:                 run=rabbitmq
Type:                     ClusterIP
IP Family Policy:         SingleStack
IP Families:              IPv4
IP:                       10.97.153.145
IPs:                      10.97.153.145
Port:                     amqp  5672/TCP
TargetPort:               5672/TCP
Endpoints:                10.244.0.23:5672
Port:                     management  15672/TCP
TargetPort:               15672/TCP
Endpoints:                10.244.0.23:15672
Session Affinity:         None
Internal Traffic Policy:  Cluster
Events:                   <none>

```

### Поды

```

>>> kubectl describe pod booking-service-6ccc774b88-pfl72
Name:             booking-service-6ccc774b88-pfl72
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:38 +0300
Labels:           pod-template-hash=6ccc774b88
                  run=booking-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.25
IPs:
  IP:           10.244.0.25
Controlled By:  ReplicaSet/booking-service-6ccc774b88
Containers:
  booking-service:
    Container ID:   docker://81416e0a6d36ef850c80fb9e99740ce09e5dcca201ab5ccf084fc9eccf9cb013
    Image:          booking-service:v3
    Image ID:       docker://sha256:24a71c2e407876addebd8fb275ab5b3632308531d31f42834762680536df0833
    Port:           8083/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:04:15 +0300
    Last State:     Terminated
      Reason:       Error
      Exit Code:    1
      Started:      Tue, 05 May 2026 15:58:44 +0300
      Finished:     Tue, 05 May 2026 15:59:07 +0300
    Ready:          True
    Restart Count:  8
    Environment Variables from:
      booking-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'booking-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'booking-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'booking-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'booking-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'booking-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'booking-secrets'>          Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-hrmg7 (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-hrmg7:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason   Age                 From     Message
  ----     ------   ----                ----     -------
  Warning  BackOff  51m (x13 over 65m)  kubelet  spec.containers{booking-service}: Back-off restarting failed container booking-service in pod booking-service-6ccc774b88-pfl72_default(94abab6b-dda4-4945-84f9-f6c7e761d84b)
  Normal   Pulled   47m (x9 over 66m)   kubelet  spec.containers{booking-service}: Container image "booking-service:v3" already present on machine and can be accessed by the pod
  Normal   Created  47m (x9 over 66m)   kubelet  spec.containers{booking-service}: Container created
  Normal   Started  47m (x9 over 66m)   kubelet  spec.containers{booking-service}: Container started

============================================================

>>> kubectl describe pod database-664fcff5b8-kbrj2
Name:             database-664fcff5b8-kbrj2
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:32 +0300
Labels:           pod-template-hash=664fcff5b8
                  run=database
Annotations:      <none>
Status:           Running
IP:               10.244.0.24
IPs:
  IP:           10.244.0.24
Controlled By:  ReplicaSet/database-664fcff5b8
Containers:
  database:
    Container ID:   docker://70a2b42326b614ef334d642740079b1a2d554b132006531bf5788af8160145aa
    Image:          database:v3
    Image ID:       docker://sha256:50e46bcb6bc84e0b96761a3626a20d65248e3955840f54b80c269418aaee362d
    Port:           5432/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:01:53 +0300
    Ready:          True
    Restart Count:  0
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'database-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'database-secrets'>  Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-xdl5h (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-xdl5h:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason             Age                  From     Message
  ----     ------             ----                 ----     -------
  Warning  ErrImageNeverPull  51m (x162 over 86m)  kubelet  spec.containers{database}: Container image "database:v3" is not present with pull policy of Never
  Normal   Pulled             49m                  kubelet  spec.containers{database}: Container image "database:v3" already present on machine and can be accessed by the pod
  Normal   Created            49m                  kubelet  spec.containers{database}: Container created
  Normal   Started            49m                  kubelet  spec.containers{database}: Container started

============================================================

>>> kubectl describe pod gateway-service-f59fb95b9-f5mdd
Name:             gateway-service-f59fb95b9-f5mdd
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:43 +0300
Labels:           pod-template-hash=f59fb95b9
                  run=gateway-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.26
IPs:
  IP:           10.244.0.26
Controlled By:  ReplicaSet/gateway-service-f59fb95b9
Containers:
  gateway-service:
    Container ID:   docker://89e98f50da6e247e07d3aefac80aae9ca3dacc129d0492801c0ebefc97f1743f
    Image:          gateway-service:v3
    Image ID:       docker://sha256:dfc48b36ec21c378612aaf7093f238392d73bae0e017111bb9d698197baf8fad
    Port:           8087/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 15:48:51 +0300
    Ready:          True
    Restart Count:  0
    Environment Variables from:
      gateway-config  ConfigMap  Optional: false
    Environment:      <none>
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-cxrb5 (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-cxrb5:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:                      <none>

============================================================

>>> kubectl describe pod hotel-service-79989b857c-9dh54
Name:             hotel-service-79989b857c-9dh54
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:50 +0300
Labels:           pod-template-hash=79989b857c
                  run=hotel-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.27
IPs:
  IP:           10.244.0.27
Controlled By:  ReplicaSet/hotel-service-79989b857c
Containers:
  hotel-service:
    Container ID:   docker://7767a6109b1bd6491aaf06f841034415e99cc3807f006da82668325d20af4d48
    Image:          hotel-service:v3
    Image ID:       docker://sha256:c80ca3feff7c4bd7b1a8e3e6737aa443c0af450a8e03c8fcb696a2ea17775328
    Port:           8082/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:02:57 +0300
    Last State:     Terminated
      Reason:       Error
      Exit Code:    1
      Started:      Tue, 05 May 2026 15:57:31 +0300
      Finished:     Tue, 05 May 2026 15:57:54 +0300
    Ready:          True
    Restart Count:  7
    Environment Variables from:
      hotel-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'hotel-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'hotel-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'hotel-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'hotel-secrets'>         Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-dh84x (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-dh84x:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason   Age                 From     Message
  ----     ------   ----                ----     -------
  Warning  BackOff  50m (x10 over 61m)  kubelet  spec.containers{hotel-service}: Back-off restarting failed container hotel-service in pod hotel-service-79989b857c-9dh54_default(a34fbe31-cab1-46f6-873e-77ffcf9cbda3)
  Normal   Pulled   48m (x8 over 62m)   kubelet  spec.containers{hotel-service}: Container image "hotel-service:v3" already present on machine and can be accessed by the pod
  Normal   Created  48m (x8 over 62m)   kubelet  spec.containers{hotel-service}: Container created
  Normal   Started  48m (x8 over 62m)   kubelet  spec.containers{hotel-service}: Container started

============================================================

>>> kubectl describe pod loyalty-service-54f4489d84-5ssr2
Name:             loyalty-service-54f4489d84-5ssr2
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:55 +0300
Labels:           pod-template-hash=54f4489d84
                  run=loyalty-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.28
IPs:
  IP:           10.244.0.28
Controlled By:  ReplicaSet/loyalty-service-54f4489d84
Containers:
  loyalty-service:
    Container ID:   docker://2a28c52f07f67d5ec66fff66d3a894e6a605a38f3bace81a6ded9df889e0b6d8
    Image:          loyalty-service:v3
    Image ID:       docker://sha256:75b6afc51b646c1714dbee03212983fa5eb7df54817c8788ce512abc854f2c98
    Port:           8085/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:03:25 +0300
    Last State:     Terminated
      Reason:       Error
      Exit Code:    1
      Started:      Tue, 05 May 2026 15:57:59 +0300
      Finished:     Tue, 05 May 2026 15:58:25 +0300
    Ready:          True
    Restart Count:  7
    Environment Variables from:
      loyalty-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'loyalty-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'loyalty-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'loyalty-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'loyalty-secrets'>         Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-4hfs8 (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-4hfs8:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason   Age                 From     Message
  ----     ------   ----                ----     -------
  Warning  BackOff  50m (x10 over 60m)  kubelet  spec.containers{loyalty-service}: Back-off restarting failed container loyalty-service in pod loyalty-service-54f4489d84-5ssr2_default(e60173cc-e785-4d19-b87d-a68025d7f7d4)
  Normal   Pulled   47m (x8 over 62m)   kubelet  spec.containers{loyalty-service}: Container image "loyalty-service:v3" already present on machine and can be accessed by the pod
  Normal   Created  47m (x8 over 62m)   kubelet  spec.containers{loyalty-service}: Container created
  Normal   Started  47m (x8 over 62m)   kubelet  spec.containers{loyalty-service}: Container started

============================================================

>>> kubectl describe pod payment-service-55b94cffcf-sshhz
Name:             payment-service-55b94cffcf-sshhz
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:25:00 +0300
Labels:           pod-template-hash=55b94cffcf
                  run=payment-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.29
IPs:
  IP:           10.244.0.29
Controlled By:  ReplicaSet/payment-service-55b94cffcf
Containers:
  payment-service:
    Container ID:   docker://1656792a3d0ea2524a0a6f87b0205c66b2bd1f81cb0abfbc7c8b2b9f9be202ae
    Image:          payment-service:v3
    Image ID:       docker://sha256:45408af37485a1abc33ffc379a5c9c4555aa18ca4cb01121819a3944adb3bc5d
    Port:           8084/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:03:18 +0300
    Last State:     Terminated
      Reason:       Error
      Exit Code:    1
      Started:      Tue, 05 May 2026 15:57:36 +0300
      Finished:     Tue, 05 May 2026 15:57:59 +0300
    Ready:          True
    Restart Count:  7
    Environment Variables from:
      payment-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:      <set to the key 'POSTGRES_USER' in secret 'payment-secrets'>      Optional: false
      POSTGRES_PASSWORD:  <set to the key 'POSTGRES_PASSWORD' in secret 'payment-secrets'>  Optional: false
      PRIVATE_KEY:        <set to the key 'PRIVATE_KEY' in secret 'payment-secrets'>        Optional: false
      PUBLIC_KEY:         <set to the key 'PUBLIC_KEY' in secret 'payment-secrets'>         Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-b8hjq (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-b8hjq:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason   Age                 From     Message
  ----     ------   ----                ----     -------
  Warning  BackOff  51m (x11 over 60m)  kubelet  spec.containers{payment-service}: Back-off restarting failed container payment-service in pod payment-service-55b94cffcf-sshhz_default(a6966992-6485-4f2f-a045-9077231d7e9a)
  Normal   Pulled   48m (x8 over 62m)   kubelet  spec.containers{payment-service}: Container image "payment-service:v3" already present on machine and can be accessed by the pod
  Normal   Created  48m (x8 over 62m)   kubelet  spec.containers{payment-service}: Container created
  Normal   Started  47m (x8 over 62m)   kubelet  spec.containers{payment-service}: Container started

============================================================

>>> kubectl describe pod rabbitmq-65b4c6bdcd-mj9qk
Name:             rabbitmq-65b4c6bdcd-mj9qk
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:24:27 +0300
Labels:           pod-template-hash=65b4c6bdcd
                  run=rabbitmq
Annotations:      <none>
Status:           Running
IP:               10.244.0.23
IPs:
  IP:           10.244.0.23
Controlled By:  ReplicaSet/rabbitmq-65b4c6bdcd
Containers:
  rabbitmq:
    Container ID:   docker://d257e91f60dfe4ba05fc3500ff056f7e0f54ccce58992658af33e537b34db708
    Image:          rabbitmq:v3
    Image ID:       docker://sha256:b957b7a4df12e8c72c1edb8aed6e5d1c1f519955cf2abeb3a9bb37e4fcf81952
    Ports:          5672/TCP, 15672/TCP
    Host Ports:     0/TCP, 0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 15:49:56 +0300
    Ready:          True
    Restart Count:  0
    Environment:
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'rabbitmq-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'rabbitmq-secrets'>  Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-jfdpz (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-jfdpz:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:                      <none>

============================================================

>>> kubectl describe pod report-service-7ff7dd464c-svdgq
Name:             report-service-7ff7dd464c-svdgq
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 15:25:04 +0300
Labels:           pod-template-hash=7ff7dd464c
                  run=report-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.30
IPs:
  IP:           10.244.0.30
Controlled By:  ReplicaSet/report-service-7ff7dd464c
Containers:
  report-service:
    Container ID:   docker://02bc4f490e5e3c1c3389764d019af033bdbdfb7086ded26db2a227e64bd55998
    Image:          report-service:v3
    Image ID:       docker://sha256:afc69a46608714cbe9ee5249e44549d0ad6f1a89fb24da255dbd6934fa921889
    Port:           8086/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:03:23 +0300
    Last State:     Terminated
      Reason:       Error
      Exit Code:    1
      Started:      Tue, 05 May 2026 15:57:57 +0300
      Finished:     Tue, 05 May 2026 15:58:23 +0300
    Ready:          True
    Restart Count:  7
    Environment Variables from:
      report-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'report-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'report-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'report-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'report-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'report-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'report-secrets'>          Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-6lxh8 (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-6lxh8:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason   Age                 From     Message
  ----     ------   ----                ----     -------
  Warning  BackOff  50m (x11 over 60m)  kubelet  spec.containers{report-service}: Back-off restarting failed container report-service in pod report-service-7ff7dd464c-svdgq_default(b1b412f0-ae40-4434-bee4-2122eabcec0f)
  Normal   Pulled   47m (x8 over 61m)   kubelet  spec.containers{report-service}: Container image "report-service:v3" already present on machine and can be accessed by the pod
  Normal   Created  47m (x8 over 61m)   kubelet  spec.containers{report-service}: Container created
  Normal   Started  47m (x8 over 61m)   kubelet  spec.containers{report-service}: Container started

============================================================

>>> kubectl describe pod session-service-bdc5874b-mj8dl
Name:             session-service-bdc5874b-mj8dl
Namespace:        default
Priority:         0
Service Account:  default
Node:             minikube/192.168.49.2
Start Time:       Tue, 05 May 2026 16:13:53 +0300
Labels:           pod-template-hash=bdc5874b
                  run=session-service
Annotations:      <none>
Status:           Running
IP:               10.244.0.36
IPs:
  IP:           10.244.0.36
Controlled By:  ReplicaSet/session-service-bdc5874b
Containers:
  session-service:
    Container ID:   docker://13f950ad9475154bfc478efd9b523adc96f51284ecf522b06089b0b118989310
    Image:          session-service:v3
    Image ID:       docker://sha256:aeed383205fc43194dca1403b280031fcefcc0b9a236567328af3d43d69739e9
    Port:           8081/TCP
    Host Port:      0/TCP
    State:          Running
      Started:      Tue, 05 May 2026 16:13:54 +0300
    Ready:          True
    Restart Count:  0
    Environment Variables from:
      session-config  ConfigMap  Optional: false
    Environment:
      POSTGRES_USER:       <set to the key 'POSTGRES_USER' in secret 'session-secrets'>       Optional: false
      POSTGRES_PASSWORD:   <set to the key 'POSTGRES_PASSWORD' in secret 'session-secrets'>   Optional: false
      RABBIT_MQ_USER:      <set to the key 'RABBIT_MQ_USER' in secret 'session-secrets'>      Optional: false
      RABBIT_MQ_PASSWORD:  <set to the key 'RABBIT_MQ_PASSWORD' in secret 'session-secrets'>  Optional: false
      PRIVATE_KEY:         <set to the key 'PRIVATE_KEY' in secret 'session-secrets'>         Optional: false
      PUBLIC_KEY:          <set to the key 'PUBLIC_KEY' in secret 'session-secrets'>          Optional: false
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-54lhn (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True 
  Initialized                 True 
  Ready                       True 
  ContainersReady             True 
  PodScheduled                True 
Volumes:
  kube-api-access-54lhn:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  37m   default-scheduler  Successfully assigned default/session-service-bdc5874b-mj8dl to minikube
  Normal  Pulled     37m   kubelet            spec.containers{session-service}: Container image "session-service:v3" already present on machine and can be accessed by the pod
  Normal  Created    37m   kubelet            spec.containers{session-service}: Container created
  Normal  Started    37m   kubelet            spec.containers{session-service}: Container started

```


Проверяю наличие правильных значений секретов командой ```kubectl get secret my-secret -o jsonpath='{.data.password}' | base64 --decode``` для декодирования секрета

![a](pics/secrets.png)

Проверяю логи приложения, запущенного в кластере, командой ```kubectl logs <имя_контейнера>```


![a](pics/logs_1.png)

![a](pics/logs_2.png)

Прокидываю туннели для доступа к gateway service и session service


![a](pics/2_forwanding.png)

Провожу тесты

![a](pics/2_tests_1.png)

![a](pics/2_tests_2.png)


Загружаю аддон для дашборда для отоброжения доп.метрик

![a](pics/addon.png)

Запускаю дашборд

![a](pics/launch_dash.png)

![a](pics/2_dash_1.png)

![a](pics/2_dash_2.png)

![a](pics/2_dash_3.png)

![a](pics/2_dash_4.png)

![a](pics/2_dash_5.png)

![a](pics/2_dash_6.png)

![a](pics/2_dash_7.png)

![a](pics/2_dash_8.png)

![a](pics/2_dash_9.png)

![a](pics/2_dash_10.png)

![a](pics/2_dash_11.png)




Добавляю новую зависимость в pom.xml всех сервисов

```
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>

```


Пересобираю образы и загружаю их в minikube

Добавляю строки в ```3_booking.yml```

```
  strategy:
    type: Recreate
```

Запускаю скрипт ```time.sh```


![a](pics/time_1.png)


Меняю стратегию 

```
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxUnavailable: 1
      maxSurge: 1
```

Снова запускаю скрипт ```time.sh```


![a](pics/time_2.png)



