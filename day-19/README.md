# Day 19 · IAM: users, groups and policies
**Friday, 1 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**What I did:**
What is IAM and Group ; policies and IAm User

**What broke (and how I fixed it):**
Chceking Myself with IAM User

**Commands I used:**
aws --version
aws configure

## 🛠 Today's lab
- [x] Create an **admin** IAM user (or IAM Identity Center user) with MFA — stop using root
- [x] Create a group `readonly` with ReadOnlyAccess
- [x] Write a custom policy that allows only `s3:ListAllMyBuckets`

```bash
{
  "Version": "2012-10-17",
  "Statement": [{
    "Effect": "Allow",
    "Action": "s3:ListAllMyBuckets",
    "Resource": "*"
  }]
}
```

## 💥 Broke it on purpose
- [x] Log in as the readonly user and try to create an S3 bucket — read the AccessDenied message.

## 📚 Concepts
- [x] User vs group vs policy; least privilege
- [x] Reading a JSON policy: Effect, Action, Resource

## 🎥 Learned from
*Be A Better Dev (22 min); Abhishek Day-2 IAM is the longer optional version*
- [▶ AWS IAM Core Concepts You NEED to Know](https://www.youtube.com/watch?v=_ZCTvmaPgao) — Be A Better Dev · 21:40 · 345K views
- 🗣 Tamil option: [▶ AWS IAM Tutorial for Beginners in Tamil | Users, Groups, Policies](https://www.youtube.com/watch?v=HfWO5sI3PcQ) — Simply Byte - Tamil · 31:44 · 14K views

---
[← Day 18](../day-18) · [all days](../README.md) · [Day 20 →](../day-20)
