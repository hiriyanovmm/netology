#### Создать в этой подсети NAT-инстанс, присвоив ему адрес 192.168.10.254. В качестве image_id использовать fd80mrhj8fl2oe87o4e1

<img width="1574" height="57" alt="image" src="https://github.com/user-attachments/assets/3e704440-14e8-4d8d-a74c-07f928cad25d" />

#### Создать в этой публичной подсети виртуалку с публичным IP, подключиться к ней и убедиться, что есть доступ к интернету.

<img width="1545" height="65" alt="image" src="https://github.com/user-attachments/assets/619d69a4-cef2-41cf-8759-0dc946622bfb" />

<img width="730" height="450" alt="image" src="https://github.com/user-attachments/assets/3b83f7c7-3ba4-4c9b-aeb9-0eabca612a00" />

#### Создать route table. Добавить статический маршрут, направляющий весь исходящий трафик private сети в NAT-инстанс.

<img width="1332" height="109" alt="image" src="https://github.com/user-attachments/assets/1b0527fe-a59d-4df1-aa6e-25b55004c794" />

#### Создать в этой приватной подсети виртуалку с внутренним IP, подключиться к ней через виртуалку, созданную ранее, и убедиться, что есть доступ к интернету.

<img width="526" height="303" alt="image" src="https://github.com/user-attachments/assets/9d9fce77-d0a7-436a-9a0d-e6ae7745fe2b" />
