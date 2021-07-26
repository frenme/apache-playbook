The same Apache setup as apache-scripts, as an Ansible role called webserver. The playbook targets a host group named web, installs Apache, writes a small home page and turns off the default site.

    ansible-playbook -i inventory playbook.yml

scripts has two helpers, run.sh and smoke.sh.
