packer {
 required_plugins {
 virtualbox = {
 version = ">= 1.0.0"
 source = "github.com/hashicorp/virtualbox" # Source GitHub du plugin venant de https://developer.hashicorp.com/packer/integrations/hashicorp/virtualbox
 }
 vagrant = {
 version = ">= 1.0.0"
 source = "github.com/hashicorp/vagrant" # Source GitHub du plugin venant de https://developer.hashicorp.com/packer/integrations/hashicorp/virtualbox
 }
 }
}
variable "vm_name" { default = "debian12-base" }
variable "output_dir" { default = "output-debian12" }
source "virtualbox-iso" "debian12" {
 vm_name = var.vm_name
 guest_os_type = "Debian_64" # OS debian pour virtualbox
 # ISO Debian 12 netinst (récupérer l’URL et le checksum officiels)
 iso_url = "https://cdimage.debian.org/cdimage/archive/12.0.0/amd64/iso-cd/debian-12.0.0-amd64-netinst.iso"
 iso_checksum = "3b0e9718e3653435f20d8c2124de6d363a51a1fd7f911b9ca0c6db6b3d30d53e"
 ssh_username = "vagrant"
 ssh_password = "vagrant"
 ssh_timeout = "30m"
 disk_size = 20480
 memory = 1024
 cpus = 2
 # Démarrage automatique via preseed
boot_command = [
  "<esc><wait>",
  "install <wait>",
  "<tab><wait>",
  " --- quiet ",
  "auto=true url=http://{{ .HTTPIP }}:{{ .HTTPPort }}/preseed.cfg ",
  "<enter><wait>"
]


 http_directory = "http"
 shutdown_command = "echo 'vagrant' | sudo -S shutdown -P now" # Commande  propre
 output_directory = var.output_dir
}
build {
 sources = ["source.virtualbox-iso.debian12"] # Référence la source définie ci-dessus
 provisioner "shell" {
 script = "scripts/setup.sh"
 }
 post-processor "vagrant" { # Génère le fichier .box pour Vagrant
 keep_input_artifact = false
 output = "${var.vm_name}.box"
 provider_override = "virtualbox"
 }
}
