Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892864;
	b=ZPRUSr+wjEW8SpbSBPwKWsbnNhlVSyaQvPBGR9D0v7auVt2lcNYs74qKV1jaox6tU9Ck
	 J98WYXQEdI7SfTHPbkyTCIDs0hoB8VPrJucLd0+YF6TZwMUVIuUDUTJBaLG/wLFbe2wFN
	 ttITzWmaNP6G/Fwd96GT6LOsY95Y+JEkF15qVxIQmO3J9bAaBjeGC1bmpiMw1UN+EVdTG
	 MX8QbacTW/OJW8N/4jyVfunaXGZBIjBzbIWGAo1P0MkYSkFapwHFHNA5GmVowiaRXQpMn
	 PHqRn2BqnzDD3fF1KtsldlJ2hJrGehYh5mfE6YUF9MKSk6fe8fayD+BNwQKbPsg4ebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5DCpwrBWuEAzuSztdsTCGn6kPSpXKg49FXNMqw+qkjo=;
	b=TbnbVu3gf9IvZFHltdW33rU3WUZmZmndX38VwrQ0Ir3ZcCgSfdCoWFKD5bW3EdTGBD01
	 t+n5dEg0IbOmI+9mhCsy6U1V+OCPzjPVj0ADr3/DdJGxCKy+9ZXj4CPSsaZEdJZQL/Bcs
	 GZK/eEGKCbwB8cNX+S8pEO+41UY/IrFsVfenQhX41HimQMFh9iqzV6wrILUqrCF5fUfS2
	 Bu9daM5npzg7kTylu/8VxZ9SDZPiAbbOQ2u3ZqqrSGayTMc8OQffIU+kGxYis/IGDuKUN
	 YbKrIhV9MyPKzHgS9Q/VxrMn3fpHFTE3AxgDl7AtZAeF8L2rSUReeUfYVZuTddxXkAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PggoOiWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D360A2619;
	Thu, 10 Dec 2026 08:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PggoOiWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62391F00A1D;
	Thu, 10 Dec 2026 08:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892864;
	bh=5DCpwrBWuEAzuSztdsTCGn6kPSpXKg49FXNMqw+qkjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PggoOiWUq7NCtN6AjLELB8R/erGJD+E+yrPEoCPDAc2k7Lcgy/Ie/LR/90nift+gL
	 WwWWlM8v4g/Nbm5TfxO+n1pSmWgIiuoX/GjCmdNLtzOt7H3I6cn39fQmXsBCPrZnOs
	 n9RiVKNJKErtFDm7YwrwdkIFKvBc5y0bKKLNTW7xY5pJ2/ZHJcrg819ZrWPZOv0yUd
	 6Frs0mYaIXrV2KLqcI4lp8g/DryNlkrhAGuRksGP2gJnfH8jEJ7iOqXmQyPPDMAEV7
	 zvBeyyThJ4J0iBzfve3mDo89teLAmtgnSFXq0JwvTHj1p84bYzO2HHYBvTfmUXU+fi
	 ZX2kOR5rojs+Q==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: make dirty infection opt-in and sequential-only
Date: Thu, 10 Dec 2026 16:53:42 +0800
Message-ID: <20261210085356.413116-12-yukuai@kernel.org>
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

On very large arrays llbitmap can grow each bitmap chunk to hundreds of
megabytes so the writeback optimization that infects all bits in one
bitmap metadata block becomes much more visible. Sparse writes such as
mkfs.ext4 metadata initialization can then touch one chunk per metadata
block and fan that out into dirty state for every neighboring unwritten
chunk in the same block.

That defeats llbitmap's unwritten tracking and makes new arrays look
fully dirty after sparse metadata initialization even though most chunks
were never written.

Make dirty-bit infection opt-in instead of unconditional and add a sysfs
knob at /sys/block/mdX/md/llbitmap/seq_infect to control it.
Keep the default disabled so unwritten accounting stays precise. When it
is enabled, only infect on best-effort sequential adjacent writes within
one metadata block so sparse random writes do not expand across the whole
block.

Fixes: 5ab829f1971d ("md/md-llbitmap: introduce new lockless bitmap")
Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 65 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 5489dc95902d..8e2b7d93a729 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -187,10 +187,11 @@
 /*
  * Dirtied bits that have not been accessed for more than 5s will be cleared
  * by daemon.
  */
 #define DEFAULT_BARRIER_IDLE 5
