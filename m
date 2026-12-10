Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892881;
	b=T0NWInDIuVKSEL6s31aLgi2MEmr1hFjCPAbhXAAvkyqoA7gPpkUS9N6WcaUpihCKTh58
	 dXM7tn5kaMhOjbw8g5uDFHrp8P4bGYQjhEzR4Iz3mhsJZtm3DTywG318hi2fAsuBgB8P0
	 hyfNU650chtdBfTtvJtjxrrjfLqDIi1xvb95jDl3QJt+99zjmdfISWmcrI4YKApIYUOqr
	 rGBAVBdlAIq6K1DvavgkaIgOaqZj3mj7J2nOcZaVKljII+cCa3+y3BVIhX1SnTMgHe9o9
	 jFpmgHvBEEgervM8IfN19Qk6SITD8RnDc1C02xN12EYf6bHYNm2Hf+POuF89RnXN9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cwd03Lrdppm+wsm0Wn89OkHRLbjoCNzOLJzr6pQnCNI=;
	b=22pp3zV5BiLjlDwWV8ay67jrOIEYSSXSVQJqktWF7jiOkt0lxZtNImcWb3P+TVjBhvnS
	 wVxBazFBqOo1atxxxlfz0jNC1UiPfP2mVxRHDz/K+4RsV5+e560vaNcP2iK4KMFUaSwM5
	 yCpM7xt5oyNSvGODPtPVPtOLulfcsALUyZ9rnnjUGnjTMh6Tm0ZvuPtxXnJkwRXP2LLWy
	 seGl+MCywpJKimCf6VPFpryiyMWiQVAa1ES1ZgQDNvGcgm7CzH9YkdoG4GToy7cugWDH7
	 OLAEKDS+ZJmay9TnlsaR/ywh65XlCiGMgbu6rjePbqJWJNFrzEgEv+UT/5RJqubzo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YclkcqNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFF4606A6AB;
	Thu, 10 Dec 2026 08:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YclkcqNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E6D1F00A15;
	Thu, 10 Dec 2026 08:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892881;
	bh=Cwd03Lrdppm+wsm0Wn89OkHRLbjoCNzOLJzr6pQnCNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YclkcqNiUit75bfJrAGHr8PdFlAh7zLtw94HHKeTM/dI/7OIlahz2F/upYJihdQmT
	 +H37PyZ76szJz0nW7W1b/hOVUWSS0rkP0XaJLRWCbsdtWmJvaMXC/IrKsqyCVOh7W2
	 LbG+MZOmdHLpKYyuMHjHIY4TQ9EwzTFK+s8b4EF6wlvXkj9kkpApukm+Rxdn0sbsQ+
	 mIeH6i7SEtenTXuBFloJqfvsbH2KxJ0zAyIUaZP+ST9ICbV5Wjoe6OvC/aOp1+ttSt
	 RDkgvlgMT1blC7/r0ks68mHlDZcIf34kI831vEK145AhcF9Gj5cvZWDfBglAnz2jtD
	 r1W6c146ANLwA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: handle discard requests in the core
Date: Thu, 10 Dec 2026 16:53:50 +0800
Message-ID: <20261210085356.413116-20-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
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

From: Yu Kuai <yukuai@fygo.io>

Discard handling currently lives in each personality even though MD
already owns request suspension, accounting, bitmap updates and
lower-device submission.

Use ->map_sector() to map both boundaries of a discard range for each
active rdev. Account the array range before walking the members so
llbitmap records RAID1 and RAID10 discards even when no member supports
discard. Treat those requests as normal writes for bitmap purposes;
discard-specific unwritten states are only meaningful for RAID4, RAID5
and RAID6.

Submit mapped operations through a small per-rdev helper. Each child bio
pins its rdev until completion, unsupported discard members are skipped
individually, and errors from submitted lower-device operations are
propagated to the parent without failing an array member.

Enter the MD write lifecycle before handling the discard. Take an
additional writes_pending reference for every submitted child so the
array cannot become clean until all direct member operations complete.

For RAID5 and RAID6, never issue native discard because it can make a
synced data area read as non-zero and leave parity inconsistent. Require
write zeroes with unmap on every active member before issuing
lower-device I/O, and report unsupported otherwise.

Normalize native RAID5 and RAID6 requests to the full-stripe size
advertised in chunk_sectors. Keep dm-raid on its existing personality
request path because its queue limits do not provide the native MD stripe
geometry used by the core handler.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md.c | 172 +++++++++++++++++++++++++++++++++++++++++++++++-
 drivers/md/md.h |   3 +
 2 files changed, 173 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 6408ad9a80a4..038444bf0915 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -391,10 +391,24 @@ static bool is_suspended(struct mddev *mddev, struct bio *bio)
 	if (bio_end_sector(bio) < READ_ONCE(mddev->suspend_lo))
 		return false;
 	return true;
 }
 
