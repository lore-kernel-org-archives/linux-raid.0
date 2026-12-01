Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091471;
	b=sHu3ofi/h7RxZ/fit5XflAeMUB4dlychIVGjxBjshQ/PXmhQIhNuCTry+i1pmmDj+C/n
	 +pj82LSG4rSTrjgH/1AqDmvqs0L27hY9+Sla1cMnpJ90YNA4cGzlBJs49lf8QCP8XFETo
	 ++QRDB145padzFy7UDBrtbhQprEo8NuzJ0nur7IhD/Xi/6dFtnfk1eIRajw+s1gQpSRPZ
	 ootkjNpfe90I7l6H29OrnyTimYF4ST5uCPs1VIE/0cRF4FWWe3owLR02tas7OrDDVhjwP
	 fGO/LZJQ4xJ/gSEiEj3DohtFG55M+4XnChJ71TRZi7huP1F0pnUWoimHUKMQGfkKyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091471;
	h=DMARC-Filter:DKIM-Signature:To:From:Subject:
	 Content-Transfer-Encoding:X-Mailer:X-Lms-Return-Path:Cc:Mime-Version:
	 References:Content-Type:Message-Id:X-Original-From:In-Reply-To:Date;
	bh=y/LKAwmzS/f1hRRSHoJSriYcN8/Rcs6v0XgQ56M/wr8=;
	b=2kc+EAlpKuNrJYXpJu5rTJB7QaqYXuACmEBO/+czlgjKCyoAZ9zfgciTyTxbZFm2+eR4
	 sdgIXDGfqut0HgJi179F+BT9zwLvoLfXUmqHp0MBNP2xv5rkNgGrzeAY+Xezxv2bKbrMQ
	 DI9Sl762Ncq6d8u12LwxBj08AgZ3ZAV9fSJVUOFEWuDf+2cwJ55CORv2E9dKSVbMFHGSU
	 tDx89TrBN1m3j1dG++enO2HQkgRQM+aM78jMhGv7KfHFxMHCXAl27G4Jj4IVmrHNsNQwY
	 xLEorkO/Ce5vTzFuKnVDr4X1tgCD7UebfF8DbCDuubmc/kEknXzJ3WudcwCjJB89d6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TWE1d2R1;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5485B606A32E
	for <linux-raid@vger.kernel.org>; Tue,  1 Dec 2026 02:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5485B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TWE1d2R1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796091460; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=y/LKAwmzS/f1hRRSHoJSriYcN8/Rcs6v0XgQ56M/wr8=;
 b=TWE1d2R1Rw8uvFqzXW6mJx5GJ3HQEJLih0er+0A8beA4GWR+RCnRuecZdkvWk+tIjjcaY6
 7a8TnPWjBvFHla6YqN7uUgIziQMpM3LdEI5fg7K24GQV+OMR0OmMjdI3SYb0yXvCFyaA/F
 npmafDXwY3z4RFkPV75npLExdvlUMjXG7lLPsgVRcD4IEYdYJjWeAmJz/wTvfWKmIp7Khy
 52SYrz7y56n/VWoyf/XI01YCTEKPUFwrfOP1y7BV1yKiotuVa+sC69iTrm06s0BY6ZBEyx
 WFTj35I6v2H2RNWz4euWzOkKUE/YzN8/eOfvOnP4d5x6yd4KJ1aG5Kww/QgKYQ==
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 1/2] md/raid0: support I/O polling
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5
X-Lms-Return-Path: <lba+26b0e2e42+e297a7+vger.kernel.org+changfengnan@bytedance.com>
Cc: <linux-raid@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201021717.135003-1-changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261201021717.135003-2-changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
In-Reply-To: <20261201021717.135003-1-changfengnan@bytedance.com>
Date: Tue,  1 Dec 2026 02:17:16 +0000

A RAID0 read or write that fits within one chunk maps to one member
bio. Advertise polling when all members support it and poll that clone
once per call so the upper layer can poll other members.

Use the original bio's cookie to serialize polling with clone endio.
An idle clone completes from endio. If endio races with a poller, the
poller finishes the clone after returning from the member queue.

Use interrupt completion for requests with a split or preflush, for
dm-raid I/O, and when clone allocation would need the bioset reserve.
Prevent request merging so blk-mq always publishes a queue cookie to
the polled clone.

Measured on a 2-NVMe RAID0 array (64 KiB chunk, 4 KiB random direct
io_uring, 1 thread pinned to 1 CPU, median of 3 runs, IRQ -> IOPOLL):

