Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.229.205.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084552;
	b=Y/voE+pauWEAK5GCOXb3ywjXrS2NJ2fCEFNRR7ru7zWXT/SWHZuppj4HmRNf2xHAKY4z
	 Zau2c58zA/OCcF7nweD6C1+4eOYKlCqYFVYz01yugeTnK3rg2gBq6xNf2jBggo9LLN3gH
	 qyFlqa9EmykoiLdXVisiIoeoskA4J2cVEukcEBqoyGugecNntteZHtCKM6p5rlk1D7ml5
	 pVDKoFyUY2Nbq3YIC1mNnbkC3UIeOPzS6qIvE2fYyI5uKMSb7NzDlamyzyqqF1qJUD8cS
	 nlq5775p/HRPIGNk9n7iZLz7M72C7WCf46GUq9BctEObRGudiONX+dUjuwd+O2CFjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084552;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YV74TFzOYhcMiwioe4qA5TSlhFFatAEwu8jHjTxGlFM=;
	b=mfkj4XFBtspB9PWwPy6xyVQiHor9q8KZKlU/R/onX6ZAedQlsoGw3gA0rTKxWznkycGo
	 qw3GQAtKNLx0X5kfmoJJ/0KQCUCAc1IKbUMmp8KHULuMW4ioIKAnOJGKo6d98wG8Lcc0V
	 JtSX992ZqaJcZPVBk48G9QMbUNbLB+aBl+AAB5e9nkMc74w474ZXy8f65Iuglxg7ZJhNK
	 2Q8s/cE+lkqNtE6lN3rEXr7vwbrKTUVmIQ5GboPbT0Xm39ni9hlDtJ2DIXOZtFIJknvYn
	 rBAVJUITvUJ7v1FRSXagtgpTVRNh2oQXBeThw3cx/vsSdouqbfcB913S/ejeotn4EIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.229.205.26
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.229.205.26])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02944606A31A;
	Thu, 24 Dec 2026 03:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02944606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=YV74TFzOYh
	cMiwioe4qA5TSlhFFatAEwu8jHjTxGlFM=; b=C3LhK5PEjzUiiZ6BOJLrKvsE0G
	qpxR/HR0dXArpaXw9z/ClKgpVE+p6GuQX8fPy41O4pZA9WPuu1DU/v0aGFvf1jtD
	zr7GXyLeX8GqD9eN0kyeuK0qJSfuLzFAPglUUqNDtURiZun5nZF0walvoBgXcVgi
	oT1byuOL22b45ewIQ=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4210:5445:a869:3954:9085:d12])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGrOinlyxrE5EvAA--.14654S2;
	Thu, 24 Dec 2026 11:55:20 +0800 (CST)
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
Subject: [PATCH] md/raid1: finish cleanup before completing master bio
Date: Thu, 24 Dec 2026 11:55:14 +0800
Message-Id: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkAGrOinlyxrE5EvAA--.14654S2
X-Coremail-Antispam: 1UD129KBjvJXoWxtw1DZw43uw4UAF1fWF4fAFb_yoW7tr47p3
	yUGFZakrWDJFW3Xr4DtFsrWFySgr1FqFW5A3yxWFWUC3ZIyas8K3WUW34FgryrCry3CF17
	Za4kJ3y7urW7WFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEjI4l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUruc_UUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUREWsr3wJOoAAAs3

md_account_bio() keeps active_io held until the master bio is completed.
In raid_end_bio_io(), the master bio is completed before free_r1bio() and
allow_barrier(). A concurrent STOP_ARRAY can therefore observe active_io
reaching zero and free r1conf while the RAID1 endio path still uses it.
raid1_end_read_request() also drops the rdev pending reference after
completing the master bio.

Move r1bio cleanup, barrier release, and the rdev pending decrement before
completing the master bio. This leaves no RAID1 configuration access after
the completion can wake mddev_suspend().

