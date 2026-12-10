Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892866;
	b=Rt2OZBYjYhR3dTTAkkCM6yRMZ2mpIEa7DdlDV3C0MT0SnsX/2oOPW2v+COF1RjRjlgYi
	 pQXgIVWaQ87kPcIZ26s1D05R6K2l0gacnVUHQulrohnce/pODlLMNTeEfOTw5FQjWpfos
	 Ys2RkaFRenIo55VLJwAJC2LDPJ3G4AdcQd2Wb/L4XWAmu7ly3U/AfRVX9T4mSZfJSUlRo
	 GQjw/fMdtNRSho0hgjeAAVFAvh0YvszteYESf3XvGxUfgXmM/uKAvyeMmOi8qsuWryTY1
	 gt09YD5w9Sygk0GMNfS8YErtiksrzqNrzjwWId230W6NomguPbZAl+AEd21IN4bvM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DNQ8g8VG3tTyQMcBV/mAYwaNXko4g59sLGKRKETJyKM=;
	b=klv0ldjcmCz/a0PdSZB2GseY1pz1AD9sThiYw2gKC3xvO3kcYuY3+TpPiR/P0FQ1jnw5
	 dAOnFmaE5di1dwCO3GKWthdYgpnqyMXMuunC4HrIxgFVEMF2tWCZ9DjEILywft8dgtc5U
	 mF0Eh55gAh9hS6rQcC8qMHrWeL1XRj4z51yp3Pw17wxuGpjhxELH+/X/rS2dvEfONfpOH
	 yE/qDYGEyO81o4x/goPDtldnl/srBzfnDO1XSCtOOj3GvI1rO1OuEluCdK/5pH5eE3GyX
	 45JJvbZH/Jvgwlo54q3PPwiCuhN7iNZKJyV33Jv3zQ37tqKK1s5mFIknR4NzNOWkfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD4i4BcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99361606A330;
	Thu, 10 Dec 2026 08:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD4i4BcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5B131F00A20;
	Thu, 10 Dec 2026 08:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892866;
	bh=DNQ8g8VG3tTyQMcBV/mAYwaNXko4g59sLGKRKETJyKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QD4i4BcE6WfHkCUWzrldvsY55AIRpwUFZNMX9OOiZnyB4Vkd5lFwpn165zsNMgitQ
	 1hBq5SOeW2pTaBPtGcfq99TX7HGq5PiExqqTx7fTpneDlTGPw3Jbk9GCX3msWZV8zD
	 sjjjrc1mgb3tg/Dxdz6f+HymHr2vZ9VeExDTepsX7vpcqILg+sk17OXkCf8152edqx
	 DNq9fYSTxRbEx60qCGN1YJhwS1h0310gg7so8tjtovpbfznmAMt8RsJ4fIFWjp1136
	 CCEP1NOt2ViZ1kLvRAw5kAfcJmquSYeNpNRkRmfULgP1QCfrenKjYmecZOKShV1/SD
	 kcnSIS+zhQWCA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: report real mdstat finish time
Date: Thu, 10 Dec 2026 16:53:43 +0800
Message-ID: <20261210085356.413116-13-yukuai@kernel.org>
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

/proc/mdstat estimates finish time from the current logical resync
position to the logical end of the array. That works for normal sync
passes, but llbitmap can skip ranges that are known to require no sync
I/O, including unwritten and clean-unwritten chunks. Those skipped ranges
are still included in the mdstat remaining-sector numerator, so finish=
can be much larger than the real remaining sync work.

For llbitmap, keep per-state bit counters and update them whenever a bit
state is written. Rebuild the counters only when bitmap metadata is loaded
or geometry changes. The mdstat finish-time path can then read the
relevant counters directly instead of walking the bitmap when sync starts
or tracking sync offsets.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-bitmap.h   |  9 ++++++
 drivers/md/md-llbitmap.c | 65 ++++++++++++++++++++++++++++++++++++++--
 drivers/md/md.c          |  2 +-
 3 files changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/md/md-bitmap.h b/drivers/md/md-bitmap.h
index 9428128e727e..bd413c501146 100644
--- a/drivers/md/md-bitmap.h
+++ b/drivers/md/md-bitmap.h
@@ -196,10 +196,12 @@ static inline void md_bitmap_exit(void)
 
 #ifdef CONFIG_MD_LLBITMAP
 int md_llbitmap_init(void);
 void md_llbitmap_exit(void);
 int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset);
