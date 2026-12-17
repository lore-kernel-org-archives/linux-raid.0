Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490760;
	b=yC0/fpNgihrbhfK36h2ihlWfbR+MAWu/Gl9O3oYa71S3wtnrWgiFgIaPIagax7cMKq/b
	 8rByjiX/SRTfVcP4gYwb3fvBjnj5bYsta7mbOdNpFC4xiBQ1lKrDYRlo6ujrov2oP7D7o
	 C3oCOcGRC4XE75c3rfv6lXpLfSde5NBwjJCttr04NX3McbfdGKlLbHVfKyFZ9ooge4sYE
	 b5YQx4otBO+4qdbZYNjAkDGHmAH5nSgw3IP9xUoNOMif///jypHSTnqvl3cu5WT59jJ1t
	 LCDheB7zG8LwYMG7hpo1ejWeIadud96UogD5rbat9/NpHfCdRxEbngiUZf+E7Sl54sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490760;
	h=DMARC-Filter:DKIM-Signature:Cc:From:X-Lms-Return-Path:X-Mailer:
	 Content-Type:To:X-Original-From:References:Message-Id:Mime-Version:
	 In-Reply-To:Subject:Date:Content-Transfer-Encoding;
	bh=jG9s7t4jPdHeeaDpva7QNKulvcWmWB6usClrqB4IDp0=;
	b=MHzlaQjuf7kUXBGzjQYaIXIu9SxrqnBYN2Rq1xZAFYbQvyghnUWfb7jT3Xgjj5qN6buq
	 Wm4eglEeCu4auOntx/6xrKNjskemHO32Uqx+Tg23fZz2paIrV7Ltu7JNO3IG4VkE5LvKD
	 sKcBBnBhgpQG0oZcRvfuJk2CCTqQXJJSV/YWZ+7/m7CZ4ksJ8op8HTY6g2njgmsU01utH
	 KPUGFkEwpDPT4mWw9lcpQNXatGpVU886PPu+RgO0o9j3g1yLes4vkX3H4zomK4J85UndU
	 qA1g018ENZPwgk1cdzQmVUoKSspqOotNUoWwt2Pqdltl/u7YBnrCyatwlrnlrupt7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EsmT69dV;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E71606A32D
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 06:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EsmT69dV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797490754; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jG9s7t4jPdHeeaDpva7QNKulvcWmWB6usClrqB4IDp0=;
 b=EsmT69dVBDZA/inBXSpb39+SF2qKTSdNykzuP60RdhKtdbmAbCRnUyTf0Bg2GEfDvcqOn7
 Wf0tZItL6LQzshYNga6VJnOs4AXKDr3AGbAp6b4mafPyHRKjoYrJBrGrxpxb2EZqkYLWc0
 M7VpNafR7epfxSyFUiI0P+hCzz3L00rsQvKoOef9WpjlptAKJL/VCOUXTA7hbYA2HtLKJ0
 sMSE47IbBxoGktYT5N7QHkh5JZprtB8RxwoIwmq2as+BlGjmzsci+kJJEnoDKZc5MYmsxj
 2+ElpQddARJ+IZOFXo80LXugol9b/+p4WP+k1gcDeknOSFEpG+P+G4HjEFGarw==
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, <linux-raid@vger.kernel.org>, 
	<linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b238841+35d93e+vger.kernel.org+changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Jens Axboe" <axboe@kernel.dk>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
