# Day 21 · EC2 fundamentals: launch, connect, terminate
**Friday, 1 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**What I did:**
elastic cloud computing

**What broke (and how I fixed it):**
launching the windows virtual machine

**What I learned:**
ec2 instances

## 🛠 Today's lab
- [x] Launch a t3.micro (or t2.micro) Ubuntu instance
- [x] SSH in with your key pair
- [x] Look around with Phase 1 commands, then **terminate** it

```bash
chmod 400 ~/keys/day21.pem
ssh -i ~/keys/day21.pem ubuntu@<PUBLIC_IP>
# on the instance:
uname -a; df -h; free -h; curl -s http://169.254.169.254/latest/meta-data/instance-type
# from your laptop:
aws ec2 describe-instances --query "Reservations[].Instances[].[InstanceId,State.Name,PublicIpAddress]" --output table
```

## 💥 Broke it on purpose
- [x] Remove port 22 from the security group and try to SSH — see the timeout, put it back.

## 📚 Concepts
- [x] AMI, instance type, key pair, security group, EBS
- [x] Stop vs terminate; why free-tier instance types matter

## 🎥 Learned from
*Tiny Technical (13 min) + Simplilearn (22 min)*
- [▶ Amazon/AWS EC2 Basics | Create an EC2 Instance](https://www.youtube.com/watch?v=YH_DVenJHII) — Tiny Technical Tutorials · 12:31 · 77K views
- [▶ AWS EC2 Tutorial For Beginners | What Is AWS EC2?](https://www.youtube.com/watch?v=8TlukLu11Yo) — Simplilearn · 22:17 · 624K views
- 🗣 Tamil option: [▶ AWS in half hour | Learn EC2 Basics in Tamil](https://www.youtube.com/watch?v=WnvgvhYbvL4) — JVL code · 34:22 · 154K views

---
[← Day 20](../day-20) · [all days](../README.md) · [Day 22 →](../day-22)
