#!/bin/sh
userdel ubuntu
useradd -M -s /bin/zsh -d /home/$MY_USER -u $MY_UID $MY_USER
usermod -a -G sudo $MY_USER
/usr/sbin/sshd -D
