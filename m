Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892871;
	b=HhRw3mKrS1LPA7ffFeF9C1qC+LtEOqiw4ZlIV1g3qa7SaOXGa4kq/v2ACLHMn4BEWQZg
	 gGjnsDl894ybHHXvD5ew+P9p2Vun5xC9O4CI4s5mWZpkey5UFGIvB/cVURl26q1BE97Kb
	 ED08TMMQDsgBeDKb7Hvy59vCiJPNtx7jjh+ghqCKq4ryHJPhFeEEB8BjAJb4iITvzIDI1
	 1On9beQd7k7PW6dx1h+PJ6zF6xsOiLyO2v2hdOLUQPE/SIcV2e95L+4+SxSaERki7Ep/j
	 vzCyR5jtqQL38Aw45Y5CBC+fUBhTP2B5p7KA6s6sJq5WfJKEBrYMRBc2bNsetoZ/mvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dg+LNf0vbGtpiej4yrAJ3iKZY4zeXMiVMke04A/04vQ=;
	b=dc1Yx10a1xYaTYE6cYyJeFx3q9WH+9m0792UWBpu1bS0JWHo+I2oEtpR61aAU9r43Vk5
	 rJdZkbDBcM6DtGVWKc4xscXUKoeZTjsUwFGvkuwwhGc5/IrdSJZFW6yV9SsUQ9hCS5jxX
	 lgl1+IGkRwYaEGIi/r3CPsvj0bFip9177guOWOgZJ9lzrRRjQJVL7KHMYo6zjDI4syNQg
	 4S7BFAfMbvaN7myziUlDzBlA+o6MUSpypD19Vl5aiZ3xS1TMixSpBRJC5A7Jqwx36OWXd
	 trlvqdi4aQJQJBxr6WduK76OBLy9ozaTxrTJdU0r7fbXJa4XDZ4eHduqqdMyHZR/eLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa9URy3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16175606A69E;
	Thu, 10 Dec 2026 08:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa9URy3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA1F1F00A14;
	Thu, 10 Dec 2026 08:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892870;
	bh=Dg+LNf0vbGtpiej4yrAJ3iKZY4zeXMiVMke04A/04vQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aa9URy3WBYzIgLNOeQmh2lkm79VX5oMP3YCKRQa4pwTAVceLL3M0YSUJEPiQpUD/r
	 ZPXNFSskYvTR2UKf8wE+3x1tkbu9I5F5dpZ0bk7TcSrLUOxp/rgclcs1wy3mNWAmyY
	 0NoqQdvcjYcNfEGidiLA1K0qD+jPnqXpu80bs6xbX+p6xB0Upr1u/suMP2JSjWP4Oo
	 ManWwqiyqe3Q6/MB7W3Gwh/Rk8D5/nD16XguOuuukkdOzYiKogD0uOUH8uzhZXXs6F
	 AW6red2xEktFUi8WmAgw3kpGIRFxVzB2Ss5pswthbapX+t0lf6w8GGJmbbDfTFFtvt
	 Osn3DRjf3y0ZA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid5: handle llbitmap discard without write zeroes
Date: Thu, 10 Dec 2026 16:53:45 +0800
Message-ID: <20261210085356.413116-15-yukuai@kernel.org>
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

llbitmap can mark a region clean-unwritten only when all member devices
guarantee zero data after an unmap. If a member lacks
write-zeroes-with-unmap, issuing discard would leave the data and parity
state ambiguous.

For llbitmap arrays, check all active members before processing discard.
Use REQ_OP_WRITE_ZEROES without REQ_NOUNMAP when supported. If support is
missing, do not issue member I/O and complete through the bitmap path,
marking clean chunks CleanUnwritten and keeping unwritten chunks
Unwritten; other affected chunks become NeedSyncUnwritten. Keep the
existing start-time discard transition for RAID1 and RAID10.

A discard may cover multiple stripes, so a zeroing request can modify part
of the range before another stripe fails. Treating that completion as an
unsupported request could preserve clean parity for partially modified
data. Pass explicit success, unsupported, and failed results to bitmap
discard callbacks. Convert successful ranges to CleanUnwritten, preserve
the no-I/O unsupported behavior, and conservatively mark failed ranges
NeedSyncUnwritten, except for ranges that were Unwritten, which stay
Unwritten so an unmap without write zeroes does not force a needless
parity rebuild. Keep existing discard handling for other arrays.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-bitmap.c   |  9 ++++++-
 drivers/md/md-bitmap.h   | 15 +++++++++++-
 drivers/md/md-llbitmap.c | 53 ++++++++++++++++++++++++++++++++++++++--
 drivers/md/md.c          | 37 ++++++++++++++++++++++------
 drivers/md/raid5.c       | 39 ++++++++++++++++++++---------
 5 files changed, 130 insertions(+), 23 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..8535e48926af 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -1781,10 +1781,17 @@ static void bitmap_end_write(struct mddev *mddev, sector_t offset,
 		else
 			sectors = 0;
 	}
 }
 
