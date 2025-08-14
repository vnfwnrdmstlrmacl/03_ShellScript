#!/bin/bash


cd /root/bin
cat <<'EOF' > $1
#!/bin/bash



EOF

chmod +x /root/bin/*.sh