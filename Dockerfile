
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \ 
    apt-get install -y ansible openssh-client sshpass && \ 
    apt-get clean

WORKDIR /root

COPY inventory /etc/ansible/hosts
COPY playbook.yml /root/playbook.yml

CMD ["sleep", "infinity"]
