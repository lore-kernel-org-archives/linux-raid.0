Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308322;
	b=cnO3/GndL26P7J3t4fq1cCWNfB+2kyARzLhZjmXyaV5TIa03MhMQu9Y3iC5SpIFmZpun
	 lWXGwYD83Wjphw/dLhjj+0kCRCRJG0PUDagWGGCWKlJKxqdz0xhLgKOwq1zWOIQiYK+wm
	 UqeXzQ7zWH61G6GiL79D1qITI0T7X1jKRydfV4Llqx+wAHtTJwIAbhuJwF5DbMCPKgM3N
	 vmn+3pFzJ9YaAr+S5TzYHpTwVNKG+qI1tla4UAYqkkTBANWtPTjL1RYuxTlvWIBgPDGiw
	 vZk5DPWW+HBOe0NY1MwfV6d8XcMMLopwR3lv7U1nDk1LJGml1VGMqC5xkvt+yK+XKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308322;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zcpbokZYlBbXjbDLzx41uKIFuoVvPetCqP8LCLAWtzc=;
	b=mx330CFthftZcc5Z1bxyYMVig5HVFYn35Q6/Ihz2/TrMRlv56ABeklEERZiCttzr182h
	 D1+i0xqMxsFK0PusfhmEyAj0K9TulKUgP3kWwXWeP3rkBOA5jx6fVrxQYMwZJwz/b/aup
	 JE/JGi5AKDL2hqHFRR2dOIljjIxbYFRK3j84v03Gk0jpdE5sRsUNd1QTOXGR0+4+KaiyQ
	 DdUUPaECSohR3htSwTjjhcNA+IgQYmTcUuRDaSyApGktAJgknYn5fj8AWGnxTl8m2k126
	 d/fSxMmwG49e7x5TZ/LIz69YElOOqIMIuPM8wz4XM6UxA8StAVgSD6zy1joB6Wxdi4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=E5h7zMyZ;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA46B606A327
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA46B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=E5h7zMyZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798308319; x=1798567519;
	bh=zcpbokZYlBbXjbDLzx41uKIFuoVvPetCqP8LCLAWtzc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E5h7zMyZPRDFrp4CnPpqErg0K5u4UKROdSkCYFvIFGG2g47rpyTPDKEzvo2bVcwHs
	 zGrXCZ2gUa8/bJ+Pc13DsMyCD7zR4B7mh3maWpE00LH9G8mFZtZrqtYvq8y+W1IBup
	 epET1HaaQ1A/ybdJi3jk00osFScbpqgcYjrd9ecB5MuqQoWsZMH3k1sZgFsFrcal1J
	 b+5jI1TkHst3jO0KbC4LB4GIzfPrtGDFmkaGoMklNM7BLlM6JdC2diVhcV5V6N1a5e
	 PWC6dXV10knK+IViyQbsD/G/jTyaAbeEo4UsjY94wtS+bph6hvmNhW85NOM5j5VN+M
	 luOFQDBz24+rQ==
X-Pm-Submission-Id: 4jxVrF0pmXz2Sd45
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Goldwyn Rodrigues <rgoldwyn@suse.com>,
	NeilBrown <neil@brown.name>,
	Mykola Marzhan <mykola@meshstor.io>,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	Nigel Croxon <ncroxon@redhat.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH v2 3/3] md/md-bitmap: flush all members before clearing bits
Date: Sat, 26 Dec 2026 18:05:02 +0000
Message-ID: <20261226180502.1118456-4-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226180502.1118456-1-mc@raidlab.org>
References: <20261226180502.1118456-1-mc@raidlab.org>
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

The daemon clears the bit of a chunk 5 to 16 seconds after the last
write to it, but the data can still be in the volatile cache of a
member. The bitmap page is written with a preflush, but this only
flushes the member that the page goes to.

If the power fails when one member has the new page and another one is
still flushing, the second one loses the data. The bitmap of the first
one is clean, so nothing is resynced. The members differ and the array
is reported as clean.

Flush all members after the daemon has set counters to 1. The next run
clears these counters only if all flushes have succeeded. If a flush is
still running, the daemon does nothing until its next run, so a slow
flush doesn't block the array.

A member that fails its flush is marked as failed, like after a failed
superblock write.

While there are bits to clear, each member with a volatile cache gets
one more flush every 5 seconds. Stopping an array waits for these
flushes.

