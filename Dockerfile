FROM ubuntu:24.04

RUN apt-get update
RUN apt-get install -y openssh-server
RUN apt-get install -y stunnel4
RUN apt-get install -y openssl

COPY stunnel.conf /etc/stunnel/
COPY sshd.conf /etc/ssh/sshd_config.d/
COPY start.sh /start.sh

RUN useradd --create-home user
RUN passwd -d user

EXPOSE 443

CMD ["/start.sh"]
