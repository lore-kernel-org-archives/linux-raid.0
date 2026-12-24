Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=165.227.155.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108163;
	b=VnNsmduKBJBcIdp1MmgMWUa+Mh8jGyOF0V2nzf92qQMdrbgAl5VMPi1xoo2NngIzrUMu
	 qxqXkSkcgzZAYlGMViFVQANHFvysYvQ8MUs53zhKCyVvaAJIAg2/4U+O49vYradSy8j/q
	 bT3j85KZ7VVraISLjevDXRBxhZHr56iYclcnIwHJypDPpXCuQKufIqZY24NppVYRLX59b
	 PPNkss/44asmtFFOe+PRK6do4UblhJc3UcS/nSBosUl1ZLodnasEZLS6exaEZ/aqpnZ0V
	 J/1TYw+qno9hkvMlulHEzyeHvwIy1uRqndHaFD4LIO0MM4a7FQPPLyIgFpMFLt0bk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108163;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XeMXOTCx18Nl/HOB6JJuuUAqYRMmXzXhCLkVlmNt+7k=;
	b=S3VVDDG5goj4Fdw7tgWpG0SebaMC4KZovMfrRfFIcmdEYqQHxa7hkVsyg9nh1gKstOfY
	 3ukMSJjqUnK/lgfQVtwdI6Oz6QscsEEgVnj9ftxomTa09+4cW4ukKt3ojPZvFqtXOoFZG
	 L0D6r6Us8pkKv9hDXsOCWm1Lx/pkQYZUtUcsB419mGOhx4vzBiPdg+xyvFb7ISlrGY/LG
	 f8SWl9EHBhM1dW+3sh9EQv/2QkypL3Mw9Ao6Aa1+PXVuvJib4svPfslGwNoOC8ery7ymu
	 PTIpLdfVxU7WgCoPAb0zqGXRixxVJzGwgJM8RMyCmAtdSg2CaBM7nyxsZlYolse0tlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=165.227.155.160
Received: from zg8tmty1ljiyny4xntuumtyw.icoremail.net (zg8tmty1ljiyny4xntuumtyw.icoremail.net [165.227.155.160])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42E50606A31A;
	Thu, 24 Dec 2026 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=XeMXOTCx18Nl/HOB6JJuuUAqYRMmXzXhCL
	kVlmNt+7k=; b=IPS0tN9/m4oI3T8GInPjpJAvdEAI4/xNVR+BEyI6F2JpOAsXu0
	y0JUUo9wcJge224wPzDxgL1WFjkMFWmQbmJ61VQXnfr74GOHi1/5/59CyzxwFiyD
	seLH0C67ZVghOs8iF+Z6NIBqNdTmQGJyEZ5fjbdKDsEFVKVPuqX8uiltQ=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4210:5445:e163:17f9:747:2fd2])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkCmLP_i8yxrfbkyAA--.9458S2;
	Thu, 24 Dec 2026 18:28:51 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+416311018c932b08e583@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v3] md/raid1: keep active_io through endio cleanup
Date: Thu, 24 Dec 2026 18:28:47 +0800
Message-Id: <20261224102847.191113-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224051359.169491-1-26031212468@stu.xidian.edu.cn>
References: <20261224051359.169491-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkCmLP_i8yxrfbkyAA--.9458S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GFW5Cw4xCF4fuFWDCFWfKrg_yoWfJw48p3
	yUJFZakrWDJFW3Xr4Dta9rW3WF9wnYqFZxA3yxWw17C3Zxt398t3WUX34FgryrCryrCF17
	Z34Dtw47urW2gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9K14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEIxC_Gw1l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUjpnQUUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUREWsr3wJOoAAFsy

The master bio completion can drop the final active_io reference and let
array suspension tear down the RAID1 configuration while raid_end_bio_io()
still needs it to free the r1bio and release the barrier.

The master bio completion also runs md_end_clone_io(), which must finish
bitmap write accounting before RAID1 quiesce callers can continue. Keep an
active_io reference until after the r1bio is freed and allow_barrier() has
run, so both mddev_suspend() and quiesce users wait for the full cleanup.

Take an extra active_io reference for normal I/O before completing the
master bio. Write-behind already holds an extra reference from allocation,
so retain it until the same cleanup point. Drop the read device's pending
reference before completing the master bio. Pass the protected conf to
free_r1bio(), avoiding a lookup through mddev->private after completion.

Read-error recovery calls raid1_read_request(), then releases an outer
barrier. Some retry failure paths can complete the master bio synchronously
before that outer cleanup, so keep active_io held through the retry and the
outer barrier release as well.

This avoids adding a shared refcount to r1conf, which would put atomic
updates on every I/O completion and share a cacheline with read-mostly
configuration fields.

Also release a completed mirror bio before the final write accounting can
free the r1bio.

