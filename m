Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624636;
	b=x6gMjsfbQntg1ZEeyq2xc8UKR93hSwi65M0LalL8der+jmdGyOglsQ85Rl6EqrBLawEp
	 uElX4B+uDxIUNXJ0/Jwu/uk7weOQ1y8MMB2PPyb2BrRDfQ9rl6trhfIBOyE/MPRv10cTT
	 lpPdx0z5IDTFr+2FqNZA22N6/WgnKGSDUmpOw0+PN7qhg/vBPFwCx7yCyhczudh5iS1vS
	 y0aoKhC3ptKzb17YStiDiKCZ8Mg6/ka2QpBShjEUs+45uhZWSjl4tXVYegHDRXhm8Im7U
	 JvNHaiMGwEsepZgJvUmbf8yFWB6PkkJwBjYdQsfdxHU0CgObvIbv66FWZUjECPmVERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624636;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yRiJXFTtJ4Oqckip18EgIt93bsiLNqkALTzLGyMLgsk=;
	b=Mf9qZ7HB0l7MUfiQqb5bSFxnn/hjNBvbmmwJqZUmNIgyMPjdEcMLUmm9VXKyFlNTZSVu
	 o7CgyHRJI9Ak4E2wN7nQ9EmkVZc8rg4flcY2EyYlZbQASiQmMT0CawlfmX87DPxC8a/L4
	 5vjH03TtQRfpu6WO4zESwl/Fb1AR34lajCc2s0+u4hj3prlK7+CizObGGexo4Zquwhq3I
	 NPq11Q9MqO4kKqTAgU1hHGD14jryo33PHm1aXUBnnLZIXnXBOkxj7TI9zQfnCX7P2YOJI
	 /dWP/G0F1V4t9EolHVnx8LBbjWjxuzFkfRhfiUN3jY+J0I0rYM3z/jT/J0osGg8rfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bxxCL1Jj;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22B3606A6A0;
	Wed, 30 Dec 2026 09:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22B3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bxxCL1Jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yR
	iJXFTtJ4Oqckip18EgIt93bsiLNqkALTzLGyMLgsk=; b=bxxCL1JjCWUqgMbW6C
	ziyJQ9nsuAjtZg3a7OI9l7BUgt51DtkQSgeCm1ejOGYAtfWiO3SivnxitnWVjj5m
	XpmNyRQoJmbeEmV4/rDmW1CIj7jbmz3GW7ZuTlaj2x+aLLzuJ2QDHJ13toXx9WNY
	2HJar7qVFZ4fpYAa8iZ6jsTdY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S11;
	Wed, 30 Dec 2026 17:56:57 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 9/14] md/raid1: fix deadlock between write IO and raid1d
Date: Wed, 30 Dec 2026 17:56:38 +0800
Message-Id: <20261230095643.801655-10-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230095643.801655-1-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S11
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw45Ww1rGw1xGr1kKF47CFg_yoW5KF15pw
	40gF1UtFWUGryYqa1DAFWDC3WFvw47trW2yrWxWwnFvan3tF97Ka1rXryYgrnYkayfGrZ8
	Z3WDCrW3Ca429F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jI2NZUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+Ql3Jms01Wl-yQAA30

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

Fix this problem by adding back allow_barrier() while waiting for the
blocked rdev, so that raid1d can freeze the array and update the
metadata to unblock the rdev.

As the barrier is released while waiting for the blocked rdev, also
handle the following two cases:

- For a clustered array, the bio goes back to the area_resyncing()
  check once the rdev is unblocked, since another node might start
  resyncing the range of the bio while waiting.

- wait_blocked_rdev() returns immediately after the wait, without
  taking the barrier again. raid1_write_request() retries from the
  beginning, which takes the barrier and reads conf->raid_disks again.

Fixes: 88ed59c4cc6c ("md/raid1: factor out helper to handle blocked rdev from raid1_write_request()")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid1.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 95f2d78e434e..1c52333a9e47 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -1405,13 +1405,13 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 	raid_end_bio_io(r1_bio);
 }
 
-static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
+static bool wait_blocked_rdev(struct mddev *mddev, struct bio *bio,
+			      sector_t sector)
 {
 	struct r1conf *conf = mddev->private;
 	int disks = conf->raid_disks * 2;
 	int i;
 
-retry:
 	for (i = 0; i < disks; i++) {
 		struct md_rdev *rdev = conf->mirrors[i].rdev;
 
@@ -1428,10 +1428,13 @@ static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
 			mddev_add_trace_msg(rdev->mddev, "raid1 wait rdev %d blocked",
 					    rdev->raid_disk);
 			atomic_inc(&rdev->nr_pending);
+			allow_barrier(conf, sector);
 			md_wait_for_blocked_rdev(rdev, rdev->mddev);
-			goto retry;
+			return true;
 		}
 	}
+
+	return false;
 }
 
 static void raid1_start_write_behind(struct mddev *mddev, struct r1bio *r1_bio,
@@ -1471,6 +1474,7 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 	bool is_discard = op_is_discard(bio->bi_opf);
 	sector_t sector = bio->bi_iter.bi_sector;
 
+retry:
 	if (mddev_is_clustered(mddev) &&
 	    mddev->cluster_ops->area_resyncing(mddev, WRITE, sector,
 					       bio_end_sector(bio))) {
@@ -1487,7 +1491,8 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 	 */
 	wait_barrier(conf, sector);
 
-	wait_blocked_rdev(mddev, bio);
+	if (wait_blocked_rdev(mddev, bio, sector))
+		goto retry;
 
 	r1_bio = alloc_r1bio(mddev, bio);
 	r1_bio->sectors = max_sectors;

