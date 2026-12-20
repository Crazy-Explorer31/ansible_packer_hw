# Практическая работа №13: Сборка образа с Packer и запуск приложения через Ansible

Образ собирается под QEMU/KVM и ВМ запускается локально

Сборка образа
```bash
cd packer_image
ssh-keygen -t ed25519 -f ./packer_key -N ""
packer init .
packer validate .
packaer build .
```

Запуск ВМ из собранного образа с проверкой flask-приложения
```bash
cd ansible_deploy
ansible-playbook deploy.yml
```

Проверка работы сервера из хоста
```bash
curl http://localhost:8080
ssh -i packer_image/packer_key -p 2222 ubuntu@127.0.0.1 "curl http://localhost:80"

ssh -i packer_image/packer_key -p 2222 ubuntu@127.0.0.1 "sudo reboot"
sleep 20

curl http://localhost:8080
```

Демонстрация

<video src="./demo.mp4" controls width="75%">Видео не поддерживается. <a href="./demo.mp4">Открыть demo.mp4</a></video>
