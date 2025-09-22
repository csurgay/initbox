FROM fedora:latest
USER root
RUN dnf install -y \
    systemd sshd firewalld openssh-server passwd python3 python3-dnf && \
    dnf clean all && \
    echo "root:passwd" | chpasswd
COPY sshd_config /etc/ssh/
RUN mkdir -p /var/run/sshd && \
    systemctl enable sshd
COPY ssh/authorized_keys /root/.ssh/authorized_keys
EXPOSE 22
CMD ["/usr/sbin/init"]

