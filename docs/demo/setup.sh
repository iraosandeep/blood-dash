# Invents processes, ports, git repositories and a growing log.
set -e
H=/home/dev; F=/opt/fake; mkdir -p $F $H/code
export HOME=$H; git config --global user.name Dev; git config --global user.email dev@example.com; git config --global init.defaultBranch main
repo() { # NAME BRANCH AHEAD CHANGED NEW
  git init -q --bare $F/$1.git; cd $H/code; git init -q $1; cd $1; for i in 1 2 3 4; do echo $i > file$i; done
  git add .; git commit -qm start; git checkout -qB $2; git remote add origin $F/$1.git; git push -qu origin $2
  for i in $(seq 1 $3); do git commit -q --allow-empty -m "c$i"; done
  for i in $(seq 1 $4); do echo x >> file$i; done; for i in $(seq 1 $5); do echo x > new$i; done
}
repo shop fix/tax-rounding 2 3 1; repo search main 0 0 0; repo mobile-app feature/dark-mode 1 4 2; repo docs-site main 0 1 0; repo billing postgres-17 3 0 0; repo maps main 0 0 0
cat > $F/ps <<'P'
#!/bin/bash
r() { echo "$((RANDOM % $1 + $2)).$((RANDOM % 10))"; }
rows="4120 $(r 30 55) 1240000 rust-analyzer
2204 $(r 14 28) 812000 node
1180 $(r 8 12) 1980000 firefox
3310 $(r 5 7) 455000 postgres
1022 $(r 3 5) 220000 ghostty
2290 $(r 3 3) 398000 vite
1544 $(r 2 2) 640000 zed
3402 $(r 2 1) 96000 redis-server
2875 0.9 310000 claude
2931 0.7 288000 codex
3555 0.4 74000 nginx
1201 0.2 51000 pipewire
988 0.1 38000 sshd
1 0.0 14000 systemd"
echo "$rows" | while read -r pid cpu mem name; do case "$*" in *args=*) echo "$pid $name" ;; *) echo "$pid 1 01:20:00 $cpu $mem $name" ;; esac; done
P
cat > $F/ss <<'P'
#!/bin/sh
row() { echo "LISTEN 0 511 $1 0.0.0.0:* users:((\"$2\",pid=$3,fd=9))"; }
row 0.0.0.0:22 sshd 988; row 0.0.0.0:80 nginx 3555; row 127.0.0.1:3000 node 2204; row 127.0.0.1:5173 vite 2290; row 127.0.0.1:5432 postgres 3310; row 127.0.0.1:6379 redis-server 3402
P
chmod +x $F/ps $F/ss
L=$H/shop.log; for i in 1 2 3 4 5 6; do echo "12:04:0$i GET /cart 200 $((i * 7))ms" >> $L; done
cat > $F/log.sh <<'P'
i=10; while true; do sleep 0.9; i=$((i + 1)); case $((i % 7)) in
  3) m="WARN  slow query on orders: 812ms" ;; 6) m="ERROR payment provider timed out, will retry" ;; 0) m="POST /checkout 201 64ms" ;; *) m="GET /products/$((i * 13)) 200 $((i % 9 + 11))ms" ;; esac
  echo "12:04:$i $m" >> /home/dev/shop.log; [ $i -lt 59 ] || i=10; done
P
nohup bash $F/log.sh >/dev/null 2>&1 &
