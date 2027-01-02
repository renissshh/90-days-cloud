# Day 22 · EC2 user data + EBS volumes
**Saturday, 2 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**What I did:**
user data ; and ebs

**What I learned:**
allocating n1gb to the instances from powershell

**Commands I used:**
```bash
$d = "D:\Folder 1\90-days-cloud\day-22"; New-Item -ItemType Directory -Force $d | Out-Null
$t = @'
#!/bin/bash
apt-get update -y
apt-get install -y apache2 docker.io
systemctl enable --now apache2 docker
usermod -aG docker ubuntu
echo "<h1>Hello, I am Nithish</h1><p>Apache and Docker installed by user data</p>" > /var/www/html/index.html
'@
[IO.File]::WriteAllText("$d\user-data.sh", $t.Replace("`r`n","`n") + "`n")
Get-Content "$d\user-data.sh"
```

## 🛠 Today's lab
- [x] Launch an instance with user data that installs nginx and writes your name on the page
- [x] Attach a 1 GB EBS volume, format and mount it
- [x] Snapshot it, then delete instance + volume + snapshot

```bash
#!/bin/bash
# user data
apt update -y && apt install -y nginx
echo "<h1>Hello from $(hostname) — SriNithish</h1>" > /var/www/html/index.html
systemctl enable --now nginx

# on the instance, after attaching the volume:
lsblk
sudo mkfs -t ext4 /dev/nvme1n1
sudo mkdir /data && sudo mount /dev/nvme1n1 /data && df -h /data
```


## 📚 Concepts
- [x] User data runs a script on first boot
- [x] EBS volume types, snapshots, attach/mount

## 🎥 Learned from
*user data video (14 min) + first 20 min of the EBS guide*
- [▶ AWS User Data Tutorial - Step by Step](https://www.youtube.com/watch?v=uxTi1iUu5gc) — Rahul Wagh · 13:51 · 27K views
- [▶ Ultimate AWS EBS Volume Guide: From Zero to Hero](https://www.youtube.com/watch?v=WO5OqXVsxtw) — Rahul Wagh · 34:12 · 30K views
- 🗣 Tamil option: [▶ What is EBS? EBS Types, Snapshots, Encryption | AWS in Tamil](https://www.youtube.com/watch?v=NEvXs0WKIc0) — Tech with Hema · 16:57 · 4K views

---
[← Day 21](../day-21) · [all days](../README.md) · [Day 23 →](../day-23)