Fixes: 32a7627cf3a3 ("[PATCH] md: optimised resync using Bitmap based intent logging")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Reproducer, mismatch_cnt is 128 without the series and 0 with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 128 > $d/size; echo 1 > $d/memory_backed
    echo 32 > $d/cache_size; echo 1 > $d/power
  done
  # n1 needs 3 s for a flush
  dmsetup create slow --table "0 $(blockdev --getsz /dev/n1) \
    delay /dev/n1 0 0 /dev/n1 0 0 /dev/n1 0 3000"
  mdadm -CR /dev/md0 -l1 -n2 --assume-clean -b internal \
    --bitmap-chunk=64K /dev/n0 /dev/mapper/slow

  # keep the array busy with one other block
  while dd if=/dev/zero of=/dev/md0 bs=4k count=1 seek=9999 \
    oflag=direct status=none; do sleep 0.05; done 2>/dev/null &
  sleep 22
  dd if=/dev/urandom of=/dev/md0 bs=4k count=1 oflag=direct

  # wait until n0 has the page with the cleared bit
  dirty() { mdadm -X /dev/n0 | sed -n 's/.* \([0-9]*\) dirty.*/\1/p'; }
  sleep 1; n=$(dirty)
  for i in $(seq 200); do [ "$(dirty)" -lt $n ] && break; sleep 0.1; done

  # power failure
  echo 0 > n0/power; echo 0 > n1/power
  kill %1; wait
  until mdadm --stop /dev/md0; do sleep 1; done
  dmsetup remove slow

  echo 1 > n0/power; echo 1 > n1/power
  mdadm --assemble /dev/md0 /dev/n0 /dev/n1
  mdadm --wait /dev/md0
  echo check > /sys/block/md0/md/sync_action
  mdadm --wait /dev/md0
  cat /sys/block/md0/md/mismatch_cnt

 drivers/md/md-bitmap.c | 85 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 84 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 6c3b84a67677..723d300c177a 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -206,6 +206,10 @@ struct bitmap {
 
 	/* pending writes to the bitmap file */
 	atomic_t pending_writes;
+	/* flushes in flight to the members */
+	atomic_t pending_flushes;
+	/* false if one of them failed, read it when none is in flight */
+	bool members_flushed;
 	wait_queue_head_t write_wait;
 	wait_queue_head_t overflow_wait;
 	wait_queue_head_t behind_wait;
@@ -499,6 +503,60 @@ static void write_sb_page(struct bitmap *bitmap, unsigned long pg_index,
 	} while (wait && md_super_wait(mddev) < 0);
 }
 
+static void end_member_flush(struct bio *bio)
+{
+	struct md_rdev *rdev = bio->bi_private;
+	struct mddev *mddev = rdev->mddev;
+	struct bitmap *bitmap = mddev->bitmap;
+
+	if (bio->bi_status) {
+		pr_err("%s: flush of %pg failed, error %d\n", mdname(mddev),
+		       rdev->bdev, blk_status_to_errno(bio->bi_status));
+		/* two members can fail at the same time */
+		WRITE_ONCE(bitmap->members_flushed, false);
+		md_error(mddev, rdev);
+	}
+
+	bio_put(bio);
+	rdev_dec_pending(rdev, mddev);
+	/* the bitmap and the mddev can be freed after this */
+	atomic_dec_and_wake_up(&bitmap->pending_flushes);
+}
+
+/*
+ * Send a flush to every member. Once all of them have succeeded, the data of
+ * every chunk whose counter is 1 now is on non-volatile storage.
+ */
+static void bitmap_flush_members(struct bitmap *bitmap)
+{
+	struct mddev *mddev = bitmap->mddev;
+	struct md_rdev *rdev = NULL;
+
+	bitmap->members_flushed = true;
+	atomic_set(&bitmap->pending_flushes, 1);
+
+	while ((rdev = next_active_rdev(rdev, mddev)) != NULL) {
+		struct bio *bio = bio_alloc_bioset(rdev->bdev, 0,
+						   REQ_OP_WRITE | REQ_PREFLUSH,
+						   GFP_NOIO, &mddev->sync_set);
+
+		atomic_inc(&rdev->nr_pending);
+		atomic_inc(&bitmap->pending_flushes);
+		bio->bi_private = rdev;
+		bio->bi_end_io = end_member_flush;
+		submit_bio(bio);
+	}
+
+	atomic_dec_and_wake_up(&bitmap->pending_flushes);
+}
+
+static void bitmap_wait_flushes(struct bitmap *bitmap)
+{
+	/* the acquire pairs with atomic_dec_and_wake_up() */
+	wait_var_event(&bitmap->pending_flushes,
+		       !atomic_read_acquire(&bitmap->pending_flushes));
+}
+
 static void md_bitmap_file_kick(struct bitmap *bitmap);
 
 #ifdef CONFIG_MD_BITMAP_FILE