Message-Id: <20261217065839.3994629-3-changfengnan@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261217065839.3994629-1-changfengnan@bytedance.com>
Subject: [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
Date: Thu, 17 Dec 2026 06:58:38 +0000
Content-Transfer-Encoding: 7bit

Add MD core infrastructure so bitmap-less striping personalities can
support single- and cross-chunk I/O polling without violating mempool
forward-progress, suspend, or REQ_NOWAIT splitting invariants. Because
md_submit_polled_clones() skips md_clone_bio()'s bitmap and reshape
completion hooks, supports_poll is restricted to bitmap-less striping
personalities.

Key components:
- Dedicated poll_clone_set (struct md_poll_io, with
  BIOSET_PERCPU_CACHE): initialized in md_run() only for non-DM arrays
  whose personality sets supports_poll and whose stacked queue
  advertises BLK_FEAT_POLL (so the poll bioset is not allocated for
  non-polling arrays). In level_store(), poll_clone_set is initialized
  before ->takeover() so allocation failures abort cleanly, and torn
  down on takeover failure or after ->run() if the resulting array does
  not advertise BLK_FEAT_POLL; it is also exited on __md_stop(). Polled
  clones allocate with GFP_NOWAIT from poll_clone_set so they never
  drain or block on the IRQ io_clone_set reserve.
- Suspend deadlock avoidance: when md_handle_request() sees a suspended
  array or suspend_lo..suspend_hi range while mddev->poll_enabled is
  set, defer all non-NOWAIT bios (including non-polled bios such as
  multi-bio iomap writes from the same ring owner) to suspend_defer_bios
  and flush them from __mddev_resume() and suspend abort on a dedicated
  WQ_MEM_RECLAIM workqueue (md_defer_wq; md_misc_wq cannot be reused
  because it lacks WQ_MEM_RECLAIM and is flushed by md_alloc()),
  clearing REQ_POLLED if set. This mirrors DM's queue_io() so a
  submitter that is also the sole poller of in-flight active_io never
  sleeps on sb_wait and deadlocks mddev_suspend(). Note that deferring
  rather than blocking applies to all non-NOWAIT submitters on a
  poll-enabled array (removing blocking backpressure while
  suspend_lo..suspend_hi is active), and as in DM a synchronous waiter
  such as submit_bio_wait() from the sole poller remains out of scope.
- Strict REQ_NOWAIT split semantics: md_submit_bio() keeps REQ_NOWAIT
  bios going through bio_split_to_limits(), preserving commit
  9cea62b2cbab ("block: don't allow splitting of a REQ_NOWAIT bio"),
  skipping upfront splitting only for non-NOWAIT pollable READ/WRITE
  bios.
- Lockless 1-to-N completion serialization: md_alloc_polled_clone(),
  md_free_polled_clones(), md_submit_polled_clones(), and
  md_fops.poll_bio (md_poll_bio()) manage polled clone groups.
  md_submit_polled_clones() borrows orig_bio->bi_private while in flight
  (matching dm_queue_poll_io) and orig_bio->bi_cookie (MD_POLL_READY /
  MD_POLL_ACTIVE / BLK_QC_T_NONE) serializes md_poll_bio() against
  md_end_polled_clone() so either path finishes the group exactly once
  even if a polled bio is never polled.

RAID0 is wired up in the next patch; until a personality sets
supports_poll, this commit introduces no behavioral change.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 drivers/md/md.c | 350 +++++++++++++++++++++++++++++++++++++++++++++++-
 drivers/md/md.h |  25 ++++
 2 files changed, 372 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a8028..3584c90ca4009 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -93,12 +93,16 @@ static DECLARE_WAIT_QUEUE_HEAD(resync_wait);
  * workqueue whith reconfig_mutex grabbed.
  */
 static struct workqueue_struct *md_misc_wq;
+static struct workqueue_struct *md_defer_wq;
 
 static int remove_and_add_spares(struct mddev *mddev,
 				 struct md_rdev *this);
 static void mddev_detach(struct mddev *mddev);
 static void export_rdev(struct md_rdev *rdev);
 static void md_wakeup_thread_directly(struct md_thread __rcu **thread);
+static int md_poll_bio(struct bio *bio, struct io_comp_batch *iob,
+		       unsigned int flags);
+static void md_suspend_defer_work_fn(struct work_struct *work);
 
 /*
  * Default number of read corrections we'll attempt on an rdev
@@ -393,6 +397,83 @@ static bool is_suspended(struct mddev *mddev, struct bio *bio)
 	return true;
 }
 
+static inline bool md_bio_can_poll(struct bio *bio)
+{
+	return (bio->bi_opf & REQ_POLLED) &&
+	       !(bio->bi_opf & (REQ_PREFLUSH | REQ_ATOMIC)) &&
+	       (bio_op(bio) == REQ_OP_READ || bio_op(bio) == REQ_OP_WRITE) &&
+	       bio_sectors(bio);
+}
+
+static inline bool md_bio_skip_split(struct mddev *mddev, struct bio *bio)
+{
+	return !mddev_is_dm(mddev) && md_bio_can_poll(bio) &&
+	       !(bio->bi_opf & REQ_NOWAIT);
+}
+
+static void md_defer_suspended_bio(struct mddev *mddev, struct bio *bio)
+{
+	unsigned long flags;
+
+	if (bio->bi_opf & REQ_POLLED)
+		bio_clear_polled(bio);
+	spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
+	bio_list_add(&mddev->suspend_defer_bios, bio);
+	if (!is_suspended(mddev, bio))
+		queue_work(md_defer_wq, &mddev->suspend_defer_work);
+	spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
+}
+
+static void md_kick_suspend_defer(struct mddev *mddev)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
+	if (!bio_list_empty(&mddev->suspend_defer_bios))
+		queue_work(md_defer_wq, &mddev->suspend_defer_work);
+	spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
+}
+
+static void md_suspend_defer_work_fn(struct work_struct *work)
+{
+	struct mddev *mddev = container_of(work, struct mddev,
+					   suspend_defer_work);
+	struct bio_list bios, requeue;
+	struct bio *bio;
+	unsigned long flags;
+
+	bio_list_init(&bios);
+	bio_list_init(&requeue);
+	spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
+	bio_list_merge_init(&bios, &mddev->suspend_defer_bios);
+	spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
+
+	while ((bio = bio_list_pop(&bios)) != NULL) {
+		if (is_suspended(mddev, bio)) {
+			bio_list_add(&requeue, bio);
+			continue;
+		}
+		submit_bio_noacct(bio);
+		cond_resched();
+	}
+
+	if (!bio_list_empty(&requeue)) {
+		bool retry = false;
+
+		spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
+		bio_list_merge_head(&mddev->suspend_defer_bios, &requeue);
+		bio_list_for_each(bio, &mddev->suspend_defer_bios) {
+			if (!is_suspended(mddev, bio)) {
+				retry = true;
+				break;
+			}
+		}
+		if (retry)
+			queue_work(md_defer_wq, &mddev->suspend_defer_work);
+		spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
+	}
+}
+
 bool md_handle_request(struct mddev *mddev, struct bio *bio)
 {
 check_suspended:
@@ -409,6 +490,16 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 				bio_wouldblock_error(bio);
 				return true;
 			}
+			/*
+			 * Never sleep in submitter context when polled I/O may
+			 * be in flight on this array: even a non-polled bio
+			 * (such as a multi-bio iomap write) from the sole
+			 * poller would deadlock mddev_suspend().
+			 */
+			if (READ_ONCE(mddev->poll_enabled)) {
+				md_defer_suspended_bio(mddev, bio);
+				return true;
+			}
 			wait_event(mddev->sb_wait, !is_suspended(mddev, bio));
 		}
 		if (!percpu_ref_tryget_live(&mddev->active_io))