+static bool md_handle_discard_request(struct mddev *mddev, struct bio *bio);
+
+static bool md_should_handle_discard_fastpath(struct mddev *mddev)
+{
+	if (mddev_is_dm(mddev) || !mddev->pers || !mddev->pers->map_sector ||
+	    mddev->bitmap_id != ID_LLBITMAP)
+		return false;
+
+	if (!test_bit(MD_FAST_DISCARD, &mddev->flags))
+		return false;
+
+	return true;
+}
+
 bool md_handle_request(struct mddev *mddev, struct bio *bio)
 {
 check_suspended:
 	if (unlikely(md_cloned_bio(mddev, bio))) {
 		/*
@@ -426,17 +440,24 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 		 */
 		bio_io_error(bio);
 		percpu_ref_put(&mddev->active_io);
 		return true;
 	}
+
+	if (unlikely(bio_op(bio) == REQ_OP_DISCARD &&
+		     md_should_handle_discard_fastpath(mddev)) &&
+	    md_handle_discard_request(mddev, bio))
+		goto out;
+
 	if (!mddev->pers->make_request(mddev, bio)) {
 		percpu_ref_put(&mddev->active_io);
 		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend)
 			return false;
 		goto check_suspended;
 	}
 
+out:
 	percpu_ref_put(&mddev->active_io);
 	return true;
 }
 EXPORT_SYMBOL(md_handle_request);
 
@@ -9507,17 +9528,16 @@ void md_write_end(struct mddev *mddev)
 			  mddev->safemode_delay);
 }
 
 EXPORT_SYMBOL(md_write_end);
 
-/* This is used by raid0 and raid10 */
 void md_submit_discard_bio(struct mddev *mddev, struct md_rdev *rdev,
 			struct bio *bio, sector_t start, sector_t size)
 {
 	struct bio *discard_bio = NULL;
 
-	/* Discard is optional, so silently skip members that do not support it. */
+	/* Discard is optional, so silently skip unsupported members. */
 	if (unlikely(!bdev_max_discard_sectors(rdev->bdev)))
 		return;
 
 	__blkdev_issue_discard(rdev->bdev, start, size, GFP_NOIO, &discard_bio);
 	if (!discard_bio)
@@ -9691,10 +9711,158 @@ void md_account_bio(struct mddev *mddev, struct bio **bio)
 	md_account_bio_range(mddev, bio, (*bio)->bi_iter.bi_sector,
 			     bio_sectors(*bio));
 }
 EXPORT_SYMBOL_GPL(md_account_bio);
 