+static void bitmap_end_discard(struct mddev *mddev, sector_t offset,
+			       unsigned long sectors,
+			       enum md_bitmap_discard_result result)
+{
+	bitmap_end_write(mddev, offset, sectors);
+}
+
 static bool __bitmap_start_sync(struct bitmap *bitmap, sector_t offset,
 				sector_t *blocks, bool degraded)
 {
 	bitmap_counter_t *bmc;
 	bool rv = false;
@@ -3095,11 +3102,11 @@ static struct bitmap_operations bitmap_ops = {
 	.wait_behind_writes	= bitmap_wait_behind_writes,
 
 	.start_write		= bitmap_start_write,
 	.end_write		= bitmap_end_write,
 	.start_discard		= bitmap_start_write,
-	.end_discard		= bitmap_end_write,
+	.end_discard		= bitmap_end_discard,
 
 	.start_sync		= bitmap_start_sync,
 	.end_sync		= bitmap_end_sync,
 	.cond_end_sync		= bitmap_cond_end_sync,
 	.close_sync		= bitmap_close_sync,
diff --git a/drivers/md/md-bitmap.h b/drivers/md/md-bitmap.h
index bd413c501146..6cb4294c0479 100644
--- a/drivers/md/md-bitmap.h
+++ b/drivers/md/md-bitmap.h
@@ -79,10 +79,23 @@ struct md_bitmap_stats {
 };
 
 typedef void (md_bitmap_fn)(struct mddev *mddev, sector_t offset,
 			    unsigned long sectors);
 
+enum md_bitmap_discard_result {
+	MD_BITMAP_DISCARD_SUCCESS,
+	MD_BITMAP_DISCARD_UNSUPPORTED,
+	MD_BITMAP_DISCARD_FAILED,
+};
+
+typedef void (md_bitmap_end_discard_fn)(struct mddev *mddev,
+					sector_t offset,
+					unsigned long sectors,
+					enum md_bitmap_discard_result result);
+
+void md_mark_discard_unsupported(struct bio *bio);
+
 struct bitmap_operations {
 	struct md_submodule_head head;
 
 	bool (*enabled)(void *data, bool flush);
 	int (*create)(struct mddev *mddev);
@@ -113,11 +126,11 @@ struct bitmap_operations {
 	void (*wait_behind_writes)(struct mddev *mddev);
 
 	md_bitmap_fn *start_write;
 	md_bitmap_fn *end_write;
 	md_bitmap_fn *start_discard;
-	md_bitmap_fn *end_discard;
+	md_bitmap_end_discard_fn *end_discard;
 
 	sector_t (*skip_sync_blocks)(struct mddev *mddev, sector_t offset);
 	bool (*blocks_synced)(struct mddev *mddev, sector_t offset);
 	bool (*start_sync)(struct mddev *mddev, sector_t offset,
 			   sector_t *blocks, bool degraded);
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 6d2a83f30442..5a6871046110 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -240,10 +240,16 @@ enum llbitmap_action {
 	BitmapActionReload,
 	/* Daemon thread is trying to clear dirty bits */
 	BitmapActionDaemon,
 	/* Data is deleted */
 	BitmapActionDiscard,
+	/* Data is deleted after member devices are zeroed */
+	BitmapActionDiscardSuccess,
+	/* Data is deleted without zeroing the member devices */
+	BitmapActionDiscardUnsupported,
+	/* Zeroing the member devices failed */
+	BitmapActionDiscardFailed,
 	/*
 	 * Bitmap is stale, mark all bits in addition to BitUnwritten to
 	 * BitNeedSync.
 	 */
 	BitmapActionStale,
@@ -337,10 +343,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitNone,
 		[BitmapActionReload]		= BitNone,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitNone,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNone,
+		[BitmapActionDiscardFailed]	= BitNone,
 		[BitmapActionStale]		= BitNone,
 		[BitmapActionProactiveSync]	= BitNeedSyncUnwritten,
 		[BitmapActionClearUnwritten]	= BitNone,
 	},
 	[BitClean] = {
@@ -349,10 +358,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitNone,
 		[BitmapActionReload]		= BitNone,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitCleanUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitNeedSync,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitNone,
 	},
 	[BitDirty] = {
@@ -361,10 +373,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitNone,
 		[BitmapActionReload]		= BitNeedSync,
 		[BitmapActionDaemon]		= BitClean,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNeedSyncUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitNeedSync,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitNone,
 	},
 	[BitNeedSync] = {
@@ -373,10 +388,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitNone,
 		[BitmapActionReload]		= BitNone,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNeedSyncUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitNone,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitNone,
 	},
 	[BitSyncing] = {
@@ -385,10 +403,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitDirty,
 		[BitmapActionAbortsync]		= BitNeedSync,
 		[BitmapActionReload]		= BitNeedSync,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNeedSyncUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitNeedSync,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitNone,
 	},
 	[BitNeedSyncUnwritten] = {
@@ -397,10 +418,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitUnwritten,
 		[BitmapActionReload]		= BitUnwritten,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNeedSyncUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitUnwritten,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitUnwritten,
 	},
 	[BitSyncingUnwritten] = {
@@ -409,10 +433,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitCleanUnwritten,
 		[BitmapActionAbortsync]		= BitUnwritten,
 		[BitmapActionReload]		= BitUnwritten,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitNeedSyncUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitUnwritten,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitUnwritten,
 	},
 	[BitCleanUnwritten] = {
@@ -421,10 +448,13 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 		[BitmapActionEndsync]		= BitNone,
 		[BitmapActionAbortsync]		= BitNone,
 		[BitmapActionReload]		= BitNone,
 		[BitmapActionDaemon]		= BitNone,
 		[BitmapActionDiscard]		= BitUnwritten,
+		[BitmapActionDiscardSuccess]	= BitCleanUnwritten,
+		[BitmapActionDiscardUnsupported] = BitCleanUnwritten,
+		[BitmapActionDiscardFailed]	= BitNeedSyncUnwritten,
 		[BitmapActionStale]		= BitUnwritten,
 		[BitmapActionProactiveSync]	= BitNone,
 		[BitmapActionClearUnwritten]	= BitUnwritten,
 	},
 };
@@ -713,10 +743,12 @@ static void llbitmap_write(struct llbitmap *llbitmap, enum llbitmap_state state,
 			     state);
 	if (state == BitDirty || state == BitNeedSync)
 		llbitmap_set_page_dirty(llbitmap, idx, bit, true);
 	else if (state == BitNeedSyncUnwritten)
 		llbitmap_set_page_dirty(llbitmap, idx, bit, false);
+	else if (state == BitCleanUnwritten)
+		llbitmap_set_page_dirty(llbitmap, idx, bit, false);
 }
 
 static unsigned int llbitmap_used_pages(struct llbitmap *llbitmap,
 					unsigned long chunks)
 {
@@ -1799,22 +1831,39 @@ static void llbitmap_start_discard(struct mddev *mddev, sector_t offset,
 		llbitmap_raise_barrier(llbitmap, page_start);
 		page_start++;
 	}
 
 	read_lock(&llbitmap->reshape_lock);
-	llbitmap_state_machine(llbitmap, start, end, BitmapActionDiscard);
+	if (!raid_is_456(mddev))
+		llbitmap_state_machine(llbitmap, start, end,
+				       BitmapActionDiscard);
 	read_unlock(&llbitmap->reshape_lock);
 }
 
 static void llbitmap_end_discard(struct mddev *mddev, sector_t offset,
-				 unsigned long sectors)
+				 unsigned long sectors,
+				 enum md_bitmap_discard_result result)
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
 	unsigned long start = DIV_ROUND_UP_SECTOR_T(offset, llbitmap->chunksize);
 	unsigned long end = (offset + sectors - 1) >> llbitmap->chunkshift;
 	int page_start = (start + BITMAP_DATA_OFFSET) >> PAGE_SHIFT;
 	int page_end = (end + BITMAP_DATA_OFFSET) >> PAGE_SHIFT;
+	enum llbitmap_action action;
+
+	if (raid_is_456(mddev)) {
+		if (result == MD_BITMAP_DISCARD_SUCCESS)
+			action = BitmapActionDiscardSuccess;
+		else if (result == MD_BITMAP_DISCARD_UNSUPPORTED)
+			action = BitmapActionDiscardUnsupported;
+		else
+			action = BitmapActionDiscardFailed;
+
+		read_lock(&llbitmap->reshape_lock);
+		llbitmap_state_machine(llbitmap, start, end, action);
+		read_unlock(&llbitmap->reshape_lock);
+	}
 
 	while (page_start <= page_end) {
 		llbitmap_release_barrier(llbitmap, page_start);
 		page_start++;
 	}
diff --git a/drivers/md/md.c b/drivers/md/md.c
index c9bf2fdf882a..391929c75627 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9571,30 +9571,33 @@ static void md_bitmap_start(struct mddev *mddev,
 	if (!md_io_clone->sectors)
 		return;
 	fn(mddev, md_io_clone->offset, md_io_clone->sectors);
 }
 
-static void md_bitmap_end(struct mddev *mddev, struct md_io_clone *md_io_clone)
+static void md_bitmap_end(struct mddev *mddev, struct md_io_clone *md_io_clone,
+			  enum md_bitmap_discard_result result)
 {
-	md_bitmap_fn *fn = unlikely(md_io_clone->rw == STAT_DISCARD) ?
-			   mddev->bitmap_ops->end_discard :
-			   mddev->bitmap_ops->end_write;
-
-	fn(mddev, md_io_clone->offset, md_io_clone->sectors);
+	if (unlikely(md_io_clone->rw == STAT_DISCARD))
+		mddev->bitmap_ops->end_discard(mddev, md_io_clone->offset,
+					       md_io_clone->sectors, result);
+	else
+		mddev->bitmap_ops->end_write(mddev, md_io_clone->offset,
+					     md_io_clone->sectors);
 }
 
-static void md_end_clone_io(struct bio *bio)
+static void md_end_clone_io_result(struct bio *bio,
+				   enum md_bitmap_discard_result result)
 {
 	struct md_io_clone *md_io_clone = container_of(bio, struct md_io_clone,
 						       bio_clone);
 	struct bio *orig_bio = md_io_clone->orig_bio;
 	struct mddev *mddev = md_io_clone->mddev;
 	struct completion *reshape_completion = bio->bi_private;
 
 	if (bio_data_dir(orig_bio) == WRITE && md_io_clone->sectors &&
 	    md_bitmap_enabled(mddev, false))
-		md_bitmap_end(mddev, md_io_clone);
+		md_bitmap_end(mddev, md_io_clone, result);
 
 	if (bio->bi_status && !orig_bio->bi_status)
 		orig_bio->bi_status = bio->bi_status;
 
 	if (md_io_clone->start_time)
@@ -9606,10 +9609,28 @@ static void md_end_clone_io(struct bio *bio)
 	else
 		bio_endio(orig_bio);
 	percpu_ref_put(&mddev->active_io);
 }
 
+static void md_end_clone_io(struct bio *bio)
+{
+	md_end_clone_io_result(bio, bio->bi_status ?
+			      MD_BITMAP_DISCARD_FAILED :
+			      MD_BITMAP_DISCARD_SUCCESS);
+}
+
+static void md_end_clone_discard_unsupported(struct bio *bio)
+{
+	md_end_clone_io_result(bio, MD_BITMAP_DISCARD_UNSUPPORTED);
+}
+
+void md_mark_discard_unsupported(struct bio *bio)
+{
+	bio->bi_end_io = md_end_clone_discard_unsupported;
+}
+EXPORT_SYMBOL_GPL(md_mark_discard_unsupported);
+
 static void md_clone_bio(struct mddev *mddev, struct bio **bio)
 {
 	struct block_device *bdev = (*bio)->bi_bdev;
 	struct md_io_clone *md_io_clone;
 	struct bio *clone =
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 2da7d1dbba54..946b6c5dd9be 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -1132,16 +1132,30 @@ static void defer_issue_bios(struct r5conf *conf, sector_t sector,
 	spin_unlock(&conf->pending_bios_lock);
 
 	dispatch_bio_list(&tmp);
 }
 
+static bool raid5_all_disks_support_wzeroes_unmap(struct mddev *mddev)
+{
+	struct md_rdev *rdev;
+
+	rdev_for_each(rdev, mddev) {
+		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
+			continue;
+		if (!bdev_write_zeroes_unmap_sectors(rdev->bdev))
+			return false;
+	}
+
+	return true;
+}
+
 static bool raid5_discard_limits(struct mddev *mddev, struct bio *bi)
 {
 	struct r5conf *conf = mddev->private;
 
 	if (mddev->bitmap_id == ID_LLBITMAP)
-		return true;
+		return raid5_all_disks_support_wzeroes_unmap(mddev);
 
 	if (!conf->raid5_discard_unsupported)
 		return true;
 
 	/*
@@ -1190,11 +1204,12 @@ static void ops_run_io(struct stripe_head *sh, struct stripe_head_state *s)
 		if (test_and_clear_bit(R5_Wantwrite, &sh->dev[i].flags)) {
 			op = REQ_OP_WRITE;
 			if (test_and_clear_bit(R5_WantFUA, &sh->dev[i].flags))
 				op_flags = REQ_FUA;
 			if (test_bit(R5_Discard, &sh->dev[i].flags))
-				op = REQ_OP_DISCARD;
+				op = conf->mddev->bitmap_id == ID_LLBITMAP ?
+				     REQ_OP_WRITE_ZEROES : REQ_OP_DISCARD;
 		} else if (test_and_clear_bit(R5_Wantread, &sh->dev[i].flags))
 			op = REQ_OP_READ;
 		else if (test_and_clear_bit(R5_WantReplace,
 					    &sh->dev[i].flags)) {
 			op = REQ_OP_WRITE;
@@ -1307,14 +1322,13 @@ static void ops_run_io(struct stripe_head *sh, struct stripe_head_state *s)
 			bi->bi_vcnt = 1;
 			bi->bi_io_vec[0].bv_len = RAID5_STRIPE_SIZE(conf);
 			bi->bi_io_vec[0].bv_offset = sh->dev[i].offset;
 			bi->bi_iter.bi_size = RAID5_STRIPE_SIZE(conf);
 			/*
-			 * If this is discard request, set bi_vcnt 0. We don't
-			 * want to confuse SCSI because SCSI will replace payload
+			 * Discard and write zeroes requests have no payload.
 			 */
-			if (op == REQ_OP_DISCARD)
+			if (op == REQ_OP_DISCARD || op == REQ_OP_WRITE_ZEROES)
 				bi->bi_vcnt = 0;
 			if (rrdev)
 				set_bit(R5_DOUBLE_LOCKED, &sh->dev[i].flags);
 
 			mddev_trace_remap(conf->mddev, bi, sh->dev[i].sector);
@@ -1350,14 +1364,13 @@ static void ops_run_io(struct stripe_head *sh, struct stripe_head_state *s)
 			rbi->bi_vcnt = 1;
 			rbi->bi_io_vec[0].bv_len = RAID5_STRIPE_SIZE(conf);
 			rbi->bi_io_vec[0].bv_offset = sh->dev[i].offset;
 			rbi->bi_iter.bi_size = RAID5_STRIPE_SIZE(conf);
 			/*
-			 * If this is discard request, set bi_vcnt 0. We don't
-			 * want to confuse SCSI because SCSI will replace payload
+			 * Discard and write zeroes requests have no payload.
 			 */
-			if (op == REQ_OP_DISCARD)
+			if (op == REQ_OP_DISCARD || op == REQ_OP_WRITE_ZEROES)
 				rbi->bi_vcnt = 0;
 			mddev_trace_remap(conf->mddev, rbi, sh->dev[i].sector);
 			if (should_defer && op_is_write(op))
 				bio_list_add(&pending_bios, rbi);
 			else
@@ -5870,15 +5883,17 @@ static void make_discard_request(struct mddev *mddev, struct bio *bi)
 	sector_t first_stripe, last_stripe;
 	struct stripe_head *sh;
 	struct bvec_iter bi_iter;
 	struct bio *orig_bi = bi;
 	int stripe_sectors;
+	bool issue_discard;
 
 	if (mddev->reshape_position != MaxSector)
 		goto complete_again;
 
-	if (!raid5_discard_limits(mddev, bi))
+	issue_discard = raid5_discard_limits(mddev, bi);
+	if (!issue_discard && mddev->bitmap_id != ID_LLBITMAP)
 		return;
 
 	stripe_sectors = conf->chunk_sectors *
 		(conf->raid_disks - conf->max_degraded);
 	first_stripe = DIV_ROUND_UP_SECTOR_T(bi->bi_iter.bi_sector,
@@ -5898,13 +5913,15 @@ static void make_discard_request(struct mddev *mddev, struct bio *bi)
 	md_account_bio(mddev, &bi);
 	orig_bi->bi_iter = bi_iter;
 	bi->bi_iter = bi_iter;
 	bi->bi_next = NULL;
 
-	if (mddev->bitmap_id == ID_LLBITMAP &&
-	    conf->raid5_discard_unsupported) {
+	if (!issue_discard) {
+		md_mark_discard_unsupported(bi);
+		bi->bi_status = BLK_STS_NOTSUPP;
 		bio_endio(bi);
+		mddev->bitmap_ops->unplug(mddev, true);
 		return;
 	}
 
 	logical_sector = first_stripe * conf->chunk_sectors;
 	last_sector = last_stripe * conf->chunk_sectors;
-- 
2.51.0