@@ -428,6 +519,22 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 		percpu_ref_put(&mddev->active_io);
 		return true;
 	}
+	if (bio->bi_opf & REQ_POLLED) {
+		bool skipped_split = md_bio_skip_split(mddev, bio);
+
+		/* The personality is stable while we hold active_io. */
+		if (!READ_ONCE(mddev->poll_enabled) || !md_bio_can_poll(bio)) {
+			bio_clear_polled(bio);
+			if (skipped_split) {
+				bio = bio_split_to_limits(bio);
+				if (!bio) {
+					percpu_ref_put(&mddev->active_io);
+					return true;
+				}
+				bio->bi_opf &= ~REQ_NOMERGE;
+			}
+		}
+	}
 	if (!mddev->pers->make_request(mddev, bio)) {
 		percpu_ref_put(&mddev->active_io);
 		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend)
@@ -455,9 +562,11 @@ static void md_submit_bio(struct bio *bio)
 		return;
 	}
 
-	bio = bio_split_to_limits(bio);
-	if (!bio)
-		return;
+	if (!md_bio_skip_split(mddev, bio)) {
+		bio = bio_split_to_limits(bio);
+		if (!bio)
+			return;
+	}
 
 	if (mddev->ro == MD_RDONLY && unlikely(rw == WRITE)) {
 		if (bio_sectors(bio) != 0)
@@ -520,6 +629,7 @@ int mddev_suspend(struct mddev *mddev, bool interruptible)
 				percpu_ref_is_zero(&mddev->active_io));
 	if (err) {
 		percpu_ref_resurrect(&mddev->active_io);
+		md_kick_suspend_defer(mddev);
 		mutex_unlock(&mddev->suspend_mutex);
 		return err;
 	}
