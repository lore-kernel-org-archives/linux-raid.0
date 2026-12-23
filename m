Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019854;
	b=XxZz6YF+STeaoCBv1OO39qesderehWA2BZ3Iz/ME/B1tsXeeLl5mH2cePuRMPFbjjjit
	 ash5gZFGPrh/X0aCThETFg6YGBcgEPRavtZ7uA9XkapebFcZtSbxQgJ8nXVz4COJbTTkv
	 R4Gj+mpWexdnSXyQbBPg3reNuvziNHFUy8VUEfPOsddNU0fFTofZMWzfLSXEaQsjRdXi/
	 uwYxI84mNIcg8rCprAPpy7/K8TkoouYkN7+FcRwXFW3JILiAuxa8q3CnZzU5hP5szc/nm
	 wDXbQ8Q+0T7rI9VNgIXqSz9jzodD/8A3WnwoQG8G88yPtJfOPfOCtZsH2pREckN0SJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019854;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=221GMcYKlPCtEgKVktXg9JUaZ29Qng5unSq+s76EnPo=;
	b=0fkQ2lGW/pXlEJWS5MQuu7/YIbpXWYojDff6CzCaVvyAd09Y7djLh7ts28vKMqyut2IO
	 7SJtxNEfy0BhY6SE1vU1a/nGdUCaEKIopZA22rRjOQkIENXWxUsaYPwNDMDxL/hjbZfoU
	 X7QBm/j6jQl0wCiCownFhmv7xFohYRUtkXdlcc1ForeWXMBz5NI9edSo1KUYW1GivsG4r
	 M2WiKiOTwxXpLgiaHRnMyEhZr8AWJ5U2NE5l5+KioC6ze/uOt1oLWg5hSmb/6onGz0AiP
	 Wl1DC371bMMJOlkbQqF07sY66YKQGF2Hhu1h8lnxDfo0xQ/3BHWF1s83BiO+uASB7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kg1+VsZa;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7E9606A33A;
	Wed, 23 Dec 2026 09:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7E9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kg1+VsZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=22
	1GMcYKlPCtEgKVktXg9JUaZ29Qng5unSq+s76EnPo=; b=Kg1+VsZag66FxOygbM
	TMwxOZQJ5/w6xc8LvH7xl8SEiWcnayrs76Y+q6YQjCWCtew7bvoGdu8TUMbh4hvl
	2ZPvG6k7kGXa+gs2scGKXnFdm5oX9VJhMTvrPOc/YFoSyugTHeIUOidA3FdSNENw
	vjZwxDmAThnrlh95QQSrLOMfY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S10;
	Wed, 23 Dec 2026 17:57:09 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] md/raid1: fix deadlock between write IO and raid1d
Date: Wed, 23 Dec 2026 17:56:53 +0800
Message-Id: <20261223095654.847848-9-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223095654.847848-1-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S10
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw45Ww1rGw1xGr1kKF47CFg_yoWrCFy5pw
	40gF15JFWDGrWYqa1DAFWDCr1Fyw4xtrW2yrW7WwnFvan3KF97Ka1rXryYgrnYkayfJFs8
	Z3WDArW3C3WjkF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIrWOUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hWJOGsrmvU9DwAA3n

From: Li Youhong <liyouhong@kylinos.cn>

Commit 88ed59c4cc6c ("md/raid1: factor out helper to handle blocked rdev
from raid1_write_request()") factors out wait_blocked_rdev() from
raid1_write_request(), however, allow_barrier() and wait_barrier() are
dropped while waiting for the blocked rdev.

Hence, write IO will hold the reference of conf->nr_pending while
waiting for the blocked rdev to be unblocked:

	wait_barrier(conf, sector);
	wait_blocked_rdev(mddev, bio);

On the other hand, the blocked rdev is unblocked after kernel metadata
records the fault or bad blocks. If raid1d is handling a read error at
the same time, freeze_array() will wait for the count of
conf->nr_pending to drop, and deadlock will be triggered:

1) Write IO is waiting for the rdev to be unblocked, holding the
   reference of conf->nr_pending;
2) raid1d is waiting in freeze_array(), and can't update the
   metadata.

Fix this problem by adding back allow_barrier() and wait_barrier()
while waiting for the blocked rdev, so that raid1d can freeze the
array and update the metadata to unblock the rdev.

As the barrier is released while waiting for the blocked rdev, also
handle the following two cases:

- Read conf->raid_disks again on each retry, since conf->mirrors[] can
  be reallocated by a concurrent reshape of a clustered array while
  waiting.

- For a clustered array, the bio goes back to the area_resyncing()
  check once the rdev is unblocked, since another node might start
  resyncing the range of the bio while waiting.

Fixes: 88ed59c4cc6c ("md/raid1: factor out helper to handle blocked rdev from raid1_write_request()")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid1.c | 36 ++++++++++++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c6d5..b48fe4919cdc 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -1405,13 +1405,20 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 	raid_end_bio_io(r1_bio);
 }
 
-static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
+static bool wait_blocked_rdev(struct mddev *mddev, struct bio *bio,
+			      sector_t sector)
 {
 	struct r1conf *conf = mddev->private;
-	int disks = conf->raid_disks * 2;
-	int i;
+	bool waited = false;
+	int disks, i;
 
 retry:
+	/*
+	 * The barrier is released while waiting for a blocked rdev, and
+	 * conf->mirrors[] can be reallocated by a concurrent reshape of a
+	 * clustered array, read conf->raid_disks again for each retry.
+	 */
+	disks = conf->raid_disks * 2;
 	for (i = 0; i < disks; i++) {
 		struct md_rdev *rdev = conf->mirrors[i].rdev;
 
@@ -1428,10 +1435,20 @@ static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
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
+			waited = true;
 			goto retry;
 		}
 	}
+
+	return waited;
 }
 
 static void raid1_start_write_behind(struct mddev *mddev, struct r1bio *r1_bio,
@@ -1471,6 +1488,7 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 	bool is_discard = op_is_discard(bio->bi_opf);
 	sector_t sector = bio->bi_iter.bi_sector;
 
+retry:
 	if (mddev_is_clustered(mddev) &&
 	    mddev->cluster_ops->area_resyncing(mddev, WRITE, sector,
 					       bio_end_sector(bio))) {
@@ -1487,7 +1505,17 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 	 */
 	wait_barrier(conf, sector);
 
-	wait_blocked_rdev(mddev, bio);
+	if (wait_blocked_rdev(mddev, bio, sector)) {
+		/*
+		 * The barrier was released while waiting for the blocked
+		 * rdev, a remote node might start resyncing the range of
+		 * this bio in the meantime. Retry from the beginning, so
+		 * that the bio is checked against the resyncing area
+		 * again.
+		 */
+		allow_barrier(conf, sector);
+		goto retry;
+	}
 
 	r1_bio = alloc_r1bio(mddev, bio);
 	r1_bio->sectors = max_sectors;
-- 
2.25.1