@@ -1516,6 +1574,7 @@ static void bitmap_daemon_work(struct mddev *mddev)
 	unsigned long nextpage;
 	sector_t blocks;
 	struct bitmap_counts *counts;
+	bool flushed, need_flush = false;
 
 	/* Use a mutex to guard daemon_work against
 	 * bitmap_destroy.
@@ -1535,6 +1594,18 @@ static void bitmap_daemon_work(struct mddev *mddev)
 		mddev_set_timeout(mddev, MAX_SCHEDULE_TIMEOUT, true);
 		goto done;
 	}
+
+	/*
+	 * If a member is still flushing, leave everything as it is: a counter
+	 * set to 1 now would be taken as covered by that flush in the next run.
+	 *
+	 * The acquire pairs with atomic_dec_and_wake_up() in end_member_flush():
+	 * members_flushed is final once no flush is in flight.
+	 */
+	if (atomic_read_acquire(&bitmap->pending_flushes))
+		goto done;
+	flushed = bitmap->members_flushed;
+	bitmap->members_flushed = false;
 	bitmap->allclean = 1;
 
 	mddev_add_trace_msg(bitmap->mddev, "md bitmap_daemon_work");
@@ -1594,7 +1665,8 @@ static void bitmap_daemon_work(struct mddev *mddev)
 		 * lost the data with its write cache, so a degraded array
 		 * keeps the counters, and a recovery copies the chunks.
 		 */
-		if (*bmc == 1 && !bitmap->need_sync && !mddev->degraded) {
+		if (*bmc == 1 && !bitmap->need_sync && !mddev->degraded &&
+		    flushed) {
 			/* We can clear the bit */
 			*bmc = 0;
 			md_bitmap_count_page(counts, block, -1);
@@ -1603,10 +1675,16 @@ static void bitmap_daemon_work(struct mddev *mddev)
 			*bmc = 1;
 			md_bitmap_set_pending(counts, block);
 			bitmap->allclean = 0;
+			need_flush = true;
 		}
 	}
 	spin_unlock_irq(&counts->lock);
 
+	/* no flush if the counters are kept anyway, or if it can only fail */
+	if (need_flush && !mddev->degraded &&
+	    !test_bit(MD_BROKEN, &mddev->flags))
+		bitmap_flush_members(bitmap);
+
 	md_bitmap_wait_writes(bitmap);
 	/* Now start writeout on any page in NEEDWRITE that isn't DIRTY.
 	 * DIRTY pages need to be written by bitmap_unplug so it can wait
@@ -2021,10 +2099,13 @@ static void bitmap_flush(struct mddev *mddev)
 	 * that can be
 	 */
 	sleep = mddev->bitmap_info.daemon_sleep * 2;
+	bitmap_wait_flushes(bitmap);
 	bitmap->daemon_lastrun -= sleep;
 	bitmap_daemon_work(mddev);
+	bitmap_wait_flushes(bitmap);
 	bitmap->daemon_lastrun -= sleep;
 	bitmap_daemon_work(mddev);
+	bitmap_wait_flushes(bitmap);
 	bitmap->daemon_lastrun -= sleep;
 	bitmap_daemon_work(mddev);
 	if (mddev->bitmap_info.external)
@@ -2119,6 +2200,7 @@ static void bitmap_destroy(struct mddev *mddev)
 		mddev_destroy_serial_pool(mddev, NULL);
 
 	mutex_lock(&mddev->bitmap_info.mutex);
+	bitmap_wait_flushes(bitmap);
 	spin_lock(&mddev->lock);
 	mddev->bitmap = NULL; /* disconnect from the md device */
 	spin_unlock(&mddev->lock);
@@ -2157,6 +2239,7 @@ static struct bitmap *__bitmap_create(struct mddev *mddev, int slot)
 
 	spin_lock_init(&bitmap->counts.lock);
 	atomic_set(&bitmap->pending_writes, 0);
+	atomic_set(&bitmap->pending_flushes, 0);
 	init_waitqueue_head(&bitmap->write_wait);
 	init_waitqueue_head(&bitmap->overflow_wait);
 	init_waitqueue_head(&bitmap->behind_wait);
-- 
2.53.0