randread  QD1:    16,790 ->    17,184 IOPS (+2.3%),  p99  66.0 ->  65.3 us
randread  QD64:  595,129 ->   817,689 IOPS (+37.4%), p99 142.3 -> 136.2 us
randread  QD128: 820,833 -> 1,194,841 IOPS (+45.6%), p99 222.2 -> 185.3 us
randwrite QD1:   115,090 ->   136,756 IOPS (+18.8%), p99   9.9 ->   8.3 us
randwrite QD64:  550,646 ->   850,655 IOPS (+54.5%), p99 116.2 ->  90.6 us
randwrite QD128: 747,493 -> 1,202,030 IOPS (+60.8%), p99 173.1 -> 134.1 us

Member NVMe data queue interrupts dropped to 0 in all IOPOLL runs.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 drivers/md/md.c    | 81 ++++++++++++++++++++++++++++++++++++++++++++--
 drivers/md/md.h    |  3 ++
 drivers/md/raid0.c |  6 +++-
 3 files changed, 87 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a8028..6951a75a3a865 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -99,6 +99,8 @@ static int remove_and_add_spares(struct mddev *mddev,
 static void mddev_detach(struct mddev *mddev);
 static void export_rdev(struct md_rdev *rdev);
 static void md_wakeup_thread_directly(struct md_thread __rcu **thread);
+static int md_poll_bio(struct bio *bio, struct io_comp_batch *iob,
+		       unsigned int flags);
 
 /*
  * Default number of read corrections we'll attempt on an rdev
@@ -428,6 +430,13 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 		percpu_ref_put(&mddev->active_io);
 		return true;
 	}
+	/* The personality is stable while we hold active_io. */
+	if ((bio->bi_opf & REQ_POLLED) &&
+	    (!mddev->pers->supports_poll || mddev_is_dm(mddev) ||
+	     (bio->bi_opf & REQ_PREFLUSH) ||
+	     (bio_op(bio) != REQ_OP_READ && bio_op(bio) != REQ_OP_WRITE)))
+		bio_clear_polled(bio);
+
 	if (!mddev->pers->make_request(mddev, bio)) {
 		percpu_ref_put(&mddev->active_io);
 		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend)
@@ -8680,6 +8689,7 @@ const struct block_device_operations md_fops =
 {
 	.owner		= THIS_MODULE,
 	.submit_bio	= md_submit_bio,
+	.poll_bio	= md_poll_bio,
 	.open		= md_open,
 	.release	= md_release,
 	.ioctl		= md_ioctl,
@@ -9512,12 +9522,79 @@ static void md_end_clone_io(struct bio *bio)
 	percpu_ref_put(&mddev->active_io);
 }
 
+/* The upper bio's cookie serializes polling and lower completion. */
+#define MD_POLL_READY	(BLK_QC_T_NONE - 1)
+#define MD_POLL_ACTIVE	(BLK_QC_T_NONE - 2)
+
+static void md_finish_polled_clone(struct md_io_clone *io)
+{
+	io->orig_bio->bi_private = io->orig_private;
+	md_end_clone_io(&io->bio_clone);
+}
+
+static void md_end_polled_clone(struct bio *clone)
+{
+	struct md_io_clone *io = container_of(clone, struct md_io_clone, bio_clone);
+
+	/* An active poller finishes the clone after returning from bio_poll(). */
+	if (xchg(&io->orig_bio->bi_cookie, BLK_QC_T_NONE) == MD_POLL_READY)
+		md_finish_polled_clone(io);
+}
+
+void md_start_poll(struct bio *clone)
+{
+	struct md_io_clone *io = container_of(clone, struct md_io_clone, bio_clone);
+	struct bio *bio = io->orig_bio;
+
+	io->orig_private = bio->bi_private;
+	clone->bi_end_io = md_end_polled_clone;
+	/* blk-mq stores its cookie only in the first bio of a request. */
+	clone->bi_opf |= REQ_NOMERGE;
+	bio->bi_private = io;
+	/* Publish the clone to the poller that acquires the cookie. */
+	smp_store_release(&bio->bi_cookie, MD_POLL_READY);
+}
+EXPORT_SYMBOL_GPL(md_start_poll);
+
+static int md_poll_bio(struct bio *bio, struct io_comp_batch *iob,
+		       unsigned int flags)
+{
+	struct md_io_clone *io;
+	blk_qc_t cookie = MD_POLL_READY;
+	int ret;
+
+	if (!try_cmpxchg_acquire(&bio->bi_cookie, &cookie, MD_POLL_ACTIVE))
+		return 0;
+
+	io = bio->bi_private;
+	ret = bio_poll(&io->bio_clone, iob, flags | BLK_POLL_ONESHOT);
+
+	cookie = MD_POLL_ACTIVE;
+	if (try_cmpxchg_release(&bio->bi_cookie, &cookie, MD_POLL_READY))
+		return ret;
+
+	/* Endio changed the cookie to NONE and published the clone status. */
+	smp_acquire__after_ctrl_dep();
+	md_finish_polled_clone(io);
+	return ret ? ret : 1;
+}
+
 static void md_clone_bio(struct mddev *mddev, struct bio **bio)
 {
 	struct block_device *bdev = (*bio)->bi_bdev;
 	struct md_io_clone *md_io_clone;
-	struct bio *clone =
-		bio_alloc_clone(bdev, *bio, GFP_NOIO, &mddev->io_clone_set);
+	struct bio *clone = NULL;
+
+	if ((*bio)->bi_opf & REQ_POLLED) {
+		/* Forward progress of the bioset reserve must not need a poller. */
+		clone = bio_alloc_clone(bdev, *bio, GFP_NOWAIT,
+					&mddev->io_clone_set);
+		if (!clone)
+			bio_clear_polled(*bio);
+	}
+	if (!clone)
+		clone = bio_alloc_clone(bdev, *bio, GFP_NOIO,
+					&mddev->io_clone_set);
 
 	md_io_clone = container_of(clone, struct md_io_clone, bio_clone);
 	md_io_clone->orig_bio = *bio;
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da2921050..3fac4aedd1f1f 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -752,6 +752,7 @@ struct md_personality
 	struct md_submodule_head head;
 
 	bool __must_check (*make_request)(struct mddev *mddev, struct bio *bio);
+	bool supports_poll;
 	/*
 	 * start up works that do NOT require md_thread. tasks that
 	 * requires md_thread should go into start()
@@ -881,6 +882,7 @@ struct md_thread {
 struct md_io_clone {
 	struct mddev	*mddev;
 	struct bio	*orig_bio;
+	void		*orig_private;
 	unsigned long	start_time;
 	sector_t	offset;
 	unsigned long	sectors;
@@ -929,6 +931,7 @@ struct bio *mddev_bio_split_at_reshape_offset(struct mddev *mddev,
 					      unsigned int *max_sectors,
 					      struct bio_set *bs);
 void md_account_bio(struct mddev *mddev, struct bio **bio);
+void md_start_poll(struct bio *clone);
 
 extern bool __must_check md_flush_request(struct mddev *mddev, struct bio *bio);
 void md_write_metadata(struct mddev *mddev, struct md_rdev *rdev,
diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 453e8abda22ba..c88bbe5c3bb3d 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -391,7 +391,7 @@ static int raid0_set_limits(struct mddev *mddev)
 	int err;
 
 	md_init_stacking_limits(&lim);
-	lim.features |= BLK_FEAT_NOWAIT;
+	lim.features |= BLK_FEAT_NOWAIT | BLK_FEAT_POLL;
 	lim.max_hw_sectors = mddev->chunk_sectors;
 	lim.max_write_zeroes_sectors = mddev->chunk_sectors;
 	lim.max_hw_wzeroes_unmap_sectors = mddev->chunk_sectors;
@@ -596,6 +596,8 @@ static void raid0_map_submit_bio(struct mddev *mddev, struct bio *bio)
 		tmp_dev->data_offset;
 	mddev_trace_remap(mddev, bio, bio_sector);
 	mddev_check_write_zeroes(mddev, bio);
+	if (bio->bi_opf & REQ_POLLED)
+		md_start_poll(bio);
 	submit_bio_noacct(bio);
 }
 
@@ -623,6 +625,7 @@ static bool raid0_make_request(struct mddev *mddev, struct bio *bio)
 		 : sector_div(sector, chunk_sects));
 
 	if (sectors < bio_sectors(bio)) {
+		bio_clear_polled(bio);
 		bio = bio_submit_split_bioset(bio, sectors,
 					      &mddev->bio_set);
 		if (!bio)
@@ -822,6 +825,7 @@ static struct md_personality raid0_personality=
 	},
 
 	.make_request	= raid0_make_request,
+	.supports_poll	= true,
 	.run		= raid0_run,
 	.free		= raid0_free,
 	.status		= raid0_status,
-- 
2.39.5
