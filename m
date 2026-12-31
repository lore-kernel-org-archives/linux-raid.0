Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686980;
	b=2bMexWj4/Ssa4mJCgiACwt60OG1fYOpv3Ur+VO+TJkCS9OycL9xpoa0Eq5dxkGVjfwmj
	 vfqh2JoUKmjNWQ5oOE/L2fZc6IS1wb0dv4UR5H7YHKBaUqJ2vgBz4uuJh7rJcTQ0UpETQ
	 QWLbuTcgiJkKJHOQwfH8kz251hdFUHWeUX0LQV7fwBZdLtaZbz0O80A1eN7O7+iwy2aKF
	 VWXbev3M/Tp0aZcNM82TEtitN6U8G029iC2YG0yjf9PrCnyzvci0YpB2LhupEAJIwJUog
	 YvYZFXM81srAgu+9+reXHbqLF3R9J5qFxg0MDjyXHdvieRRfM6XqeR1VUCbkCUc7QmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686980;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ULvEtl/mOVerqv1z64mLU+EbCmqTbx4gUy8HDgufDlc=;
	b=vkO8afmAG3mCd+/XxXYmsiX9o2HAg6E4I+WFyLa6BJbZoKPXB3+MD1E7uSQM+JTk3Rph
	 Y433O3DaYzfQY5pnICzmI8TDVi6vLzyaBxnmORXVv1Y1VG+8obEnldlENXWai8goCLmgi
	 gZNusZbAuDukUUFjTMGpuoHwf6Tn3Xj+Vf6P5RyLj9no8iE2dMvjC1NpI3zy+vf5PTA8u
	 yXFc8ihpUhvSw1qKnBmwPdYf1GSAuocRrdBCiFmy9G2LQ2asiwZlxnMl+tjt4vgNxIDoX
	 0sDR2mMAilD7uszl0V7sJrWwYlM3NiaFgMQ8cK3KKl5NodrG8uKs1TvSUeJ7NDPSpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=smJ9LUm1;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B76606A31F;
	Thu, 31 Dec 2026 03:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=smJ9LUm1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798686975; bh=ULvEtl/mOVerqv1z64mLU+EbCmqTbx4gUy8HDgufDlc=;
	h=From:To:Cc:Subject:Date;
	b=smJ9LUm1QcT8e1+aeESNpV6tApTwz1TMsftrq8suowW127LWJZyF2FpxDN+6exntl
	 CgLvs85wIuhz1ExXM9XiEDQgD2ieLJOLxXR27GOCV05gLaEqNozrHcVd4WH9HCkJJM
	 NJ1I+q3wj6IkHBIEp2IL+Yu74gL90wWiNw6+b4UE=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 40CBE6D2; Thu, 31 Dec 2026 11:16:12 +0800
