Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584100;
	b=KWsBvMaXSwxgid0rCfpipxU2TS2F7d5WlQd+03et1LclKQ8TjFVs1jsi54s0jVGOZPSM
	 07jjyqTW44FH7MbH8Cqqf3R2GkHL/wx9tWxajSIeQKwUXLUM7j+lwopgRz0hWHRvhnmD8
	 eTDedDBMTvAGaL0cwM1K3OrAa9cvD7OPljxZc2DP6AoO2O7YePAf8dpbkf+v2bHkhKrYw
	 w1vPKjoQd0s0fQiBGH+XtEscXjY8nhzW6/Hyg6jfgJiyiisbG0ZYtl78HQ4lqu813/DaK
	 VlPSB8a/qDwJ4IsoTym49eEmuD7Ppt9Mea4Eec+YLIJjPhlj3aCyKWANfVCjuIDFI7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=DssiV6DmuKmCahxLG4WgInloaxz1NjU0uTx92S0+k2M=;
	b=CjxqbVdnSiaiXzMKCKIg+W7IQjF3Fn6Dab+gdNdVUnXAaA+P6jfAo1/6pUVnUfKizt4u
	 CMNP7errB8uH8NXN3dI94G6Wa/9o+hLj3oosNI65iQ7bUbFDl5OicmPpOMf0jdxymThnc
	 QItJtqBaOIew+aXRZneD4IaYkTm/8kNPRjwqievwxm6blae05av84wMd7uPit/p7ub78a
	 vve6cKmp6HLuVLps7dM1Gau6EfBGL27EXeeHIcU1OdD3pdtditkIwIknQxzkNc4PKtze7
	 zyqghBvdOzZOQ4pwOfFFTE77bnYEKKFFkX1z0/42OoUJGUQNKKMMLjk0+mzVRlUv4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DaF7uZGq;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44626606A32F;
	Fri, 18 Dec 2026 08:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44626606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DaF7uZGq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ds
	siV6DmuKmCahxLG4WgInloaxz1NjU0uTx92S0+k2M=; b=DaF7uZGq1GAocGH095
	W4SeMMwTurS6MiBcw7N9Pk1Sv8a02rx79KmkAUW6nuVTSNl5bUlIKbdlFqsAccJ7
	osFv4C/HLMoft6nd82qenxwilOuhydZhSHFMnYZZgbPEGJFu4ezuICYBIdbez+zs
	Wpx7K8VcdPmg44RAwSxb0C1gQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S7;
	Fri, 18 Dec 2026 16:54:34 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 5/6] md/raid1: fix deadlock between write IO and raid1d
Date: Fri, 18 Dec 2026 16:54:24 +0800
Message-Id: <20261218085425.1168894-6-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218085425.1168894-1-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw45XF18KrWktFyfKw4rZrb_yoW5Xr1rpw
	4vgF1UKFWDGryYqF4DAFWDCF1Fqw4UtrW2yrW7W3WqvanYqFZ7K3W8Xr15Gryvya1fGrZ8
	X3WDArWak3WI9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcfQiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3QpTAmsk9MqpjAAA3S

From: Li Youhong <liyouhong@kylinos.cn>

Commit 88ed59c4cc6c ("md/raid1: factor out helper to handle blocked rdev
from raid1_write_request()") factors out wait_blocked_rdev() from
raid1_write_request(), however, allow_barrier() and wait_barrier() are
dropped while waiting for the blocked rdev.

Hence, write IO will hold the reference of conf->nr_pending while
waiting for the blocked rdev to be unblocked:

	wait_barrier(conf, sector);
	wait_blocked_rdev(mddev, bio);

On the other hand, the blocked rdev can only be unblocked by
md_update_sb(), which is usually called from raid1d. If raid1d is
handling read error at the same time, freeze_array() will wait for the
count of conf->nr_pending to drop, and deadlock will be triggered:

1) Write IO is waiting for the rdev to be unblocked, holding the
   reference of conf->nr_pending;
2) raid1d is waiting in freeze_array(), and can't call md_update_sb().

Fix this problem by adding back allow_barrier() and wait_barrier()
while waiting for the blocked rdev.

Fixes: 88ed59c4cc6c ("md/raid1: factor out helper to handle blocked rdev from raid1_write_request()")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid1.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c6d5..d322e3f9ad2e 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -1405,7 +1405,8 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 	raid_end_bio_io(r1_bio);
 }
 
-static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
+static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio,
+			      sector_t sector)
 {
 	struct r1conf *conf = mddev->private;
 	int disks = conf->raid_disks * 2;
@@ -1428,7 +1429,14 @@ static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
 			mddev_add_trace_msg(rdev->mddev, "raid1 wait rdev %d blocked",
 					    rdev->raid_disk);
 			atomic_inc(&rdev->nr_pending);
+			/*
+			 * Release the barrier while waiting for the rdev to
+			 * be unblocked, so that raid1d can freeze the array,
+			 * then update the superblock to unblock the rdev.
+			 */
+			allow_barrier(conf, sector);
 			md_wait_for_blocked_rdev(rdev, rdev->mddev);
+			wait_barrier(conf, sector);
 			goto retry;
 		}
 	}
@@ -1487,7 +1495,7 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 	 */
 	wait_barrier(conf, sector);
 
-	wait_blocked_rdev(mddev, bio);
+	wait_blocked_rdev(mddev, bio, sector);
 
 	r1_bio = alloc_r1bio(mddev, bio);
 	r1_bio->sectors = max_sectors;
-- 
2.25.1