Write-behind can complete the master bio before all mirror I/Os finish.
Hold an additional active_io reference from successful behind-bio
allocation until raid_end_bio_io() has cleaned up the r1bio. Also release a
completed mirror bio before the final r1bio cleanup.

Fixes: b39f35ebe86d ("md: don't quiesce in mddev_suspend()")
Reported-by: syzbot+416311018c932b08e583@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=416311018c932b08e583
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/md/raid1.c | 63 ++++++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 42 insertions(+), 21 deletions(-)

--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -318,38 +318,54 @@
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
-
 	free_r1bio(r1_bio);
 	/*
 	 * Wake up any possible resync thread that waits for the device
 	 * to go idle.  All I/Os, even write-behind writes, are done.
 	 */
 	allow_barrier(conf, sector);
+	if (rdev)
+		rdev_dec_pending(rdev, mddev);
+
+	/*
+	 * Completing the master bio can drop the last active_io reference
+	 * and let the stop path free conf.  Do not access conf after this point.
+	 */
+	if (!returned)
+		call_bio_endio(bio, uptodate);
+
+	/*
+	 * Write-behind completes the master bio before all mirror I/Os are
+	 * done, so keep mddev active until this r1bio is cleaned up.
+	 */
+	if (behind)
+		percpu_ref_put(&mddev->active_io);
 }
 
 /*
@@ -418,8 +434,7 @@
 	}
 
 	if (uptodate) {
-		raid_end_bio_io(r1_bio);
-		rdev_dec_pending(rdev, conf->mddev);
+		raid_end_bio_io(r1_bio, rdev);
 	} else {
 		/*
 		 * oops, read error:
@@ -462,7 +477,7 @@
 		if (test_bit(R1BIO_MadeGood, &r1_bio->state))
 			reschedule_retry(r1_bio);
 		else
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -561,7 +576,7 @@
 					 " %llu-%llu\n",
 					 (unsigned long long) mbio->bi_iter.bi_sector,
 					 (unsigned long long) bio_end_sector(mbio) - 1);
-				call_bio_endio(r1_bio);
+				call_bio_endio(r1_bio->master_bio, true);
 			}
 		}
 	} else if (test_bit(MD_SERIALIZE_POLICY, &rdev->mddev->flags))
@@ -569,14 +584,14 @@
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
@@ -1261,6 +1276,12 @@
 	bio_copy_data(behind_bio, bio);
 skip_copy:
 	r1_bio->behind_master_bio = behind_bio;
+	/*
+	 * The master bio may be completed before all write-behind I/Os.
+	 * Keep mddev active until raid_end_bio_io() cleans up the r1bio.
+	 * The master bio already holds an active_io reference here.
+	 */
+	percpu_ref_get(&r1_bio->mddev->active_io);
 	set_bit(R1BIO_BehindIO, &r1_bio->state);
 
 	return;
@@ -1365,7 +1386,7 @@
 					    mdname(mddev),
 					    conf->mirrors[r1_bio->read_disk].rdev->bdev,
 					    r1_bio->sector);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 		return;
 	}
 	mirror = conf->mirrors + rdisk;
@@ -1420,7 +1441,7 @@
 
 err_handle:
 	atomic_dec(&mirror->rdev->nr_pending);
-	raid_end_bio_io(r1_bio);
+	raid_end_bio_io(r1_bio, NULL);
 }
 
 static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
@@ -2586,7 +2607,7 @@
 	} else {
 		if (test_bit(R1BIO_WriteError, &r1_bio->state))
 			close_write(r1_bio);
-		raid_end_bio_io(r1_bio);
+		raid_end_bio_io(r1_bio, NULL);
 	}
 }
 
@@ -2661,7 +2682,7 @@
 			atomic_dec(&conf->nr_queued[idx]);
 			if (test_bit(R1BIO_WriteError, &r1_bio->state))
 				close_write(r1_bio);
-			raid_end_bio_io(r1_bio);
+			raid_end_bio_io(r1_bio, NULL);
 		}
 	}
 

