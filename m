Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.89.151.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089259;
	b=L6OnLDjgReVmk75+EeTF1vVq4fct51x2xhWjIAqAXXQ7VrLa9e19dgSZhOMSzAIerUKq
	 Je9iWaIWGwAeB3v2f6kOWQot+pmGqkDWPJpQJ912Uzz5xE14vyXALhts7+physVpuBZ2M
	 hVvtEht1Ot+K/DUpliK815GzaiG6NHxGH9DZg99X7IUXglKSPIsmDcdKMdhJjizp9P3hs
	 gHQ+C8m5wlhrFuqQx1mTZcNbj6rWy/gtcV2/ZSOky4ZcFB99sgfrl+dsSYOWW7EUKcHPd
	 SyHyCdMWlc4CD4EDjJjbhCTh/NyzGom4q0H5UhOQIpYP0j7vv/kZLKuzdddMP5jfj8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089259;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hO4NN1QUWuW+jmXS2NUf+dB7JO5684RsnA8VMPEmT6g=;
	b=23aQg030zwFuMeNYOCjsk98LQ2Eal1jqzIJeyCvypYdPWpgXsSGKxdmhPr1O0Yl1Bq24
	 jOrjdGU9krhbRs62e+hEp2vPTxwFhVVq4EMw2FTd2fOmjeled95kumCTo/1n+F+uH3wxn
	 yzLUv+2OrlU3r1E35iaQLKBreDkePFAnyzt9raPDCAXbj40dExFTd+b7D2gv4i7oWnJK7
	 rfn9SMsdZOC+qpjOGVpPflRtC4atLNAY1wW9qU0tIgsY4yZPNM1N3ovwyVepb1vgbFdxr
	 1Sxfj/R/22E0Ypf4SJ32M1K64MgyuK2olGWYmsHj/s1HJ2wzQP2+odZ/9TkoMWW3ZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=159.89.151.119
Received: from zg8tmtu5ljg5lje1ms4xmtka.icoremail.net (zg8tmtu5ljg5lje1ms4xmtka.icoremail.net [159.89.151.119])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28403606A339;
	Thu, 24 Dec 2026 05:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28403606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=hO4NN1QUWuW+jmXS2NUf+dB7JO5684RsnA
	8VMPEmT6g=; b=kFlqMK9tNlICeNd6DKb21dKP4uDHGP3z5PB1oECadequEFgFTI
	4ri6BwIB8iY9e9tIU3vqNtZVaBKNZKzRhF+sZgltznU2wdXc01jDnN58A+Dx+SSd
	/2+4emurUqGlctGl7PxURjXBWgeDwmsk7rw3TG4Mz26hqeHhd+kxBmCaU=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:457:1010:1411:4117:45a6:d812:d112])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkDmLSEZqixr@z8wAA--.53074S2;
	Thu, 24 Dec 2026 13:14:02 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: song@kernel.org,
	yukuai@fygo.io
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	syzbot+416311018c932b08e583@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v2] md/raid1: keep config alive through endio cleanup
Date: Thu, 24 Dec 2026 13:13:59 +0800
Message-Id: <20261224051359.169491-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
References: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkDmLSEZqixr@z8wAA--.53074S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GrWkArWfXry3Jr1rJFy8uFg_yoWfuFW3pa
	1UXaySkrWDJFWfXr4DtFZrW3WSyw1rtFZrAFWxGw1DCFnxt390q3WUX34Fgr95AF93CF17
	Z3s8trW7uFW2gFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9K14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEIxC_GrWl42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU1OzVUUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUREWsr3wJOoAADs0

The master bio completion can drop the final active_io reference and let
array suspension tear down the RAID1 configuration while raid_end_bio_io()
still needs it to free the r1bio and release the barrier.

Moving the r1bio cleanup and barrier release before completing the master
bio avoids that use-after-free, but changes the synchronization provided by
RAID1 quiesce. The master bio completion runs md_end_clone_io(), which must
finish bitmap write accounting before quiesce callers can continue.

Add a reference count to r1conf and hold a reference across master bio
completion, r1bio cleanup, and barrier release. Make raid1_free() wait for
in-flight cleanup references before destroying the configuration, and pass
the protected conf to free_r1bio() so it does not access mddev->private
after master bio completion. Drop the read device's pending reference
before completing the master bio.

Write-behind can complete the master bio before all mirror I/Os finish.
Keep an additional active_io reference until the r1bio is cleaned up, and
drop it before releasing the RAID1 barrier. Also release a completed mirror
bio before the final write accounting can free the r1bio.

