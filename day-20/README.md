# Day 20 · IAM roles + the AWS CLI
**Friday, 1 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**Commands I used:**
```bash
{
    "UserId": "AIDA2SRACFRASSRKPCE4G",
    "Account": "726990466113",
    "Arn": "arn:aws:iam::726990466113:user/nithish-admin"
}
aws iam list-users --output table
``` Arn              |  arn:aws:iam::726990466113:user/nithish-admin  ||
||  CreateDate       |  2026-12-25T08:08:51+00:00                     ||
||  PasswordLastUsed |  2027-01-01T10:22:45+00:00                     ||
||  Path             |  /                                             ||
||  UserId           |  AIDA2SRACFRASSRKPCE4G                         ||
||  UserName         |  nithish-admin         
aws ec2 describe-regions --query "Regions[].RegionName" --output text
```

## 🛠 Today's lab
- [x] Install AWS CLI v2 in Ubuntu
- [x] Configure it for your admin user
- [x] Run 5 read-only commands

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip && sudo ./aws/install && aws --version
aws configure          # region: ap-south-1, output: json
aws sts get-caller-identity
aws iam list-users --output table
aws ec2 describe-regions --query "Regions[].RegionName" --output text
```

## 💥 Broke it on purpose
- [x] Run `aws s3 ls --profile nope` — read the error. Then run `git status` and make sure no keys are in your repo.

## 📚 Concepts
- [x] Roles give temporary permissions to services (e.g. EC2 → S3)
- [x] Access keys: never commit them, rotate them, prefer SSO

## 🎥 Learned from
*both videos (11 min); Abhishek Day-10 CLI deep dive is optional*
- [▶ AWS IAM Roles](https://www.youtube.com/watch?v=miij_0HkBws) — Amazon Web Services · 4:27 · 34K views
- [▶ How to Install and Configure AWS CLI | Setup IAM User to run CLI](https://www.youtube.com/watch?v=vZXpmgAs91s) — AWS Made Easy · 6:59 · 43K views

---
[← Day 19](../day-19) · [all days](../README.md) · [Day 21 →](../day-21)