Fixes: b39f35ebe86d ("md: don't quiesce in mddev_suspend()")
Reported-by: syzbot+416311018c932b08e583@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=416311018c932b08e583
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
v3:
- Use mddev->active_io instead of a shared r1conf refcount.
- Preserve bitmap completion before quiesce callers continue.
- Hold active_io through read-error retry and outer barrier cleanup.

 drivers/md/raid1.c | 75 ++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 50 insertions(+), 25 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index f0646fb..8688460 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -271,10 +271,8 @@ static void put_all_bios(struct r1conf *conf, struct r1bio *r1_bio)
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
@@ -318,38 +316,57 @@ static void reschedule_retry(struct r1bio *r1_bio)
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
+	/*
+	 * Keep mddev active until the r1bio is freed and the barrier is
+	 * released. Write-behind already holds this reference from allocation.
+	 */
+	if (!behind)
+		percpu_ref_get(&mddev->active_io);
 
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
+	 * Complete the bitmap accounting before allow_barrier() wakes quiesce
+	 * callers. The active_io reference held through this point keeps
+	 * mddev_suspend() callers waiting until cleanup and barrier release.
+	 */
+	if (!returned)
+		call_bio_endio(bio, uptodate);
 
-	free_r1bio(r1_bio);
+	free_r1bio(conf, r1_bio);
 	/*
 	 * Wake up any possible resync thread that waits for the device
 	 * to go idle.  All I/Os, even write-behind writes, are done.
 	 */
 	allow_barrier(conf, sector);
+	percpu_ref_put(&mddev->active_io);
 }
 
 /*
@@ -418,8 +435,7 @@ static void raid1_end_read_request(struct bio *bio)
 	}
 
 	if (uptodate) {
-		raid_end_bio_io(r1_bio);
-		rdev_dec_pending(rdev, conf->mddev);
+		raid_end_bio_io(r1_bio, rdev);
 	} else {
 		/*
 		 * oops, read error:
@@ -462,7 +478,7 @@ static void r1_bio_write_done(struct r1bio *r1_bio)
 		if (test_bit(R1BIO_MadeGood, &r1_bio->state))
 			reschedule_retry(r1_bio);
 		else
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -561,7 +577,7 @@ static void raid1_end_write_request(struct bio *bio)
 					 " %llu-%llu\n",
 					 (unsigned long long) mbio->bi_iter.bi_sector,
 					 (unsigned long long) bio_end_sector(mbio) - 1);
-				call_bio_endio(r1_bio);
+				call_bio_endio(r1_bio->master_bio, true);
 			}
 		}
 	} else if (test_bit(MD_SERIALIZE_POLICY, &rdev->mddev->flags))
@@ -569,14 +585,14 @@ static void raid1_end_write_request(struct bio *bio)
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
@@ -1261,6 +1277,8 @@ static void alloc_behind_master_bio(struct r1bio *r1_bio,
 	bio_copy_data(behind_bio, bio);
 skip_copy:
 	r1_bio->behind_master_bio = behind_bio;
+	/* Keep mddev active until raid_end_bio_io() releases the barrier. */
+	percpu_ref_get(&r1_bio->mddev->active_io);
 	set_bit(R1BIO_BehindIO, &r1_bio->state);
 
 	return;
@@ -1365,7 +1383,7 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 					    mdname(mddev),
 					    conf->mirrors[r1_bio->read_disk].rdev->bdev,
 					    r1_bio->sector);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 		return;
 	}
 	mirror = conf->mirrors + rdisk;
@@ -1420,7 +1438,7 @@ static void raid1_read_request(struct mddev *mddev, struct bio *bio,
 
 err_handle:
 	atomic_dec(&mirror->rdev->nr_pending);
-	raid_end_bio_io(r1_bio);
+	raid_end_bio_io(r1_bio, NULL);
 }
 
 static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
@@ -1665,7 +1683,7 @@ static bool raid1_write_request(struct mddev *mddev, struct bio *bio,
 		}
 	}
 
-	free_r1bio(r1_bio);
+	free_r1bio(conf, r1_bio);
 	allow_barrier(conf, sector);
 
 	return false;
@@ -2586,7 +2604,7 @@ static void handle_write_finished(struct r1conf *conf, struct r1bio *r1_bio)
 	} else {
 		if (test_bit(R1BIO_WriteError, &r1_bio->state))
 			close_write(r1_bio);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -2597,6 +2615,12 @@ static void handle_read_error(struct r1conf *conf, struct r1bio *r1_bio)
 	struct mddev *mddev = conf->mddev;
 	sector_t sector;
 
+	/*
+	 * Keep the retry active until its outer barrier is released. The retry
+	 * can complete the master bio synchronously in raid1_read_request().
+	 */
+	percpu_ref_get(&mddev->active_io);
+
 	clear_bit(R1BIO_ReadError, &r1_bio->state);
 
 	bio_put(bio);
@@ -2632,6 +2656,7 @@ static void handle_read_error(struct r1conf *conf, struct r1bio *r1_bio)
 	r1_bio->state = 0;
 	raid1_read_request(mddev, bio, r1_bio->sectors, r1_bio);
 	allow_barrier(conf, sector);
+	percpu_ref_put(&mddev->active_io);
 }
 
 static void raid1d(struct md_thread *thread)
@@ -2661,7 +2686,7 @@ static void raid1d(struct md_thread *thread)
 			atomic_dec(&conf->nr_queued[idx]);
 			if (test_bit(R1BIO_WriteError, &r1_bio->state))
 				close_write(r1_bio);
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 		}
 	}
 

