# manual ping to servers
# -i for inventory file
# -m for module
ansible all --key-file ~/.ssh/ansible -i inventory -m ping

# list all hosts
ansible all --list-hosts

# get all information of all hosts
ansible all -m gather_facts

# get information of one host
ansible all -m gather_facts --limit root@14.225.207.211
