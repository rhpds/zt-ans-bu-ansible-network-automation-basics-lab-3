#!/bin/bash

USER=rhel

su - $USER -c 'cat >/home/rhel/resource.yml << EOF
---
- name: configure SNMP
  hosts: cisco
  gather_facts: false
  tasks:
    - name: use snmp resource module
      cisco.ios.snmp_server:
        state: merged          
        config:            
          location: 'Durham'
          packet_size: 500
          communities:
            - acl_v4: acl_uq
              name: Durham-community
              rw: true
            - acl_v4: acl_uq
              name: ChapelHill-community
              rw: true

    - name: save running configuration to startup
      cisco.ios.config:
        save_when: modified

EOF
cat /home/rhel/resource.yml'
su - $USER -c 'ansible-navigator run /home/rhel/resource.yml --mode stdout'
