# Выводы команд при выполнении работы

```console
stepan@excalibur  ~/packer_ansible_practice/packer_image   main  ssh-keygen -t ed25519 -f ./packer_key -N ""

Generating public/private ed25519 key pair.
Your identification has been saved in ./packer_key
Your public key has been saved in ./packer_key.pub
The key fingerprint is:
SHA256:KChbw5KgD417FCLs92ehc4oCdca9uU9EmZ9/YCgW3gk stepan@excalibur
The key's randomart image is:
+--[ED25519 256]--+
|                 |
|.        o       |
|+... .  E        |
|=*.o+ .+ = +     |
|BoB+. .+S * o    |
|.X....+o.. o .   |
|+ o  + =.   . .  |
| o  . B.     .   |
|  .. . ..        |
+----[SHA256]-----+
 stepan@excalibur  ~/packer_ansible_practice/packer_image   main  packer init .                                                      
packer validate .                                   
packer build .                                                                                 

The configuration is valid.
local-qemu-flask-build.qemu.ubuntu_flask: output will be in this color.

==> local-qemu-flask-build.qemu.ubuntu_flask: Retrieving ISO
==> local-qemu-flask-build.qemu.ubuntu_flask: Trying https://cloud-images.ubuntu.com/noble/20261215/noble-server-cloudimg-amd64.img
==> local-qemu-flask-build.qemu.ubuntu_flask: Trying https://cloud-images.ubuntu.com/noble/20261215/noble-server-cloudimg-amd64.img?checksum=sha256%3A8b30889c4dd7210ebb9a875fb57ea0a678064afcbeea2c73fc921352dacf8757
==> local-qemu-flask-build.qemu.ubuntu_flask: https://cloud-images.ubuntu.com/noble/20261215/noble-server-cloudimg-amd64.img?checksum=sha256%3A8b30889c4dd7210ebb9a875fb57ea0a678064afcbeea2c73fc921352dacf8757 => /home/stepan/.cache/packer/276461437711a852b96957051672e18204b2440a.iso
==> local-qemu-flask-build.qemu.ubuntu_flask: Creating CD disk...
==> local-qemu-flask-build.qemu.ubuntu_flask: xorriso 1.5.8.pl02 : RockRidge filesystem manipulator, libburnia project.
==> local-qemu-flask-build.qemu.ubuntu_flask: Drive current: -outdev 'stdio:/tmp/packer1781423725.iso'
==> local-qemu-flask-build.qemu.ubuntu_flask: Media current: stdio file, overwriteable
==> local-qemu-flask-build.qemu.ubuntu_flask: Media status : is blank
==> local-qemu-flask-build.qemu.ubuntu_flask: Media summary: 0 sessions, 0 data blocks, 0 data,  104g free
==> local-qemu-flask-build.qemu.ubuntu_flask: xorriso : WARNING : -volid text does not comply to ISO 9660 / ECMA 119 rules
==> local-qemu-flask-build.qemu.ubuntu_flask: Added to ISO image: directory '/'='/tmp/packer_to_cdrom3851547355'
==> local-qemu-flask-build.qemu.ubuntu_flask: xorriso : UPDATE :       2 files added in 1 seconds
==> local-qemu-flask-build.qemu.ubuntu_flask: xorriso : UPDATE :       2 files added in 1 seconds
==> local-qemu-flask-build.qemu.ubuntu_flask: ISO image produced: 185 sectors
==> local-qemu-flask-build.qemu.ubuntu_flask: Written to medium : 185 sectors at LBA 0
==> local-qemu-flask-build.qemu.ubuntu_flask: Writing to 'stdio:/tmp/packer1781423725.iso' completed successfully.
==> local-qemu-flask-build.qemu.ubuntu_flask: Done copying paths from CD_dirs
==> local-qemu-flask-build.qemu.ubuntu_flask: Copying hard drive...
==> local-qemu-flask-build.qemu.ubuntu_flask: Resizing hard drive...
==> local-qemu-flask-build.qemu.ubuntu_flask: Found port for communicator (SSH, WinRM, etc): 2462.
==> local-qemu-flask-build.qemu.ubuntu_flask: Using existing SSH private key
==> local-qemu-flask-build.qemu.ubuntu_flask: Looking for available port between 5900 and 6000 on 127.0.0.1
==> local-qemu-flask-build.qemu.ubuntu_flask: Starting VM, booting disk image
==> local-qemu-flask-build.qemu.ubuntu_flask: The VM will be run headless, without a GUI. If you want to
==> local-qemu-flask-build.qemu.ubuntu_flask: view the screen of the VM, connect via VNC without a password to
==> local-qemu-flask-build.qemu.ubuntu_flask: vnc://127.0.0.1:5997
==> local-qemu-flask-build.qemu.ubuntu_flask: Waiting 10s for boot...
==> local-qemu-flask-build.qemu.ubuntu_flask: Connecting to VM via VNC (127.0.0.1:5997)
==> local-qemu-flask-build.qemu.ubuntu_flask: Typing the boot commands over VNC...
==> local-qemu-flask-build.qemu.ubuntu_flask: Not using a NetBridge -- skipping StepWaitGuestAddress
==> local-qemu-flask-build.qemu.ubuntu_flask: Using SSH communicator to connect: 127.0.0.1
==> local-qemu-flask-build.qemu.ubuntu_flask: Waiting for SSH to become available...
==> local-qemu-flask-build.qemu.ubuntu_flask: Connected to SSH!
==> local-qemu-flask-build.qemu.ubuntu_flask: Provisioning with Ansible...
==> local-qemu-flask-build.qemu.ubuntu_flask: Setting up proxy adapter for Ansible....
==> local-qemu-flask-build.qemu.ubuntu_flask: Executing Ansible: ansible-playbook -e packer_build_name="ubuntu_flask" -e packer_builder_type=qemu -e packer_http_addr=10.0.2.2:0 --ssh-extra-args '-o IdentitiesOnly=yes' --scp-extra-args '-O' -e ansible_ssh_private_key_file=/tmp/ansible-key1539804152 -i /tmp/packer-provisioner-ansible2304975191 /home/stepan/packer_ansible_practice/packer_image/playbook.yml
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: PLAY [Настройка сервера] *******************************************************
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Gathering Facts] *********************************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: [WARNING]: Host 'default' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
==> local-qemu-flask-build.qemu.ubuntu_flask: ok: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Ожидание завершения инициализации cloud-init] ****************************
==> local-qemu-flask-build.qemu.ubuntu_flask: ok: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Обновление apt и установка пакетов] **************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Создание директории приложения] ******************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Копирование кода Flask и списка зависимостей] ****************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Установка зависимостей Python в виртуальное окружение] *******************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Настройка владельца для venv] ********************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Копирование systemd-службы] **********************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Включение службы Flask в автозагрузку] ***********************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Настройка конфигурации Nginx] ********************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Активация сайта Nginx и отключение дефолтного] ***************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Удаление стандартного конфига Nginx] *************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Проверка конфигурации Nginx] *********************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: ok: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Включение Nginx в автозагрузку] ******************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: ok: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: TASK [Очистка состояния cloud-init перед созданием образа] *********************
==> local-qemu-flask-build.qemu.ubuntu_flask: changed: [default]
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: PLAY RECAP *********************************************************************
==> local-qemu-flask-build.qemu.ubuntu_flask: default                    : ok=15   changed=11   unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
==> local-qemu-flask-build.qemu.ubuntu_flask:
==> local-qemu-flask-build.qemu.ubuntu_flask: Gracefully halting virtual machine...
==> local-qemu-flask-build.qemu.ubuntu_flask: Converting hard drive...
Build 'local-qemu-flask-build.qemu.ubuntu_flask' finished after 1 minute 58 seconds.

==> Wait completed after 1 minute 58 seconds

==> Builds finished. The artifacts of successful builds are:
--> local-qemu-flask-build.qemu.ubuntu_flask: VM files in directory: output-ubuntu_flask
```

