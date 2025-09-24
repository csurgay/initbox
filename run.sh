for i in {1..3}; do podman run --name initbox$i --hostname initbox$i -d --privileged -v /sys/fs/cgroup:/sys/fs/cgroup:ro -p 222$i:22 -p 808$i:80 initbox; done