+static void md_end_discard_io(struct bio *bio)
+{
+	struct md_io_clone *io = bio->bi_private;
+	struct bio *parent = io->orig_bio;
+
+	if (bio->bi_status && !parent->bi_status)
+		parent->bi_status = bio->bi_status;
+
+	rdev_dec_pending(io->rdev, io->mddev);
+	md_write_end(io->mddev);
+	bio_put(bio);
+	bio_endio(parent);
+}
+
+static bool md_handle_discard_rdev(struct mddev *mddev, struct md_rdev *rdev,
+				   struct bio *parent, sector_t array_start,
+				   sector_t array_end, blk_opf_t opf)
+{
+	sector_t start = mddev->pers->map_sector(mddev, rdev, array_start);
+	sector_t end = mddev->pers->map_sector(mddev, rdev, array_end);
+	struct md_io_clone *io;
+	struct bio *bio;
+
+	if (start == MaxSector || end == MaxSector || end <= start)
+		return false;
+
+	if (opf == REQ_OP_DISCARD &&
+	    unlikely(!bdev_max_discard_sectors(rdev->bdev)))
+		return true;
+
+	bio = bio_alloc_bioset(rdev->bdev, 0, opf, GFP_NOIO,
+			       &mddev->io_clone_set);
+	io = container_of(bio, struct md_io_clone, bio_clone);
+	io->rdev = rdev;
+	io->mddev = mddev;
+	io->orig_bio = parent;
+
+	bio->bi_private = io;
+	bio->bi_end_io = md_end_discard_io;
+	bio->bi_iter.bi_sector = start;
+	bio->bi_iter.bi_size = (end - start) << SECTOR_SHIFT;
+
+	atomic_inc(&rdev->nr_pending);
+	md_write_inc(mddev, bio);
+	bio_inc_remaining(parent);
+	bio_clone_blkg_association(bio, parent);
+	mddev_trace_remap(mddev, bio, array_start);
+	submit_bio_noacct(bio);
+	return true;
+}
+
+static bool md_handle_discard_range(struct mddev *mddev, struct bio *bio,
+				    sector_t array_start, sector_t array_end,
+				    blk_opf_t opf)
+{
+	struct md_rdev *rdev;
+	bool handled = false;
+
+	md_account_bio_range(mddev, &bio, array_start, array_end - array_start);
+	if (opf == REQ_OP_DISCARD && test_bit(MD_NO_DISCARD, &mddev->flags)) {
+		bio->bi_status = BLK_STS_NOTSUPP;
+		bio_endio(bio);
+		return true;
+	}
+
+	rdev_for_each_active(rdev, mddev)
+		handled |= md_handle_discard_rdev(mddev, rdev, bio, array_start,
+						  array_end, opf);
+
+	if (!handled) {
+		md_end_clone_io_result(bio, MD_BITMAP_DISCARD_FAILED);
+		return false;
+	}
+
+	bio_endio(bio);
+	return true;
+}
+
+static bool md_handle_raid56_discard(struct mddev *mddev, struct bio *bio)
+{
+	sector_t stripe_sectors =
+		bdev_get_queue(bio->bi_bdev)->limits.chunk_sectors;
+	sector_t array_start, array_end;
+
+	if (WARN_ON_ONCE(!stripe_sectors)) {
+		bio_io_error(bio);
+		return true;
+	}
+
+	array_start = roundup(bio->bi_iter.bi_sector, stripe_sectors);
+	array_end = rounddown(bio_end_sector(bio), stripe_sectors);
+	if (array_start >= array_end) {
+		bio_endio(bio);
+		return true;
+	}
+
+	/*
+	 * Never issue REQ_OP_DISCARD to a RAID56 member. It can make a
+	 * synced data area read as non-zero, leaving the parity stripe
+	 * inconsistent. Use write zeroes with unmap.
+	 */
+	if (!test_bit(MD_HAS_WRITE_ZEROES, &mddev->flags)) {
+		md_account_bio_range(mddev, &bio, array_start,
+				     array_end - array_start);
+		md_mark_discard_unsupported(bio);
+		bio->bi_status = BLK_STS_NOTSUPP;
+		bio_endio(bio);
+		return true;
+	}
+
+	if (!md_handle_discard_range(mddev, bio, array_start, array_end,
+				     REQ_OP_WRITE_ZEROES))
+		bio_endio(bio);
+	return true;
+}
+
+static bool md_handle_discard_request(struct mddev *mddev, struct bio *bio)
+{
+	bool handled;
+
+	if (unlikely(bio->bi_opf & REQ_PREFLUSH) &&
+	    md_flush_request(mddev, bio))
+		return true;
+
+	if (!bio_sectors(bio)) {
+		bio_endio(bio);
+		return true;
+	}
+
+	if ((raid_is_456(mddev) || mddev->level == ID_RAID10) &&
+	    mddev->reshape_position != MaxSector) {
+		bio_endio(bio);
+		return true;
+	}
+
+	md_write_start(mddev, bio);
+	if (raid_is_456(mddev))
+		handled = md_handle_raid56_discard(mddev, bio);
+	else
+		handled = md_handle_discard_range(mddev, bio,
+						  bio->bi_iter.bi_sector,
+						  bio_end_sector(bio),
+						  REQ_OP_DISCARD);
+	md_write_end(mddev);
+
+	return handled;
+}
+
 /* md_allow_write(mddev)
  * Calling this ensures that the array is marked 'active' so that writes
  * may proceed without blocking.  It is important to call this before
  * attempting a GFP_KERNEL allocation while holding the mddev lock.
  * Must be called with mddev_lock held.
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 3ef5434a8d65..0bd7387e4b83 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -348,10 +348,11 @@ struct md_cluster_operations;
  * @MD_FAILLAST_DEV: Allow last rdev to be removed.
  * @MD_SERIALIZE_POLICY: Enforce write IO is not reordered, just used by raid1.
  * @MD_DM_SUSPENDING: This DM raid device is suspending.
  * @MD_HAS_WRITE_ZEROES: All active members support write zeroes with unmap.
  * @MD_NO_DISCARD: No active member supports discard.
+ * @MD_FAST_DISCARD: Use the core fast discard path for this personality.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
  */
 enum mddev_flags {
 	MD_ARRAY_FIRST_USE,
@@ -370,10 +371,11 @@ enum mddev_flags {
 	MD_FAILLAST_DEV,
 	MD_SERIALIZE_POLICY,
 	MD_DM_SUSPENDING,
 	MD_HAS_WRITE_ZEROES,
 	MD_NO_DISCARD,
+	MD_FAST_DISCARD,
 };
 
 enum mddev_sb_flags {
 	MD_SB_CHANGE_DEVS,		/* Some device status has changed */
 	MD_SB_CHANGE_CLEAN,	/* transition to or from 'clean' */
@@ -895,10 +897,11 @@ struct md_thread {
 	void			*private;
 };
 
 struct md_io_clone {
 	struct mddev	*mddev;
+	struct md_rdev	*rdev;
 	struct bio	*orig_bio;
 	unsigned long	start_time;
 	sector_t	offset;
 	unsigned long	sectors;
 	enum stat_group	rw;
-- 
2.51.0
