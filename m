Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623912;
	b=1zZQE1LCZUSWvjdskG+OXQ3bmlZ18DXy7Zf+Xqhhr0smXQMMWAIvdr8RRNqPKYT8Duh+
	 NJ5IFsn/weMuTCF7Epr87XoLv135Be4E/KDP0Vk2S+AaNf4lUIfMs1xgk7+OpFDn0AlGh
	 /RnbJYWZkr067NX58ZWEbYcGLlGZsmmY/aaFvT2CF9bl8jXRiIQhq5IP3zm+/ykeACANs
	 fFdSYTlJXAmMfqLiqwhs4XYYuWGXterhAyRzfqHo5eDXuTo8kVLFe5cMqQm64FqscmQhE
	 7cEme4eiod9pVFPajXgtGXNcLGWwBEIC+8WJky5Yjb5/rfuxOazdz+GVowrPITFImvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623912;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AZCw+Y4LeUAq9ZpxMUey1gwx8rcQIqS49TGxWIUACmI=;
	b=S6ZJ+fY3HbmROZMrOdoRMGnrv60eQE5kkn3f/d4C3PN0Xkdqa1W7famSTTffegqmyIGm
	 qi60S5VWJE5/TCZUknNCgvOzPiafBDdVEjUNxQ14nGN2cIWkBy7lvpXU1ZdYALUGECvL1
	 0DIiYmzpVpxpZ6xR2op9oaO+rUDSUGOaTuIGcCzzqh/Yp6p7NNAZ8y9kukEZNSs/CJUgF
	 xGu8E1tVk3MYsF8u0v+1iERrMoYmJ8ijc+/1U/CI5mceuNRui6Jx4thHepVcn7/A7k5ek
	 ejUGQWO6ss5yi8PNVKVbo4gQVvdz5CdehMGyAF0Dg1uawjZ2HhOPRx6UkaX64Yq4L/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="xOxV/wqW";
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1018D60A2602;
	Wed, 30 Dec 2026 09:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1018D60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xOxV/wqW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798623898; bh=AZCw+Y4LeUAq9ZpxMUey1gwx8rcQIqS49TGxWIUACmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xOxV/wqWI/hTqhxgwgOIQGey41l/QnjZiHS0M7zQCxMY4+Dmyjgby4++6ybTo8pKt
	 0ypzFjwYEFQ7MrFb8GnjkXfVn5ThEET8eJTtJ9NaJtUss6P3XpD7x9Sv/LsI9U2Slb
	 9QFxkOHZpPbTb4XTUJ2lGPMT8Nk603c2ETW2ANZw=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id B36A3EE4; Wed, 30 Dec 2026 17:44:54 +0800
X-QQ-mid: xmsmtpt1798623894tbzpvdojo
Message-ID: <tencent_5458DE44B97BB8B4010B983C79D3136EAB06@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLUpFPaSynL+LnTKEZzAdY9LOnpj9fvmKFuAdmIiSqHedWdNxu4m
	 6Tyi9tgML+0bbEZcngw96GTvzy5anrioS0JBBWAWtwvFaw7x86JAF6bMkraF0W9T4nxLrIk96YSc
	 PpKuBo6p6lU3qae10hTLAwZn/n1QdDsoRkLg/xvlsrDSio5Qd8qafsvtcJvKdFGnqKcDdIwdFVYZ
	 U3dIWDXxnWsfnxx3XBx05fKnDwjwGc9mwFcK3pIcw/ftQ95peSlPC8r5k2XAtoIsOD5T8+jiEOBg
	 RXkPHQJCFwnQiKPWegpPgKv6JmtfTiY17M1KW6O08w//s+vKrzh8D5tK+FWVQ8GXmW1oNbxf/FgQ
	 OoVjXCAEo41TbR1fIFkMUZACMNDyEyQoFDytOcpWDDblprjLMmwh8Q5ipGEvkUr6+Hbq3dv8e1+N
	 cu6jlr59ON/yraNWoZsyD63RsH6cXQ/ZdsHz0jftqumVlWIsmIeOJqU5MxMxLFHC+RSlllwvZ/Al
	 0IMb8oNQcq0b3/pPVIYGuGhTodAjVb5RCrhpH34QvvXrhBRE79UWRyxdyjuGsZZtOVR57qOvvd8D
	 eB48BZDbdXipxgDEmt4KYVWOJ+bdLJo9R6e5BjJo6VSz+qlWpCh0/nt+hRzYdcpu6JHtnVvacP+K
	 9zI6XdzlTzX4DJ5TQcgelXgqLX+hZ7nkZAkV/5ysT+j5fjNllNouk2+MIl7SvbzTDjmCcdhWbw/k
	 H8PxuQf/87edIVcvioGTeGIIabNeiYV1hrhT6Yo7ddx9yC7Y9adwLtrZAULq7qX4EuKU25ZLcO5I
	 xWWmReJR1tylYcUZ54tCfunmA+UcV7r0eYBEbEPjDSoJbeKx/B5sCYtAxUiBset5zyXDv7kiYWYG
	 ZKbP69QTDe2HkwighhoYP0ZFOPG5bzV+6oWzaehxCiTRgaX4dfHl5uFBXBxwxrasNrvxNitfdsP/
	 xizQ0nQ2pAOXi2yL8FjrKDRBf/+TlZFixmzTdNgcOGF6+Bfe4FGwThAqo9TTaWPCbNinzrpUHRMc
	 dOezeppWQwQCYtOT2eirybJC5w/Z0VlGAh4ewgBa0QXmm3zyZbloHHMRcea6hvhQkZX+knQO7FgU
	 T7c48Q9j5Fif1QwE+fcFDyIlbOh9S4scHQU5yf
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-USESPAMBG: true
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
Subject: [PATCH] md: only compare against a reference rdev with a loaded superblock
Date: Wed, 30 Dec 2026 17:44:54 +0800
X-OQ-MSGID: <20261230094454.765444-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
References: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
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

Fixes: 6d7ff7380b2e ("md: support adding new devices to md arrays via sysfs")
Reported-by: syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d79e961d58a0236e3d78
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 drivers/md/md.c | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..c4a33dbd194c 100644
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
@@ -5007,14 +5018,16 @@ new_dev_store(struct mddev *mddev, const char *buf, size_t len)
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
@@ -7682,7 +7695,7 @@ static int get_disk_info(struct mddev *mddev, void __user * arg)
 
 int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
 {
-	struct md_rdev *rdev;
+	struct md_rdev *rdev, *rdev0;
 	dev_t dev = MKDEV(info->major,info->minor);
 
 	if (mddev_is_clustered(mddev) &&
@@ -7704,12 +7717,11 @@ int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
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