Fixes: b39f35ebe86d ("md: don't quiesce in mddev_suspend()")
Reported-by: syzbot+416311018c932b08e583@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=416311018c932b08e583
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
v2:
- Preserve bitmap completion before releasing the RAID1 barrier.
- Keep r1conf alive through endio cleanup when array teardown races.

 drivers/md/raid1.c | 78 +++++++++++++++++++++++++++++++++++++-----------------
 drivers/md/raid1.h |  5 ++++
 2 files changed, 58 insertions(+), 25 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index f0646fb..7d03d0b 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -47,6 +47,7 @@
 static void allow_barrier(struct r1conf *conf, sector_t sector_nr);
 static void lower_barrier(struct r1conf *conf, sector_t sector_nr);
 static void raid1_free(struct mddev *mddev, void *priv);
+static void r1conf_put(struct r1conf *conf);
 
 #define RAID_1_10_NAME "raid1"
 #include "raid1-10.c"
@@ -271,10 +272,8 @@ static void put_all_bios(struct r1conf *conf, struct r1bio *r1_bio)
 	}
 }
 
-static void free_r1bio(struct r1bio *r1_bio)
+static void free_r1bio(struct r1conf *conf, struct r1bio *r1_bio)
 {
-	struct r1conf *conf = r1_bio->mddev->private;
-
 	put_all_bios(conf, r1_bio);
 	mempool_free(r1_bio, conf->r1bio_pool);
 }
@@ -318,38 +317,55 @@ static void reschedule_retry(struct r1bio *r1_bio)
  * operation and are ready to return a success/failure code to the buffer
  * cache layer.
  */
-static void call_bio_endio(struct r1bio *r1_bio)
+static void call_bio_endio(struct bio *bio, bool uptodate)
 {
-	struct bio *bio = r1_bio->master_bio;
-
-	if (!test_bit(R1BIO_Uptodate, &r1_bio->state))
+	if (!uptodate)
 		bio->bi_status = BLK_STS_IOERR;
 
 	bio_endio(bio);
 }
 
-static void raid_end_bio_io(struct r1bio *r1_bio)
+static void raid_end_bio_io(struct r1bio *r1_bio, struct md_rdev *rdev)
 {
+	struct mddev *mddev = r1_bio->mddev;
 	struct bio *bio = r1_bio->master_bio;
-	struct r1conf *conf = r1_bio->mddev->private;
+	struct r1conf *conf = mddev->private;
 	sector_t sector = r1_bio->sector;
+	bool behind = test_bit(R1BIO_BehindIO, &r1_bio->state);
+	bool uptodate = test_bit(R1BIO_Uptodate, &r1_bio->state);
+	bool returned;
+
+	/* Keep conf alive if completing the master bio lets the array stop. */
+	refcount_inc(&conf->ref);
 
 	/* if nobody has done the final endio yet, do it now */
-	if (!test_and_set_bit(R1BIO_Returned, &r1_bio->state)) {
+	returned = test_and_set_bit(R1BIO_Returned, &r1_bio->state);
+	if (!returned)
 		pr_debug("raid1: sync end %s on sectors %llu-%llu\n",
 			 (bio_data_dir(bio) == WRITE) ? "write" : "read",
 			 (unsigned long long) bio->bi_iter.bi_sector,
 			 (unsigned long long) bio_end_sector(bio) - 1);
 
-		call_bio_endio(r1_bio);
-	}
+	if (rdev)
+		rdev_dec_pending(rdev, mddev);
+
+	/*
+	 * End the bitmap accounting before allow_barrier() wakes quiesce
+	 * callers. The conf reference above protects the cleanup below if
+	 * completing the master bio lets a suspend path free mddev->private.
+	 */
+	if (!returned)
+		call_bio_endio(bio, uptodate);
 
-	free_r1bio(r1_bio);
+	free_r1bio(conf, r1_bio);
+	if (behind)
+		percpu_ref_put(&mddev->active_io);
 	/*
 	 * Wake up any possible resync thread that waits for the device
 	 * to go idle.  All I/Os, even write-behind writes, are done.
 	 */
 	allow_barrier(conf, sector);
+	r1conf_put(conf);
 }
 
 /*
@@ -418,8 +434,7 @@ static void raid1_end_read_request(struct bio *bio)
 	}
 
 	if (uptodate) {
-		raid_end_bio_io(r1_bio);
-		rdev_dec_pending(rdev, conf->mddev);
+		raid_end_bio_io(r1_bio, rdev);
 	} else {
 		/*
 		 * oops, read error:
@@ -462,7 +477,7 @@ static void r1_bio_write_done(struct r1bio *r1_bio)
 		if (test_bit(R1BIO_MadeGood, &r1_bio->state))
 			reschedule_retry(r1_bio);
 		else
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -561,7 +576,7 @@ static void raid1_end_write_request(struct bio *bio)
 					 " %llu-%llu\n",
 					 (unsigned long long) mbio->bi_iter.bi_sector,
 					 (unsigned long long) bio_end_sector(mbio) - 1);
-				call_bio_endio(r1_bio);
+				call_bio_endio(r1_bio->master_bio, true);
 			}
 		}
 	} else if (test_bit(MD_SERIALIZE_POLICY, &rdev->mddev->flags))
@@ -569,14 +584,14 @@ static void raid1_end_write_request(struct bio *bio)
 	if (r1_bio->bios[mirror] == NULL)
 		rdev_dec_pending(rdev, conf->mddev);
 
+	if (to_put)
+		bio_put(to_put);
+
 	/*
 	 * Let's see if all mirrored write operations have finished
 	 * already.
 	 */
 	r1_bio_write_done(r1_bio);
