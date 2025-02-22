# -i for inventory file
# -m for module
# -a for arguments

# install ssh
sudo apt update && sudo apt install openssh-server -y

# manual ping to servers
ansible all --key-file ~/.ssh/ansible -i inventory -m ping

# list all hosts
ansible all --list-hosts

# get all information of all hosts
ansible all -m gather_facts

# get information of one host
ansible all -m gather_facts --limit root@14.225.207.211

# if all servers have same password
ansible all -m apt -a update_cache=true --become --ask-become-pass

# install a package
ansible all -m apt -a name=vim-nox --become --ask-become-pass

# search a apt package
apt search vim-nox

# update a package
ansible all -m apt -a "name=containerd state=latest" --become --ask-become-pass

# update all packages
ansible all -m apt -a "upgrade=dist" --become --ask-become-pass

# run a manifest file
ansible-playbook --ask-become-pass install_apache.yml

# list tags of a playbook
ansible-playbook --list-tags install_apache.yml

# run a specific tag
ansible-playbook tags hola --ask-become-pass install_apache.yml

# run many tags
ansible-playbook tags "hola,halo" --ask-become-pass install_apache.yml

# get list users in system
cat /etc/passwd
tail /etc/passwd

# copy config ssh
sudo cp /etc/ssh/sshd_config sshd_config_ubuntu.j2

# create a user
sudo useradd --system --group --home /home/semaphore semaphore

# install mariadb
sudo apt install mariadb-server

# add secure for db
sudo mysql_secure_installation

# create a user and grant permission for that user
grant all privileges on semaphore_db.* to semaphore_user@localhost IDENTIFIED BY '111';
flush privileges;