@@ -549,6 +659,7 @@ static void __mddev_resume(struct mddev *mddev, bool recovery_needed)
 
 	percpu_ref_resurrect(&mddev->active_io);
 	wake_up(&mddev->sb_wait);
+	md_kick_suspend_defer(mddev);
 
 	if (recovery_needed)
 		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
@@ -809,6 +920,9 @@ int mddev_init(struct mddev *mddev)
 
 	INIT_WORK(&mddev->sync_work, md_start_sync);
 	INIT_WORK(&mddev->del_work, mddev_delayed_delete);
+	spin_lock_init(&mddev->suspend_defer_lock);
+	bio_list_init(&mddev->suspend_defer_bios);
+	INIT_WORK(&mddev->suspend_defer_work, md_suspend_defer_work_fn);
 
 	return 0;
 
@@ -826,9 +940,17 @@ EXPORT_SYMBOL_GPL(mddev_init);
 
 void mddev_destroy(struct mddev *mddev)
 {
+	struct bio *bio;
+
+	cancel_work_sync(&mddev->suspend_defer_work);
+	if (WARN_ON_ONCE(!bio_list_empty(&mddev->suspend_defer_bios))) {
+		while ((bio = bio_list_pop(&mddev->suspend_defer_bios)) != NULL)
+			bio_io_error(bio);
+	}
 	bioset_exit(&mddev->bio_set);
 	bioset_exit(&mddev->sync_set);
 	bioset_exit(&mddev->io_clone_set);
+	bioset_exit(&mddev->poll_clone_set);
 	percpu_ref_exit(&mddev->active_io);
 	percpu_ref_exit(&mddev->writes_pending);
 }
@@ -4057,6 +4179,30 @@ level_show(struct mddev *mddev, char *page)
 	return ret;
 }
 
+static bool md_queue_can_poll(struct mddev *mddev, struct md_personality *pers)
+{
+	return !mddev_is_dm(mddev) && pers->supports_poll &&
+	       (mddev->gendisk->queue->limits.features & BLK_FEAT_POLL);
+}
+
+static int md_init_poll_clone_set(struct mddev *mddev,
+				  struct md_personality *pers)
+{
+	if (mddev_is_dm(mddev) || !pers->supports_poll ||
+	    bioset_initialized(&mddev->poll_clone_set))
+		return 0;
+
+	return bioset_init(&mddev->poll_clone_set, 0,
+			   offsetof(struct md_poll_io, bio_clone),
+			   BIOSET_PERCPU_CACHE);
+}
+
+static void md_exit_poll_clone_set(struct mddev *mddev)
+{
+	WRITE_ONCE(mddev->poll_enabled, false);
+	bioset_exit(&mddev->poll_clone_set);
+}
+
 static ssize_t
 level_store(struct mddev *mddev, const char *buf, size_t len)
 {
@@ -4068,6 +4214,7 @@ level_store(struct mddev *mddev, const char *buf, size_t len)
 	long level;
 	void *priv, *oldpriv;
 	struct md_rdev *rdev;
+	bool had_poll_set;
 
 	if (slen == 0 || slen >= sizeof(clevel))
 		return -EINVAL;
@@ -4139,6 +4286,13 @@ level_store(struct mddev *mddev, const char *buf, size_t len)
 		goto out_unlock;
 	}
 
+	had_poll_set = bioset_initialized(&mddev->poll_clone_set);
+	rv = md_init_poll_clone_set(mddev, pers);
+	if (rv) {
+		put_pers(pers);
+		goto out_unlock;
+	}
+
 	rdev_for_each(rdev, mddev)
 		rdev->new_raid_disk = rdev->raid_disk;
 
@@ -4147,6 +4301,8 @@ level_store(struct mddev *mddev, const char *buf, size_t len)
 	 */
 	priv = pers->takeover(mddev);
 	if (IS_ERR(priv)) {
+		if (!had_poll_set)
+			bioset_exit(&mddev->poll_clone_set);
 		mddev->new_level = mddev->level;
 		mddev->new_layout = mddev->layout;
 		mddev->new_chunk_sectors = mddev->chunk_sectors;
@@ -4244,6 +4400,10 @@ level_store(struct mddev *mddev, const char *buf, size_t len)
 		timer_delete_sync(&mddev->safemode_timer);
 	}
 	pers->run(mddev);