```console
stepan@excalibur  ~/packer_ansible_practice/ansible_deploy   main  ansible-playbook deploy.yml

[WARNING]: No inventory was parsed, only implicit localhost is available
[WARNING]: provided hosts list is empty, only localhost is available. Note that the implicit localhost does not match 'all'

PLAY [Запуск локальной ВМ из образа Packer в QEMU/KVM] ****************************************************************************************

TASK [Создание директории для файлов запущенной ВМ] *******************************************************************************************
ok: [localhost]

TASK [Проверка, запущена ли уже ВМ] ***********************************************************************************************************
ok: [localhost]

TASK [Копирование рабочего диска ВМ из образа Packer (если не создан)] ************************************************************************
ok: [localhost]

TASK [Запуск ВМ в фоновом режиме через QEMU/KVM] **********************************************************************************************
skipping: [localhost]

TASK [Вывод информации о локальном доступе] ***************************************************************************************************
ok: [localhost] => {
    "msg": "ВМ 'flask-app-local' запущена. HTTP: http://127.0.0.1:8080, SSH: localhost:2222"
}

TASK [Ожидание полной загрузки SSH-демона на ВМ] **********************************************************************************************
ok: [localhost]

TASK [Добавление локальной ВМ в динамический inventory] ***************************************************************************************
[WARNING]: A duplicate localhost-like entry was found (127.0.0.1). First found localhost was localhost
changed: [localhost]

PLAY [Запуск служб и проверка HTTP на локальной ВМ] *******************************************************************************************

TASK [Gathering Facts] ************************************************************************************************************************
[WARNING]: Host '127.0.0.1' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python int.
ok: [127.0.0.1]

TASK [Включение автозапуска и запуск службы Flask] ********************************************************************************************
ok: [127.0.0.1]

TASK [Включение автозапуска и запуск службы Nginx] ********************************************************************************************
ok: [127.0.0.1]

TASK [Проверка доступности приложения по HTTP (с хоста через проброс порта)] ******************************************************************
ok: [127.0.0.1 -> localhost]

TASK [Вывод ответа от Flask-приложения] *******************************************************************************************************
ok: [127.0.0.1] => {
    "msg": "Проверка успешна! Ответ сервера: hello from flask server"
}

PLAY RECAP ************************************************************************************************************************************
127.0.0.1                  : ok=5    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
localhost                  : ok=6    changed=1    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0   
```
