# Day 29 · S3 permissions + static website hosting
**Saturday, 2 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**What I did:**
hosting static website in that

## 🛠 Today's lab
- [x] Host your Day 23 HTML page as an S3 static website
- [x] Add a lifecycle rule: delete objects in `tmp/` after 1 day
- [x] Then turn public access back off

```bash
aws s3 website s3://<bucket>/ --index-document index.html
# bucket policy (public read, only for this lab):
{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":"*",
 "Action":"s3:GetObject","Resource":"arn:aws:s3:::<bucket>/*"}]}
```

## 💥 Broke it on purpose
- [x] Leave Block Public Access on and try the website URL — read the 403, then fix it.

## 📚 Concepts
- [x] Block Public Access; bucket policies
- [x] Lifecycle rules move or delete old objects automatically

## 🎥 Learned from
*the 5-minute hosting video + first 25 min of Abhishek Day-9*
- [▶ How to host a static website on AWS S3 in 5 minutes](https://www.youtube.com/watch?v=-l83oqcaTHg) — AWS Made Easy · 5:08 · 206K views
- [▶ Day-9 | AWS S3 Buckets Deep Dive | 2 Demo Projects with Code](https://www.youtube.com/watch?v=DiWWPo2Qoso) — Abhishek.Veeramalla · 1:02:59 · 322K views
- 🗣 Tamil option: [▶ S3 Static Website Hosting Explained in Tamil](https://www.youtube.com/watch?v=MJMusN5WrGE) — Simply Byte - Tamil · 6:14 · 13K views

---
[← Day 28](../day-28) · [all days](../README.md) · [Day 30 →](../day-30)