+	if (md_queue_can_poll(mddev, pers))
+		WRITE_ONCE(mddev->poll_enabled, true);
+	else
+		md_exit_poll_clone_set(mddev);
 	set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
 	if (!mddev->thread)
 		md_update_sb(mddev, 1);
@@ -6817,6 +6977,8 @@ int md_run(struct mddev *mddev)
 			(unsigned long long)pers->size(mddev, 0, 0) / 2);
 		err = -EINVAL;
 	}
+	if (err == 0 && md_queue_can_poll(mddev, pers))
+		err = md_init_poll_clone_set(mddev, pers);
 	if (err == 0 && pers->sync_request &&
 	    (mddev->bitmap_info.file || mddev->bitmap_info.offset)) {
 		err = md_bitmap_create(mddev);
@@ -6865,6 +7027,7 @@ int md_run(struct mddev *mddev)
 	else
 		mddev->safemode_delay = DEFAULT_SAFEMODE_DELAY;
 	mddev->in_sync = 1;
+	WRITE_ONCE(mddev->poll_enabled, md_queue_can_poll(mddev, pers));
 	smp_wmb();
 	spin_lock(&mddev->lock);
 	mddev->pers = pers;
@@ -6892,6 +7055,7 @@ int md_run(struct mddev *mddev)
 
 bitmap_abort:
 	mddev_detach(mddev);
+	md_exit_poll_clone_set(mddev);
 	if (mddev->private)
 		pers->free(mddev, mddev->private);
 	mddev->private = NULL;
@@ -7119,6 +7283,7 @@ static void __md_stop(struct mddev *mddev)
 	spin_lock(&mddev->lock);
 	mddev->pers = NULL;
 	spin_unlock(&mddev->lock);
+	md_exit_poll_clone_set(mddev);
 	if (mddev->private)
 		pers->free(mddev, mddev->private);
 	mddev->private = NULL;
@@ -8680,6 +8845,7 @@ const struct block_device_operations md_fops =
 {
 	.owner		= THIS_MODULE,
 	.submit_bio	= md_submit_bio,
+	.poll_bio	= md_poll_bio,
 	.open		= md_open,
 	.release	= md_release,
 	.ioctl		= md_ioctl,
@@ -9512,6 +9678,177 @@ static void md_end_clone_io(struct bio *bio)
 	percpu_ref_put(&mddev->active_io);
 }
 
+/* The upper bio's cookie serializes polling and lower completion. */
+#define MD_POLL_READY	(BLK_QC_T_NONE - 1)
+#define MD_POLL_ACTIVE	(BLK_QC_T_NONE - 2)
+
+static void md_finish_polled_group(struct md_poll_io *head)
+{
+	struct bio *orig_bio = head->orig_bio;
+	struct mddev *mddev = head->mddev;
+	struct md_poll_io *io, *next;
+
+	orig_bio->bi_private = head->orig_private;
+	if (head->start_time)
+		bio_end_io_acct(orig_bio, head->start_time);
+
+	for (io = head; io; io = next) {
+		next = io->poll_next;
+		bio_put(&io->bio_clone);
+	}
+
+	bio_endio(orig_bio);
+	percpu_ref_put(&mddev->active_io);
+}
+
+static void md_end_polled_clone(struct bio *clone)
+{
+	struct md_poll_io *io = container_of(clone, struct md_poll_io,
+					     bio_clone);
+	struct md_poll_io *head = io->poll_head;
+	struct bio *orig_bio = head->orig_bio;
+
+	if (likely(!head->poll_next)) {
+		if (unlikely(clone->bi_status) && !orig_bio->bi_status)
+			orig_bio->bi_status = clone->bi_status;
+	} else {
+		if (unlikely(clone->bi_status))
+			cmpxchg(&orig_bio->bi_status, 0, clone->bi_status);
+		WRITE_ONCE(io->poll_done, true);
+		if (!atomic_dec_and_test(&head->poll_remaining))
+			return;
+	}
+
+	/* An active poller finishes the group after returning from bio_poll(). */
+	if (xchg(&orig_bio->bi_cookie, BLK_QC_T_NONE) == MD_POLL_READY)
+		md_finish_polled_group(head);
+}
+
+struct md_poll_io *md_alloc_polled_clone(struct mddev *mddev,
+					 struct block_device *bdev,
+					 struct bio *orig_bio)
+{
+	struct md_poll_io *io;
+	struct bio *clone;
+
+	/*
+	 * Allocate from the dedicated poll_clone_set with GFP_NOWAIT so polled
+	 * clones never consume or block on the IRQ io_clone_set reserve.
+	 */
+	clone = bio_alloc_clone(bdev, orig_bio, GFP_NOWAIT,
+				&mddev->poll_clone_set);
+	if (!clone)
+		return NULL;
+
+	/*
+	 * Do not forward upper-layer driver flags (such as REQ_DM_POLL_LIST)
+	 * across stacking layers; clear stale gap state.
+	 */
+	clone->bi_opf &= ~REQ_DRV;
+	clone->bi_bvec_gap_bit = 0;
+	clone->bi_end_io = md_end_polled_clone;
+	clone->bi_private = NULL;
+
+	io = container_of(clone, struct md_poll_io, bio_clone);
+	io->mddev = mddev;
+	io->orig_bio = orig_bio;
+	io->poll_head = NULL;
+	io->poll_next = NULL;
+	io->poll_done = false;
+	return io;
+}
+EXPORT_SYMBOL_GPL(md_alloc_polled_clone);
+
+void md_free_polled_clones(struct md_poll_io *head)
+{
+	struct md_poll_io *io, *next;
+
+	for (io = head; io; io = next) {
+		next = io->poll_next;
+		bio_put(&io->bio_clone);
+	}
+}
+EXPORT_SYMBOL_GPL(md_free_polled_clones);
+
+void md_submit_polled_clones(struct mddev *mddev, struct bio *orig_bio,
+			     struct md_poll_io *head, unsigned int nr_clones)
+{
+	struct md_poll_io *io;
+
+	percpu_ref_get(&mddev->active_io);
+	if (blk_queue_io_stat(orig_bio->bi_bdev->bd_disk->queue))
+		head->start_time = bio_start_io_acct(orig_bio);
+	else
+		head->start_time = 0;
+
+	/*
+	 * Borrow orig_bio->bi_private while the polled group is in flight
+	 * (matching dm_queue_poll_io); md_finish_polled_group() restores it
+	 * before calling bio_endio(orig_bio).
+	 */
+	head->orig_private = orig_bio->bi_private;
+	orig_bio->bi_private = head;
+
+	if (likely(nr_clones == 1)) {
+		head->poll_head = head;
+		/* Publish the clone to the poller that acquires the cookie. */
+		smp_store_release(&orig_bio->bi_cookie, MD_POLL_READY);
+		submit_bio_noacct(&head->bio_clone);
+		return;
+	}
+
+	/*
+	 * Hold one extra reference across the submission loop: although child
+	 * ->submit_bio calls are deferred via current->bio_list,
+	 * submit_bio_noacct() can still complete a clone synchronously on
+	 * validation or fault-injection errors before queuing it.
+	 */
+	atomic_set(&head->poll_remaining, nr_clones + 1);
+	for (io = head; io; io = io->poll_next)
+		io->poll_head = head;
+	for (io = head; io; io = io->poll_next)
+		submit_bio_noacct(&io->bio_clone);
+
+	/* Publish the group before dropping the submitter's guard reference. */
+	smp_store_release(&orig_bio->bi_cookie, MD_POLL_READY);
+	if (atomic_dec_and_test(&head->poll_remaining)) {
+		if (xchg(&orig_bio->bi_cookie, BLK_QC_T_NONE) == MD_POLL_READY)
+			md_finish_polled_group(head);
+	}
+}
+EXPORT_SYMBOL_GPL(md_submit_polled_clones);
+
+static int md_poll_bio(struct bio *bio, struct io_comp_batch *iob,
+		       unsigned int flags)
+{
+	struct md_poll_io *head, *io;
+	blk_qc_t cookie = MD_POLL_READY;
+	int ret = 0;
+
+	if (!try_cmpxchg_acquire(&bio->bi_cookie, &cookie, MD_POLL_ACTIVE))
+		return 0;
+
+	head = bio->bi_private;
+	for (io = head; io; io = io->poll_next) {
+		if (!READ_ONCE(io->poll_done))
+			ret += bio_poll(&io->bio_clone, iob,
+					flags | BLK_POLL_ONESHOT);
+	}
+
+	cookie = MD_POLL_ACTIVE;
+	if (try_cmpxchg(&bio->bi_cookie, &cookie, MD_POLL_READY))
+		return ret;
+
+	/*
+	 * Conditional try_cmpxchg() is unordered on failure; pair with
+	 * md_end_polled_clone()'s xchg() before reading orig_bio->bi_status
+	 * and releasing clones.
+	 */
+	smp_mb__after_atomic();
+	md_finish_polled_group(head);
+	return ret ? ret : 1;
+}
+
 static void md_clone_bio(struct mddev *mddev, struct bio **bio)
 {
 	struct block_device *bdev = (*bio)->bi_bdev;
@@ -10791,6 +11128,10 @@ static int __init md_init(void)
 	if (!md_misc_wq)
 		goto err_misc_wq;
 
+	md_defer_wq = alloc_workqueue("md_defer", WQ_MEM_RECLAIM, 0);
+	if (!md_defer_wq)
+		goto err_defer_wq;
+
 	ret = __register_blkdev(MD_MAJOR, "md", md_probe);
 	if (ret < 0)
 		goto err_md;
@@ -10809,6 +11150,8 @@ static int __init md_init(void)
 err_mdp:
 	unregister_blkdev(MD_MAJOR, "md");
 err_md:
+	destroy_workqueue(md_defer_wq);
+err_defer_wq:
 	destroy_workqueue(md_misc_wq);
 err_misc_wq:
 	md_llbitmap_exit();
@@ -11119,6 +11462,7 @@ static __exit void md_exit(void)
 	spin_unlock(&all_mddevs_lock);
 
 	destroy_workqueue(md_misc_wq);
+	destroy_workqueue(md_defer_wq);
 	md_bitmap_exit();
 }
 
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da2921050..4bba77767dbed 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -614,6 +614,11 @@ struct mddev {
 						   * metadata and bitmap writes
 						   */
 	struct bio_set			io_clone_set;
+	struct bio_set			poll_clone_set;
+	bool				poll_enabled;
+	spinlock_t			suspend_defer_lock; /* protects suspend_defer_bios */
+	struct bio_list			suspend_defer_bios;
+	struct work_struct		suspend_defer_work;
 
 	struct work_struct event_work;	/* used by dm to report failure event */
 	mempool_t *serial_info_pool;
@@ -752,6 +757,8 @@ struct md_personality
 	struct md_submodule_head head;
 
 	bool __must_check (*make_request)(struct mddev *mddev, struct bio *bio);
+	/* Bitmap-less striping personalities only; skips bitmap/reshape hooks. */
+	bool supports_poll;
 	/*
 	 * start up works that do NOT require md_thread. tasks that
 	 * requires md_thread should go into start()
@@ -888,6 +895,18 @@ struct md_io_clone {
 	struct bio	bio_clone;
 };
 
+struct md_poll_io {
+	struct mddev		*mddev;
+	struct bio		*orig_bio;
+	void			*orig_private;
+	unsigned long		start_time;
+	struct md_poll_io	*poll_head;
+	struct md_poll_io	*poll_next;
+	atomic_t		poll_remaining;
+	bool			poll_done;
+	struct bio		bio_clone;
+};
+
 #define THREAD_WAKEUP  0
 
 #define md_wakeup_thread(thread) do {   \
@@ -929,6 +948,12 @@ struct bio *mddev_bio_split_at_reshape_offset(struct mddev *mddev,
 					      unsigned int *max_sectors,
 					      struct bio_set *bs);
 void md_account_bio(struct mddev *mddev, struct bio **bio);
+struct md_poll_io *md_alloc_polled_clone(struct mddev *mddev,
+					 struct block_device *bdev,
+					 struct bio *orig_bio);
+void md_free_polled_clones(struct md_poll_io *head);
+void md_submit_polled_clones(struct mddev *mddev, struct bio *orig_bio,
+			     struct md_poll_io *head, unsigned int nr_clones);
 
 extern bool __must_check md_flush_request(struct mddev *mddev, struct bio *bio);
 void md_write_metadata(struct mddev *mddev, struct md_rdev *rdev,
-- 
2.39.5
