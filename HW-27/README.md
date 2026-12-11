# Домашнее задание к занятию "Оркестрация группой Docker контейнеров на примере Docker Compose" - `Жихарева Полина`

---

### Задание 1


![Скрин к 1му заданию 1](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task1.0.png)


![Скрин к 1му заданию 2](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task1.1.png)

Docker Hub недоступен из РФ, поэтому отправка образа в публичный репозиторий не выполнена. Образ собран локально.

---

### Задание 2


![Скрин к 2му заданию 1](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task2.0.png)

Контейнер остановился, потому что docker attach подключает терминал к PID 1 контейнера (главный процесс — nginx). Нажатие Ctrl+C отправляет сигнал SIGINT (signal 2) этому процессу. Nginx обрабатывает сигнал корректно: завершает все worker-процессы и выходит с кодом 0. Поскольку PID 1 — это главный процесс контейнера, его завершение означает остановку всего контейнера Docker.

---

### Задание 3

![Скрин к 3му заданию 1](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.0.png)

![Скрин к 3му заданию 2](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.1.png)

![Скрин к 3му заданию 3](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.2.png)

![Скрин к 3му заданию 4](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.3.png)

![Скрин к 3му заданию 5](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.4.png)

![Скрин к 3му заданию 6](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task3.5.png)

Docker пробрасывает порт 8080 хостовой машины на порт 80 контейнера (80/tcp -> 127.0.0.1:8080). Но мы изменили конфиг nginx внутри контейнера, и теперь он слушает порт 81 вместо 80. Поэтому запросы на порт 8080 хоста перенаправляются на порт 80 контейнера, где nginx больше не слушает. В результате curl http://127.0.0.1:8080 возвращает ошибку "Connection refused".
Суть: Проброс портов в Docker настраивается при создании контейнера и не меняется динамически. Изменение конфига внутри контейнера (с 80 на 81) не влияет на правила проброса Docker.

---

### Задание 4

![Скрин к 4му заданию 1](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task4.0.png)

![Скрин к 4му заданию 2](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task4.1.png)

---

### Задание 5

При выполнении команды docker compose up -d Docker Compose автоматически выбрал файл compose.yaml (а не docker-compose.yaml), так как согласно документации Docker, файл compose.yaml имеет приоритет над docker-compose.yaml. Это новый стандарт именования файлов Compose (с версии Docker Compose v2).
В результате был запущен только сервис portainer из файла compose.yaml. Сервис registry из файла docker-compose.yaml не был запущен, так как этот файл игнорируется при наличии compose.yaml.

![Итоговый yaml-файл](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5/compose.yaml)

![Скрин к 5му заданию 1](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.0.png)

![Скрин к 5му заданию 2](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.1.png)

![Скрин к 5му заданию 3](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.2.png)

![Скрин к 5му заданию 4](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.3.png)

![Скрин к 5му заданию 5](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.4.png)

![Скрин к 5му заданию 6](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.5.png)

![Скрин к 5му заданию 7](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.6.png)

![Скрин к 5му заданию 8](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.7.png)

![Скрин к 5му заданию 9](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.8.png)

![Скрин к 5му заданию 10](https://github.com/polina-std-dvps/8-01-HW/blob/main/HW-27/task5.9.png)