1.1 - Qu’est-ce que Packer ? 

Il s’agit d’un outil open source qui permet à ses utilisateurs d’automatiser la création d’images de machines à partir d’un fichier de configuration. Qui seront utilisables sur plusieurs supports. Il créé donc des images d’os prêts à l’emploi donc des images “golden” qui contiennent tout ce qui est nécessaire à la reproduction et l’utilisation rapide de l’image (l’os, les configurations, la sécurité, ...).  
Packer se place dans la partie IAC (Infrastructure as Code) du DevOps car il permet une automatisation de la gestion d’infrastructures. 
Il permet d’éviter qu’un utilisateur ait à configurer de nombreuses machines avec les mêmes configurations unes à unes à la main en ligne de commande grâce aux images qu’il créé le tout en garantissant que ce soit reproductible autant de fois que souhaité. 
 
1.2 - Le concept d’image immuable 

Une image immuable est une bonne pratique car la même image est utilisée comme base partout et donc permet que chaque machine ait un socle commun, mis à jour et qui ne va pas bouger. En cas de bugs on reprend la version précédente ou scan l’existante, patch le problème et on déploie la nouvelle version partout. 
Exemple :  
En infrastructure mutable -> 3 serveurs web identiques, un bug est présent mais il est corrigé uniquement sur les serveurs 1 et 2 et oublié sur le 3.  
Resultat -> Les serveurs ont donc des versions différentes dont une erreur sur le 3. 

En infrastructure immuable -> on reprend l’image pour corriger le bug, on la déploie sur tous les serveurs donc ils sont tous à jour. 
 
1.3 - Cas d’usage de Packer 

Standardiser une image de base pour toute une équipe de développeurs 

Oui, utiliser Packer car il permet de créer des images réutilisables et reproductibles pour plusieurs supports donc tout le monde aura la même 

Démarrer rapidement une VM de test et l’arrêter après utilisation 

Non, Packer n’est qu’en statique et ne peut donc pas faire ceci à l’instar par exemple de Vagrant 

Générer une AMI AWS prête à l’emploi pour un déploiement cloud 

Oui, Packer peut produire une instance AMI utilisable avec son builder 

Configurer dynamiquement une VM en cours d’exécution 

Non, Packer ne permet pas de faire de la configuration de manière dynamique mais uniquement statique 

Reproduire identiquement un environnement de CI/CD sur plusieurs OS 

Oui, utiliser un seul template pour en faire des images avec Packer permet de reproduire ces environnements à l’identique 



3.2 - Template à compléter documentation des choix
ligne 5  Source GitHub du plugin venant de https://developer.hashicorp.com/packer/integrations/hashicorp/virtualbox
source = "github.com/hashicorp/virtualbox" 

ligne 13  OS debian pour virtualbox
guest_os_type = "Debian_64"

lignes 15 et 16 URL et le checksum officiels de debian
iso_url = "https://cdimage.debian.org/cdimage/archive/12.0.0/amd64/iso-cd/debian-12.0.0-amd64-netinst.iso"
iso_checksum = "3b0e9718e3653435f20d8c2124de6d363a51a1fd7f911b9ca0c6db6b3d30d53e"

ligne 18 mot de passe définit dans vagrant
ssh_password = "vagrant"

ligne 29
 shutdown_command = "echo 'vagrant' | sudo -S shutdown -P now" # Commande  propre

ligne 33 
 sources = ["source.virtualbox-iso.debian12"] # Référence la source définie ci-dessus

ligne 37
 post-processor "vagrant-virtualbox" { # Génère le fichier .box pour Vagrant???


3.4 documentation des choix
packer init . -> Télécharge le plugin VirtualBox depuis GitHub par le lien, car est dans la partie integration

packer validate debian12.pkr.hcl   -> Vérifie template sans lancer VM

packer build debian12.pkr.hcl  -> Exécute build complet

----> Blocage sur la partie réseau à skip ou remplir soit même
----> Blocage sur la partie package : répondre oui ou non sur de l'analyse de package supplémentaires
----> Message installation terminée : faire continuer

Résultat : 
suppression de la VM et création de la box
==> virtualbox-iso.debian12: Gracefully halting virtual machine...
==> virtualbox-iso.debian12: Preparing to export machine...
==> virtualbox-iso.debian12: Deleting forwarded port mapping for the communicator (SSH, WinRM, etc) (host port 2224)
==> virtualbox-iso.debian12: Exporting virtual machine...
==> virtualbox-iso.debian12: Executing: export debian12-base --output output-debian12\debian12-base.ovf
==> virtualbox-iso.debian12: Cleaning up floppy disk...
==> virtualbox-iso.debian12: Deregistering and deleting VM...
==> virtualbox-iso.debian12: Running post-processor:  (type vagrant)
==> virtualbox-iso.debian12 (vagrant): Creating a dummy Vagrant box to ensure the host system can create one correctly
==> virtualbox-iso.debian12 (vagrant): Creating Vagrant box for 'virtualbox' provider
==> virtualbox-iso.debian12 (vagrant): Copying from artifact: output-debian12\debian12-base-disk001.vmdk
==> virtualbox-iso.debian12 (vagrant): Copying from artifact: output-debian12\debian12-base.ovf
==> virtualbox-iso.debian12 (vagrant): Renaming the OVF to box.ovf...
==> virtualbox-iso.debian12 (vagrant): Compressing: Vagrantfile
==> virtualbox-iso.debian12 (vagrant): Compressing: box.ovf
==> virtualbox-iso.debian12 (vagrant): Compressing: debian12-base-disk001.vmdk
==> virtualbox-iso.debian12 (vagrant): Compressing: metadata.json
Build 'virtualbox-iso.debian12' finished after 12 minutes 11 seconds.