+#define LLBITMAP_SEQ_INVALID U16_MAX
 
 enum llbitmap_state {
 	/* No valid data, init state after assemble the array */
 	BitUnwritten = 0,
 	/* data is consistent */
@@ -267,10 +268,12 @@ struct llbitmap_page_ctl {
 	struct page *page;
 	unsigned long expire;
 	unsigned long flags;
 	wait_queue_head_t wait;
 	struct percpu_ref active;
+	/* Best-effort sequential write tracking per metadata block. */
+	u16 last_seq[PAGE_SIZE / SECTOR_SIZE];
 	/* Per block size dirty state, maximum 64k page / 1 sector = 128 */
 	unsigned long dirty[];
 };
 
 struct llbitmap {
@@ -312,10 +315,11 @@ struct llbitmap {
 	u32	resync_mode;
 
 	/* for slow disks */
 	atomic_t behind_writes;
 	wait_queue_head_t behind_wait;
+	bool seq_infect;
 };
 
 struct llbitmap_unplug_work {
 	struct work_struct work;
 	struct llbitmap *llbitmap;
@@ -602,16 +606,40 @@ static void llbitmap_infect_dirty_bits(struct llbitmap *llbitmap,
 			break;
 		}
 	}
 }
 
+static void llbitmap_reset_seq(struct llbitmap_page_ctl *pctl, unsigned int block)
+{
+	WRITE_ONCE(pctl->last_seq[block], LLBITMAP_SEQ_INVALID);
+}
+
+/*
+ * Sequential detection is intentionally best-effort only. It is an optional
+ * optimization knob, so avoid adding more locking to the IO fast path.
+ */
+static bool llbitmap_track_seq_write(struct llbitmap *llbitmap,
+				     struct llbitmap_page_ctl *pctl,
+				     unsigned int block, unsigned int offset)
+{
+	u16 prev = READ_ONCE(pctl->last_seq[block]);
+	bool sequential;
+
+	sequential = READ_ONCE(llbitmap->seq_infect) &&
+		     prev != LLBITMAP_SEQ_INVALID &&
+		     offset == prev + 1;
+	WRITE_ONCE(pctl->last_seq[block], offset);
+	return sequential;
+}
+
 static void llbitmap_set_page_dirty(struct llbitmap *llbitmap, int idx,
 				    int offset, bool infect)
 {
 	struct llbitmap_page_ctl *pctl = llbitmap->pctl[idx];
 	unsigned int io_size = llbitmap->io_size;
 	int block = offset / io_size;
+	bool sequential = false;
 	int pos;
 
 	if (!test_bit(LLPageDirty, &pctl->flags))
 		set_bit(LLPageDirty, &pctl->flags);
 
@@ -620,31 +648,36 @@ static void llbitmap_set_page_dirty(struct llbitmap *llbitmap, int idx,
 	 * resync all the dirty bits, hence skip infect new dirty bits to
 	 * prevent resync unnecessary data.
 	 */
 	if (llbitmap->mddev->degraded || !infect) {
 		set_bit(block, pctl->dirty);
+		llbitmap_reset_seq(pctl, block);
 		return;
 	}
 
+	sequential = llbitmap_track_seq_write(llbitmap, pctl, block, offset);
+
 	/*
 	 * The subpage usually contains a total of 512 bits. If any single bit
 	 * within the subpage is marked as dirty, the entire sector will be
 	 * written. To avoid impacting write performance, when multiple bits
 	 * within the same sector are modified within llbitmap->barrier_idle,
 	 * all bits in the sector will be collectively marked as dirty at once.
 	 */
 	if (test_and_set_bit(block, pctl->dirty)) {
-		llbitmap_infect_dirty_bits(llbitmap, pctl, block);
+		if (sequential)
+			llbitmap_infect_dirty_bits(llbitmap, pctl, block);
 		return;
 	}
 
 	for (pos = block * io_size; pos < (block + 1) * io_size; pos++) {
 		if (pos == offset)
 			continue;
 		if (pctl->state[pos] == BitDirty ||
 		    pctl->state[pos] == BitNeedSync) {
-			llbitmap_infect_dirty_bits(llbitmap, pctl, block);
+			if (sequential)
+				llbitmap_infect_dirty_bits(llbitmap, pctl, block);
 			return;
 		}
 	}
 }
 
@@ -719,10 +752,11 @@ static void llbitmap_write_page(struct llbitmap *llbitmap, int idx)
 	for (block = 0; block < llbitmap->blocks_per_page; block++) {
 		struct llbitmap_page_ctl *pctl = llbitmap->pctl[idx];
 
 		if (!test_and_clear_bit(block, pctl->dirty))
 			continue;
+		llbitmap_reset_seq(pctl, block);
 
 		rdev_for_each(rdev, mddev) {
 			sector_t sector;
 			sector_t bit_sector = llbitmap->io_size >> SECTOR_SHIFT;
 
@@ -796,10 +830,11 @@ llbitmap_alloc_page_ctl(struct llbitmap *llbitmap, int idx)
 		return ERR_PTR(-ENOMEM);
 	}
 
 	pctl->page = page;
 	pctl->state = page_address(page);
+	memset(pctl->last_seq, 0xff, sizeof(pctl->last_seq));
 	init_waitqueue_head(&pctl->wait);
 	return pctl;
 }
 
 static unsigned int llbitmap_reserved_pages(struct llbitmap *llbitmap)
@@ -2560,10 +2595,35 @@ barrier_idle_store(struct mddev *mddev, const char *buf, size_t len)
 	return len;
 }
 
 static struct md_sysfs_entry llbitmap_barrier_idle = __ATTR_RW(barrier_idle);
 
+static ssize_t
+seq_infect_show(struct mddev *mddev, char *page)
+{
+	struct llbitmap *llbitmap = mddev->bitmap;
+
+	return sprintf(page, "%d\n", llbitmap->seq_infect);
+}
+
+static ssize_t
+seq_infect_store(struct mddev *mddev, const char *buf, size_t len)
+{
+	struct llbitmap *llbitmap = mddev->bitmap;
+	bool enable;
+	int rv = kstrtobool(buf, &enable);
+
+	if (rv)
+		return rv;
+
+	llbitmap->seq_infect = enable;
+	return len;
+}
+
+static struct md_sysfs_entry llbitmap_seq_infect =
+	__ATTR_RW(seq_infect);
+
 static ssize_t
 proactive_sync_store(struct mddev *mddev, const char *buf, size_t len)
 {
 	struct llbitmap *llbitmap;
 
@@ -2593,10 +2653,11 @@ static struct attribute *md_llbitmap_attrs[] = {
 	&llbitmap_bits.attr,
 	&llbitmap_metadata.attr,
 	&llbitmap_resync_mode.attr,
 	&llbitmap_daemon_sleep.attr,
 	&llbitmap_barrier_idle.attr,
+	&llbitmap_seq_infect.attr,
 	&llbitmap_proactive_sync.attr,
 	NULL
 };
 
 static struct attribute_group md_llbitmap_group = {
-- 
2.51.0