+sector_t md_llbitmap_sync_remaining(struct mddev *mddev, sector_t resync,
+				    sector_t max_sectors);
 #else
 static inline int md_llbitmap_init(void)
 {
 	return 0;
 }
@@ -209,8 +211,15 @@ static inline void md_llbitmap_exit(void)
 
 static inline int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset)
 {
 	return -1;
 }
+
+static inline sector_t md_llbitmap_sync_remaining(struct mddev *mddev,
+						  sector_t resync,
+						  sector_t max_sectors)
+{
+	return max_sectors - resync;
+}
 #endif
 
 #endif
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 8e2b7d93a729..90f7629e5a59 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -311,10 +311,11 @@ struct llbitmap {
 	rwlock_t reshape_lock;
 
 	unsigned long flags;
 	__u64	events_cleared;
 	u32	resync_mode;
+	atomic_t state_count[BitStateCount];
 
 	/* for slow disks */
 	atomic_t behind_writes;
 	wait_queue_head_t behind_wait;
 	bool seq_infect;
@@ -440,10 +441,25 @@ enum llbitmap_resync_mode {
 static const char * const llbitmap_resync_mode_names[] = {
 	[LLBITMAP_RESYNC_MODE_RESYNC] = "resync",
 	[LLBITMAP_RESYNC_MODE_RECOVERY] = "recovery",
 };
 
+static void llbitmap_write_state(struct llbitmap *llbitmap, char *statep,
+				 enum llbitmap_state state)
+{
+	int old = READ_ONCE(*statep);
+
+	if (old == state)
+		return;
+	/* Lost the first unwritten write race; the winner updates counters. */
+	if (cmpxchg_release(statep, old, state) != old)
+		return;
+	atomic_inc(&llbitmap->state_count[state]);
+	if (old >= 0 && old < BitStateCount)
+		atomic_dec(&llbitmap->state_count[old]);
+}
+
 static void llbitmap_calculate_chunks(struct mddev *mddev, sector_t blocks,
 				      unsigned long *chunksize,
 				      unsigned long *chunks)
 {
 	*chunks = DIV_ROUND_UP_SECTOR_T(blocks, *chunksize);
@@ -596,15 +612,17 @@ static void llbitmap_infect_dirty_bits(struct llbitmap *llbitmap,
 	int pos;
 
 	for (pos = block * io_size; pos < (block + 1) * io_size; pos++) {
 		switch (pctl->state[pos]) {
 		case BitUnwritten:
-			pctl->state[pos] = level_456 ? BitNeedSync : BitDirty;
+			llbitmap_write_state(llbitmap, &pctl->state[pos],
+					     level_456 ? BitNeedSync : BitDirty);
 			break;
 		case BitClean:
 		case BitCleanUnwritten:
-			pctl->state[pos] = BitDirty;
+			llbitmap_write_state(llbitmap, &pctl->state[pos],
+					     BitDirty);
 			break;
 		}
 	}
 }
 
@@ -689,11 +707,12 @@ static void llbitmap_write(struct llbitmap *llbitmap, enum llbitmap_state state,
 
 	pos += BITMAP_DATA_OFFSET;
 	idx = pos >> PAGE_SHIFT;
 	bit = offset_in_page(pos);
 
-	llbitmap->pctl[idx]->state[bit] = state;
+	llbitmap_write_state(llbitmap, &llbitmap->pctl[idx]->state[bit],
+			     state);
 	if (state == BitDirty || state == BitNeedSync)
 		llbitmap_set_page_dirty(llbitmap, idx, bit, true);
 	else if (state == BitNeedSyncUnwritten)
 		llbitmap_set_page_dirty(llbitmap, idx, bit, false);
 }
@@ -883,10 +902,24 @@ static int llbitmap_expand_pages(struct llbitmap *llbitmap,
 	}
 	kfree(pctl);
 	return ret;
 }
 
+static void llbitmap_count_bits(struct llbitmap *llbitmap)
+{
+	unsigned long chunk;
+	int state;
+
+	for (state = 0; state < BitStateCount; state++)
+		atomic_set(&llbitmap->state_count[state], 0);
+	for (chunk = 0; chunk < llbitmap->chunks; chunk++) {
+		state = llbitmap_read(llbitmap, chunk);
+		if (state >= 0 && state < BitStateCount)
+			atomic_inc(&llbitmap->state_count[state]);
+	}
+}
+
 static int llbitmap_alloc_pages(struct llbitmap *llbitmap)
 {
 	unsigned int used_pages = llbitmap_used_pages(llbitmap, llbitmap->chunks);
 	unsigned int nr_pages = max(used_pages, llbitmap_reserved_pages(llbitmap));
 	int i;
@@ -906,10 +939,11 @@ static int llbitmap_alloc_pages(struct llbitmap *llbitmap)
 			llbitmap_free_pages(llbitmap);
 			return ret;
 		}
 	}
 
+	llbitmap_count_bits(llbitmap);
 	return 0;
 }
 
 /*
  * Check if all underlying disks support write_zeroes with unmap.
@@ -1628,10 +1662,11 @@ static int llbitmap_resize(struct mddev *mddev, sector_t blocks, int chunksize)
 		llbitmap->chunks = chunks;
 		llbitmap->sync_size = blocks;
 		llbitmap_refresh_reshape(llbitmap);
 		llbitmap_update_sb(llbitmap);
 	}
+	llbitmap_count_bits(llbitmap);
 	__llbitmap_flush(mddev);
 	mutex_unlock(&mddev->bitmap_info.mutex);
 	if (quiesced)
 		mddev->pers->quiesce(mddev, 0);
 	return 0;
@@ -1919,10 +1954,33 @@ int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset)
 
 	return target;
 }
 EXPORT_SYMBOL_GPL(md_llbitmap_sync_target);
 
+sector_t md_llbitmap_sync_remaining(struct mddev *mddev, sector_t resync,
+				    sector_t max_sectors)
+{
+	struct llbitmap *llbitmap = mddev->bitmap;
+	sector_t bits;
+
+	if (!llbitmap || mddev->bitmap_id != ID_LLBITMAP ||
+	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
+	    test_bit(MD_RECOVERY_REQUESTED, &mddev->recovery))
+		return max_sectors - resync;
+
+	bits = atomic_read(&llbitmap->state_count[BitNeedSync]) +
+	       atomic_read(&llbitmap->state_count[BitNeedSyncUnwritten]);
+	if (atomic_read(&llbitmap->state_count[BitSyncing]) +
+	    atomic_read(&llbitmap->state_count[BitSyncingUnwritten]))
+		bits++;
+	if (test_bit(MD_RECOVERY_RECOVER, &mddev->recovery))
+		bits += atomic_read(&llbitmap->state_count[BitClean]);
+
+	return bits << llbitmap->chunkshift;
+}
+EXPORT_SYMBOL_GPL(md_llbitmap_sync_remaining);
+
 static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
 	sector_t blocks = llbitmap->chunksize;
 	sector_t bitmap_offset;
@@ -2259,10 +2317,11 @@ static void llbitmap_reshape_finish(struct mddev *mddev)
 	llbitmap->chunksize = llbitmap->reshape_chunksize;
 	llbitmap->chunkshift = ffz(~llbitmap->chunksize);
 	llbitmap->chunks = llbitmap->reshape_chunks;
 	llbitmap->sync_size = llbitmap->reshape_sync_size;
 	llbitmap_refresh_reshape(llbitmap);
+	llbitmap_count_bits(llbitmap);
 	mddev->bitmap_info.chunksize = llbitmap->chunksize;
 	llbitmap_update_sb(llbitmap);
 	__llbitmap_flush(mddev);
 	mutex_unlock(&mddev->bitmap_info.mutex);
 
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 7a64251b26b4..0ed94e021120 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9079,11 +9079,11 @@ static int status_resync(struct seq_file *seq, struct mddev *mddev)
 	resync_mark_cnt = mddev->resync_mark_cnt;
 
 	if (curr_mark_cnt >= (recovery_active + resync_mark_cnt))
 		db = curr_mark_cnt - (recovery_active + resync_mark_cnt);
 
-	rt = max_sectors - resync;    /* number of remaining sectors */
+	rt = md_llbitmap_sync_remaining(mddev, resync, max_sectors);
 	rt = div64_u64(rt, db/32+1);
 	rt *= dt;
 	rt >>= 5;
 
 	seq_printf(seq, " finish=%lu.%lumin", (unsigned long)rt / 60,
-- 
2.51.0

