# Day 23 · Lab: host a website on EC2
**Saturday, 2 January 2027** · phase 2 · AWS Core · lab

## 📝 Learning log
**What I did:**
installing jenskins

## 🛠 Today's lab
- [ ] Write a small HTML resume page
- [x] Launch EC2 with user data that serves it with nginx
- [x] Open it from your phone using the public IP
- [x] Make an AMI, then terminate everything and delete the AMI + snapshot

```bash
aws ec2 run-instances --image-id <UBUNTU_AMI_ID> --instance-type t3.micro \
  --key-name day23 --security-group-ids <SG_ID> \
  --user-data file://user-data.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=day23-web}]'
aws ec2 terminate-instances --instance-ids <ID>
```


## 📚 Concepts
- [x] Put Days 18-22 together into one working website

## 🎥 Learned from
*Abhishek Day-3, first 30 min*
- [▶ Day-3 | EC2 Deep Dive | Deploy Jenkins on AWS](https://www.youtube.com/watch?v=Dc0t4LDOySY) — Abhishek.Veeramalla · 42:15 · 464K views

---
[← Day 22](../day-22) · [all days](../README.md) · [Day 24 →](../day-24)
