Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768753;
	b=Zw2cZ6m5nZeQafxLcj5BRs4JqFiKUUPLkkt/of0RYCXdmRHmvShSImVFjp7ruB/glg+Q
	 +r6oYUcL8qHEut3Hh6jmbSayxyn/5bLLsyeD9yjNP057wZsUnUsHPX7ACx95YiO/93R8Z
	 SvE/cETVYVhOWxlVbtU+E9F1N/TwoS8fbry/UvwI9ZeB1kyU9saqVMnYrTUoTSyW5ssxG
	 rNk043/BDfmwB2nGeWPn3l2EyzRgRcErmoe3Vc1ikmahGoftTH1cqERTgTuAMpY91Hjf5
	 xZil9tXIMREzMtXVtLcFPrBz5dkvBs+X6Qjp5GIseEYaO7Sdoh2k/a73KczDCCnglWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768753;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yRiJXFTtJ4Oqckip18EgIt93bsiLNqkALTzLGyMLgsk=;
	b=cH8llC2Bk3yEbylcPpmudBGV+h/t3utUZTcUNHGmWQopNiMrNnHgq/QCIkjKVjldazZ7
	 DiSC4rnwoN2GrorTvPa6ezM3Dst0OKQFzOPixoc0v92IKlcBsXE5Bg3kUUFBEViXu29Xy
	 0UuVCR1J+mUrZwRzGZ6D6N5FMtIuznMRThWhMw8H2FjgWiL5wV5MyUm8Vrg+Wnu3uUIUg
	 ZD4zhG89FR5SiarUcIU6qYXbjIs1TKAgkFHfg/Buwo+WDdyRI0s3fddsmcXC6bbh3flt5
	 F2/iUB7ERdFJ0F98Y+3MDjIFDekEUqsa+wT/xz3KpSYiR1eqTzXesJnDyPsrddejCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Moz+0iCq;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA09606A31F;
	Fri,  1 Jan 2027 01:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Moz+0iCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yR
	iJXFTtJ4Oqckip18EgIt93bsiLNqkALTzLGyMLgsk=; b=Moz+0iCqi5TYRT8aku
	xHfZMQynXVDB5V8Eljs1Knoj+WQN7kBr4FF9rAYDK/MgFzDUSYbhXHE1bLcMY9C5
	eOkmKnnFs8nyjjpntCWILJxqDlqFLKz9cid+hwxtz+Wtm6ttlEK8M1lode1RcEex
	a9HWJnDj10GzzVMjETc0buY04=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S11;
	Fri, 01 Jan 2027 09:58:54 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 9/12] md/raid1: fix deadlock between write IO and raid1d
Date: Fri,  1 Jan 2027 09:58:34 +0800
Message-Id: <20270101015837.38477-10-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101015837.38477-1-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S11
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw45Ww1rGw1xGr1kKF47CFg_yoW5KF15pw
	40gF1UtFWUGryYqa1DAFWDC3WFvw47trW2yrWxWwnFvan3tF97Ka1rXryYgrnYkayfGrZ8
	Z3WDCrW3Ca429F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIfOwUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3R7BcGs3CF4daAAA3N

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