X-QQ-mid: xmsmtpt1798686972tob2n63d5
Message-ID: <tencent_DF373581E1668BC14C3CBA634AABB260C80A@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+qwyMWOja2O2MGwbgnJY36bknYzAwasZm/AKmqWLfhcJl+QCMbf
	 zSpoj8fEBv7AoNxgaT9F6ud9QZGb9g0RijH5IbMWFphrG3WGK1Nph4vqpJqPN7GLhyoWXHVrWCuS
	 4ZWns0+iWdZ2VZzWmVZ+Xtr6iKP8WSKjlHPBpr4EEcjxl2UUv157McDORGJeqSSGEAnrIbaDT2XX
	 2M+3m2a1GyvaUuAeAanfgKcrBOui/cptl/b+vwmHnIgckQk+MZ/p8Klqv+0WPZwqqxmBG9fpF8Kf
	 aZ1A+j5BfChOZtSOQY2XXfDGjV4ECL5Ta4H861nK0Bd3QVR1iAKnzwRy4pAe9XnXvxGGGBlLN1WK
	 WFNnHXzR+6PcFrVuw4K/dYScre+JnamXpUJhQdf7RVIhL6ukNi/TMteldPx8UA6H7hFcObCPgcAx
	 KWnLqf+INE1xpw7ezuvopldvvIlqNEjkYZoT30d+DVScGJWZeXLG08N/BIEb7fy7EUDCxm0HJyVL
	 oez/or4FvDvDPGCHfPfNIQ8KXzKgBGdc+RVZL89vN4QwopBHYO1a+Jm9qoDxbr1fpZ3J/ZH843bp
	 k2PjFvUjg+6N3aGLUcqVDMMLA2yAP0102450YSrKQ0SW2kEKDE5UDGapaL54ePZ8egjvkrbkroUs
	 L4hNylfDGWOwUJF3nINkRoG0p7OL3g6DLR1DpfY6j+i7dLu/QpM1eASCS3MJvvpks9u5xKmxs0Fr
	 Q/hNBXi4+nIidAm6WGoxHizkjRa9MHS48BrOFWo9vLjYJf7eEmmbgxdQEZXxRQuCgRxYrDFDBijp
	 fr8sjxNHy+sNON46z8ydcG8bWDn6jrbIO0kfd6yALmy650nxJKwt46fQBWCD9+ZT0Ocoe+IxHKLD
	 Tf+VlfJ7cqYeADr+hRwIkL0Y84jTd+WGrM19uA+cWFwT9UqPKKVy2mdiCjJVExIawLPwnLa6fXnJ
	 RssriwSrUHQJJoLeqG4dTC0IE6XpRh3m3SXuFKJULGGbFRjt3E8G4RriTDsVAmGo+ctx80j2c8Ff
	 d4ktIaodQXSHnVpb8p/TGmzpspTFi/YNdiKDER4qPSpOO/X13n
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Shuai Liu <847807867@qq.com>
To: linux-raid@vger.kernel.org
Cc: song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	nixiao@fygo.io,
	neil@brown.name,
	greg@kroah.com,
	akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org,
	syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
Subject: [PATCH v2] md: only compare against a reference rdev with a loaded superblock
Date: Thu, 31 Dec 2026 11:16:12 +0800
X-OQ-MSGID: <20261231031612.1443819-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

new_dev_store() and md_add_new_disk() (in the !mddev->raid_disks path)
pick the first entry of mddev->disks as the reference device for the
load_super() comparison without checking that its superblock has been
loaded.

A device added with ADD_NEW_DISK on a not-yet-started 0.90 array is
imported by md_import_device(dev, -1, 0), which skips superblock
loading and leaves rdev->sb_page uninitialized (it is allocated with
alloc_page(GFP_KERNEL)).  Since bind_rdev_to_array() prepends devices
to mddev->disks, such a device ends up at the head of the list, and a
subsequent write to md/new_dev makes super_90_load() read the
uninitialized superblock of the reference device:

  BUG: KMSAN: uninit-value in super_90_load
   super_90_load+0x1c0c/0x2300
   new_dev_store+0x967/0xd90
  Uninit was created at:
   md_import_device+0x2f8/0xf00
   md_add_new_disk+0x882/0x26b0

Fix by choosing the first rdev with sb_loaded set as the reference
device, and skipping the load_super() comparison when no such device
exists (which behaves the same as when the array is empty).

The refdev selection relies on a nonzero sb_loaded meaning that sb_page
holds initialized content.  sync_sbs() breaks this for a not-yet-loaded
spare on a non-degraded array: the first md_update_sb() bumps
mddev->events to 1 and the spare matches "rdev->sb_events + 1 ==
mddev->events" (nospares && raid_disk < 0), so the skip branch marks it
sb_loaded = 2 without calling sync_super(), leaving sb_page
uninitialized.  An unloaded spare has no superblock on disk to be up to
date, so only take the skip branch when the superblock has actually
been loaded, and let sync_super() populate the page otherwise
(super_90_sync() zeroes the in-memory image before filling it).

Fixes: 6d7ff7380b2e ("[PATCH] md: support adding new devices to md arrays via sysfs")
Reported-by: syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d79e961d58a0236e3d78
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
---

