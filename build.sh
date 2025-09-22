cat ~/.ssh/*.pub > ./ssh/authorized_keys
cp ssh_config /etc/ssh/
podman build -t initbox .