-
-	if (to_put)
-		bio_put(to_put);
 }
 
 static sector_t align_to_barrier_unit_end(sector_t start_sector,
@@ -1261,6 +1276,8 @@ static void alloc_behind_master_bio(struct r1bio *r1_bio,
 	bio_copy_data(behind_bio, bio);
 skip_copy:
 	r1_bio->behind_master_bio = behind_bio;
+	/* Keep mddev active until raid_end_bio_io() cleans up the r1bio. */
+	percpu_ref_get(&r1_bio->mddev->active_io);
 	set_bit(R1BIO_BehindIO, &r1_bio->state);
 
 	return;
@@ -1365,7 +1382,7 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 					    mdname(mddev),
 					    conf->mirrors[r1_bio->read_disk].rdev->bdev,
 					    r1_bio->sector);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 		return;
 	}
 	mirror = conf->mirrors + rdisk;
@@ -1420,7 +1437,7 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 
 err_handle:
 	atomic_dec(&mirror->rdev->nr_pending);
-	raid_end_bio_io(r1_bio);
+	raid_end_bio_io(r1_bio, NULL);
 }
 
 static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
@@ -1665,7 +1682,7 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 		}
 	}
 
-	free_r1bio(r1_bio);
+	free_r1bio(conf, r1_bio);
 	allow_barrier(conf, sector);
 
 	return false;
@@ -2586,7 +2603,7 @@ static void handle_write_finished(struct r1conf *conf, struct r1bio *r1_bio)
 	} else {
 		if (test_bit(R1BIO_WriteError, &r1_bio->state))
 			close_write(r1_bio);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -2661,7 +2678,7 @@ static void raid1d(struct md_thread *thread)
 			atomic_dec(&conf->nr_queued[idx]);
 			if (test_bit(R1BIO_WriteError, &r1_bio->state))
 				close_write(r1_bio);
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 		}
 	}
 
@@ -3054,6 +3071,8 @@ static struct r1conf *setup_conf(struct mddev *mddev)
 	conf = kzalloc_obj(struct r1conf);
 	if (!conf)
 		goto abort;
+	refcount_set(&conf->ref, 1);
+	init_completion(&conf->ref_done);
 
 	conf->nr_pending = kzalloc_objs(atomic_t, BARRIER_BUCKETS_NR);
 	if (!conf->nr_pending)
@@ -3268,6 +3287,9 @@ static void raid1_free(struct mddev *mddev, void *priv)
 {
 	struct r1conf *conf = priv;
 
+	if (!refcount_dec_and_test(&conf->ref))
+		wait_for_completion(&conf->ref_done);
+
 	mempool_destroy(conf->r1bio_pool);
 	kfree(conf->mirrors);
 	safe_put_page(conf->tmppage);
@@ -3279,6 +3301,12 @@ static void raid1_free(struct mddev *mddev, void *priv)
 	kfree(conf);
 }
 
+static void r1conf_put(struct r1conf *conf)
+{
+	if (refcount_dec_and_test(&conf->ref))
+		complete(&conf->ref_done);
+}
+
 static int raid1_resize(struct mddev *mddev, sector_t sectors)
 {
 	/* no resync is happening, and there is enough space
diff --git a/drivers/md/raid1.h b/drivers/md/raid1.h
index c98d43a..13f4224 100644
--- a/drivers/md/raid1.h
+++ b/drivers/md/raid1.h
@@ -2,6 +2,9 @@
 #ifndef _RAID1_H
 #define _RAID1_H
 
+#include <linux/completion.h>
+#include <linux/refcount.h>
+
 /*
  * each barrier unit size is 64MB fow now
  * note: it must be larger than RESYNC_DEPTH
@@ -50,6 +53,8 @@ struct raid1_info {
 };
 
 struct r1conf {
+	refcount_t		ref;
+	struct completion	ref_done;
 	struct mddev		*mddev;
 	struct raid1_info	*mirrors;	/* twice 'raid_disks' to
 						 * allow for replacements.

