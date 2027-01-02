# Day 28 · S3 basics: buckets, objects, storage classes
**Saturday, 2 January 2027** · phase 2 · AWS Core · learn

## 📝 Learning log
**What I did:**
s3

## 🛠 Today's lab
- [x] Create a bucket, upload, list, download, delete with the CLI
- [x] Turn on versioning and recover an overwritten file
- [x] Sync a folder to S3

```bash
aws s3 mb s3://srinithish-day28-<random>
aws s3 cp notes.md s3://srinithish-day28-<random>/
aws s3 ls s3://srinithish-day28-<random>/
aws s3 sync ./day-28 s3://srinithish-day28-<random>/day-28
aws s3api put-bucket-versioning --bucket srinithish-day28-<random> --versioning-configuration Status=Enabled
aws s3api list-object-versions --bucket srinithish-day28-<random>
```


## 📚 Concepts
- [x] Bucket names are global; objects + keys; versioning
- [x] Storage classes: Standard, IA, Glacier

## 🎥 Learned from
*Be A Better Dev S3 (27 min)*
- [▶ AWS S3 Tutorial For Beginners](https://www.youtube.com/watch?v=tfU0JEZjcsg) — Be A Better Dev · 27:18 · 395K views
- 🗣 Tamil option: [▶ AWS S3 Full Tutorial for Beginners (Tamil) | Hands-On](https://www.youtube.com/watch?v=uMKiY9oQ87Y) — Simply Byte - Tamil · 15:17 · 28K views

---
[← Day 27](../day-27) · [all days](../README.md) · [Day 29 →](../day-29)
