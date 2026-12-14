# Packer-конфиг для создания образа Debian 11 с Docker в Yandex Cloud
# ВНИМАНИЕ: токен не коммитить в git!
# Запуск: YC_TOKEN=$(yc iam create-token) && packer build -var yc_token=$YC_TOKEN .
# Перед коммитом замените токен на "ххххх"

variable "yc_token" {
  type = string
}

source "yandex" "debian_docker" {
  disk_type           = "network-hdd"
  folder_id           = "b1gukuva87u82hnqbil3"
  image_description   = "my custom debian with docker"
  image_name          = "debian-11-docker"
  source_image_family = "debian-11"
  ssh_username        = "debian"
  subnet_id           = "ajc0hb7hngu8t0mp6jb9"
  token               = var.yc_token
  use_ipv4_nat        = true
  zone                = "ru-central1-e"
}

build {
  sources = ["source.yandex.debian_docker"]

  provisioner "shell" {
    inline = [
      "echo 'Installing Docker, htop, tmux'",
      "export DEBIAN_FRONTEND=noninteractive",
      "echo 'deb http://mirror.yandex.ru/debian bullseye main contrib non-free' | sudo tee /etc/apt/sources.list",
      "sudo apt-get update",
      "sudo apt-get install -y --fix-missing ca-certificates curl htop tmux",
      "curl -fsSL https://get.docker.com -o get-docker.sh",
      "sudo sh get-docker.sh",
      "echo 'Docker, htop, tmux installed'"
    ]
  }

}