Changes in v2:
  - Fix sync_sbs() marking an unloaded spare as sb_loaded=2 on a
    non-degraded array, which broke the invariant relied upon by the
    new refdev selection and left sb_page uninitialized (Sashiko)
  - Add the "[PATCH]" prefix to the Fixes trailer to match the cited
    commit's subject, as requested by checkpatch (Sashiko)
  - Add Cc: stable tag so the fix gets backported to older kernels
    (Greg KH's patch-bot)

 drivers/md/md.c | 49 +++++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..ac5b841c6c2c 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1035,6 +1035,17 @@ static struct md_rdev *find_rdev(struct mddev *mddev, dev_t dev)
 	return NULL;
 }
 
+static struct md_rdev *find_sb_loaded_rdev(struct mddev *mddev)
+{
+	struct md_rdev *rdev;
+
+	rdev_for_each(rdev, mddev)
+		if (rdev->sb_loaded)
+			return rdev;
+
+	return NULL;
+}
+
 struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev)
 {
 	struct md_rdev *rdev;
@@ -2847,10 +2858,11 @@ static void sync_sbs(struct mddev *mddev, int nospares)
 	 */
 	struct md_rdev *rdev;
 	rdev_for_each(rdev, mddev) {
-		if (rdev->sb_events == mddev->events ||
-		    (nospares &&
-		     rdev->raid_disk < 0 &&
-		     rdev->sb_events+1 == mddev->events)) {
+		if (rdev->sb_loaded &&
+		    (rdev->sb_events == mddev->events ||
+		     (nospares &&
+		      rdev->raid_disk < 0 &&
+		      rdev->sb_events+1 == mddev->events))) {
 			/* Don't update this superblock */
 			rdev->sb_loaded = 2;
 		} else {
@@ -5007,14 +5019,16 @@ new_dev_store(struct mddev *mddev, const char *buf, size_t len)
 	if (mddev->persistent) {
 		rdev = md_import_device(dev, mddev->major_version,
 					mddev->minor_version);
-		if (!IS_ERR(rdev) && !list_empty(&mddev->disks)) {
-			struct md_rdev *rdev0
-				= list_entry(mddev->disks.next,
-					     struct md_rdev, same_set);
-			err = super_types[mddev->major_version]
-				.load_super(rdev, rdev0, mddev->minor_version);
-			if (err < 0)
-				goto out;
+		if (!IS_ERR(rdev)) {
+			struct md_rdev *rdev0 = find_sb_loaded_rdev(mddev);
+
+			if (rdev0) {
+				err = super_types[mddev->major_version]
+					.load_super(rdev, rdev0,
+						    mddev->minor_version);
+				if (err < 0)
+					goto out;
+			}
 		}
 	} else if (mddev->external)
 		rdev = md_import_device(dev, -2, -1);
@@ -7682,7 +7696,7 @@ static int get_disk_info(struct mddev *mddev, void __user * arg)
 
 int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
 {
-	struct md_rdev *rdev;
+	struct md_rdev *rdev, *rdev0;
 	dev_t dev = MKDEV(info->major,info->minor);
 
 	if (mddev_is_clustered(mddev) &&
@@ -7704,12 +7718,11 @@ int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
 				PTR_ERR(rdev));
 			return PTR_ERR(rdev);
 		}
-		if (!list_empty(&mddev->disks)) {
-			struct md_rdev *rdev0
-				= list_entry(mddev->disks.next,
-					     struct md_rdev, same_set);
+		rdev0 = find_sb_loaded_rdev(mddev);
+		if (rdev0) {
 			err = super_types[mddev->major_version]
-				.load_super(rdev, rdev0, mddev->minor_version);
+				.load_super(rdev, rdev0,
+					    mddev->minor_version);
 			if (err < 0) {
 				pr_warn("md: %pg has different UUID to %pg\n",
 					rdev->bdev,

base-commit: c5360480e51870c5cfea65e6f15c1b84df485406
-- 
2.43.0

