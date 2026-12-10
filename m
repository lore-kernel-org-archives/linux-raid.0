Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892862;
	b=EBNnO0J9PhuunzAIsQe38KJm7SCaBfAks/AvU6IAoTYGhIvGgJjg6NPJrwjiv78BAwRg
	 a1W9USIy7dW1PvRyw5So7UgsGGxCf1OHwVzl6Q6IhcRFXkJz8Mw9C9zyhGi3taWJwMQf5
	 wZbLtP/qOhgnSpKaMcsXu1laLOD5anF0+w5N48bzyUE0tUYfz06pWIchFsjophB5VCSnj
	 vxvawBBgZaHrLaGKuvEJnE2zZMUxWLn52kqAQ3ya/triO7GWKpa8Drs0SDNBEwd/AX/Le
	 A7pEimynITDChAYt0dmo8c7PX+aXKACLafk0QxZN5GHALDfTz3y6GF1HVwJCAe+Jk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mKjSzFFtD2Xbz6FPybumERkp6sDyJSwYweOu9+eKvxQ=;
	b=OtprvgJQrb+Ugk34rWo2mpE90i7/fWcoXqARKkM/5Bn2ouRZhQmxISr6pi0cnFlJZSlR
	 d2aQ24I8aYHSpL7VxghqbDv2szgwg6Y7Q034fCuwYoWa00kwazAoDMl87oA9HInm5t8v4
	 sYY07XzTIsg4rGFJVmFGdiTW0IeIZFA8szbug9sQX6qJ8HHHrkI3mUWLnaFxQQ7vLcU4L
	 zOxEvniqO1EoEQc1eHOTt7JhWxl2uiEM5yIfWPp+vvP7QIfScXNyE6PeZy3eT9TRaczHq
	 QTbrE4blBk6/d1sYw2YrLinOvHJVDaPx8ddxQOPa/YzmyRIbx6C8M+wv4S+rfdRa/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSMBmOPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7473560A2606;
	Thu, 10 Dec 2026 08:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSMBmOPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B291F00A04;
	Thu, 10 Dec 2026 08:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892862;
	bh=mKjSzFFtD2Xbz6FPybumERkp6sDyJSwYweOu9+eKvxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mSMBmOPzWBR4D/uMClhVuwhzsRsoZSTbZrO2SJ3i/enAtxhh55ZzkgSs4QN11Epv0
	 w6ffDzoqy7dAtTi9ttZqLAcmsmVeoCcbZtSPRJwdXuL+5yYnC4d7qldYPdDErsUzog
	 pyMCSR0yEjMTr4dD3GeUucVEjiPs0uQxn+xPyxMsZbC6D6+T/89UrqbjQ56P37aA99
	 /cE8axg8/DCKZboIw+Jk9WtIwd/c/l70RbYqtpecB+ayrP9J1agNGerrPVAyrcr0jq
	 skvxMEWx3vS2lm+lEEsS9ousGaSjgRTg+67InuG0T63UY26xF85W65XyzAyuDMc8jk
	 IiWCuZFCfgMTA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: add resync_mode for RAID456 unwritten sync
Date: Thu, 10 Dec 2026 16:53:41 +0800
Message-ID: <20261210085356.413116-11-yukuai@kernel.org>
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

Proactive sync builds parity for regions that have never held user data.
Allow users to choose between normal bitmap-guided resync and
reconstructing the last member from the other members when initializing
these regions.

Add a runtime-only llbitmap resync_mode sysfs switch, with resync as the
default for new and reassembled arrays. In recovery mode, select a virtual
recovery target only for BitNeedSyncUnwritten and BitSyncingUnwritten.

Keep BitNeedSync and BitSyncing on the normal resync path regardless of the
selected mode. These states can describe written data after an unclean
shutdown, when parity may be inconsistent. Reconstructing an arbitrary data
member from that parity can overwrite otherwise valid user data. A first
write to a proactive-sync region also leaves the unwritten states and must
therefore use normal resync.

Teach raid5 not to trust the virtual target as an in-sync source until the
unwritten region is initialized.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-bitmap.h   |   6 ++
 drivers/md/md-llbitmap.c | 123 +++++++++++++++++++++++++++++++++++++--
 drivers/md/raid5.c       |  14 +++++
 3 files changed, 139 insertions(+), 4 deletions(-)

diff --git a/drivers/md/md-bitmap.h b/drivers/md/md-bitmap.h
index dc96d3f37c85..9428128e727e 100644
--- a/drivers/md/md-bitmap.h
+++ b/drivers/md/md-bitmap.h
@@ -195,16 +195,22 @@ static inline void md_bitmap_exit(void)
 #endif
 
 #ifdef CONFIG_MD_LLBITMAP
 int md_llbitmap_init(void);
 void md_llbitmap_exit(void);
+int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset);
 #else
 static inline int md_llbitmap_init(void)
 {
 	return 0;
 }
 static inline void md_llbitmap_exit(void)
 {
 }
+
+static inline int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset)
+{
+	return -1;
+}
 #endif
 
 #endif
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 9ad3119621e5..5489dc95902d 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -307,10 +307,11 @@ struct llbitmap {
 	 */
 	rwlock_t reshape_lock;
 
 	unsigned long flags;
 	__u64	events_cleared;
+	u32	resync_mode;
 
 	/* for slow disks */
 	atomic_t behind_writes;
 	wait_queue_head_t behind_wait;
 };
@@ -425,10 +426,20 @@ static char state_machine[BitStateCount][BitmapActionCount] = {
 
 static void __llbitmap_flush(struct mddev *mddev);
 static void llbitmap_flush(struct mddev *mddev);
 static void llbitmap_update_sb(void *data);
 
+enum llbitmap_resync_mode {
+	LLBITMAP_RESYNC_MODE_RESYNC = 0,
+	LLBITMAP_RESYNC_MODE_RECOVERY,
+};
+
+static const char * const llbitmap_resync_mode_names[] = {
+	[LLBITMAP_RESYNC_MODE_RESYNC] = "resync",
+	[LLBITMAP_RESYNC_MODE_RECOVERY] = "recovery",
+};
+
 static void llbitmap_calculate_chunks(struct mddev *mddev, sector_t blocks,
 				      unsigned long *chunksize,
 				      unsigned long *chunks)
 {
 	*chunks = DIV_ROUND_UP_SECTOR_T(blocks, *chunksize);
@@ -1000,10 +1011,18 @@ static bool llbitmap_chunk_has_sync_work(struct llbitmap *llbitmap,
 	return state == BitNeedSync || state == BitSyncing ||
 	       state == BitNeedSyncUnwritten ||
 	       state == BitSyncingUnwritten;
 }
 
+static bool llbitmap_chunk_needs_unwritten_sync(struct llbitmap *llbitmap,
+						unsigned long chunk)
+{
+	enum llbitmap_state state = llbitmap_read(llbitmap, chunk);
+
+	return state == BitNeedSyncUnwritten || state == BitSyncingUnwritten;
+}
+
 static bool llbitmap_has_sync_work(struct llbitmap *llbitmap)
 {
 	unsigned long chunk;
 
 	for (chunk = 0; chunk < llbitmap->chunks; chunk++) {
@@ -1458,10 +1477,11 @@ static int llbitmap_create(struct mddev *mddev)
 	llbitmap->blocks_per_page = PAGE_SIZE / llbitmap->io_size;
 
 	timer_setup(&llbitmap->pending_timer, llbitmap_pending_timer_fn, 0);
 	INIT_WORK(&llbitmap->daemon_work, md_llbitmap_daemon_fn);
 	rwlock_init(&llbitmap->reshape_lock);
+	llbitmap->resync_mode = LLBITMAP_RESYNC_MODE_RESYNC;
 	atomic_set(&llbitmap->behind_writes, 0);
 	init_waitqueue_head(&llbitmap->behind_wait);
 
 	mutex_lock(&mddev->bitmap_info.mutex);
 	mddev->bitmap = llbitmap;
@@ -1839,10 +1859,35 @@ static bool llbitmap_blocks_synced(struct mddev *mddev, sector_t offset)
 	c = llbitmap_read(llbitmap, p);
 
 	return c == BitClean || c == BitDirty || c == BitCleanUnwritten;
 }
 
+int md_llbitmap_sync_target(struct mddev *mddev, sector_t offset)
+{
+	struct llbitmap *llbitmap = mddev->bitmap;
+	unsigned long chunk;
+	int target = mddev->raid_disks - 1;
+
+	if (!md_bitmap_enabled(mddev, false))
+		return -1;
+	if (mddev->bitmap_ops->head.id != ID_LLBITMAP)
+		return -1;
+	if (!raid_is_456(mddev) || mddev->degraded || !llbitmap)
+		return -1;
+	if (llbitmap->resync_mode != LLBITMAP_RESYNC_MODE_RECOVERY)
+		return -1;
+	if (target < 0)
+		return -1;
+
+	chunk = offset >> llbitmap->chunkshift;
+	if (!llbitmap_chunk_needs_unwritten_sync(llbitmap, chunk))
+		return -1;
+
+	return target;
+}
+EXPORT_SYMBOL_GPL(md_llbitmap_sync_target);
+
 static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
 	sector_t blocks = llbitmap->chunksize;
 	sector_t bitmap_offset;
@@ -2390,21 +2435,90 @@ static ssize_t metadata_show(struct mddev *mddev, char *page)
 	if (!llbitmap) {
 		mutex_unlock(&mddev->bitmap_info.mutex);
 		return sprintf(page, "no bitmap\n");
 	}
 
-	ret =  sprintf(page, "chunksize %lu\nchunkshift %lu\nchunks %lu\noffset %llu\ndaemon_sleep %lu\n",
-		       llbitmap->chunksize, llbitmap->chunkshift,
-		       llbitmap->chunks, mddev->bitmap_info.offset,
-		       llbitmap->mddev->bitmap_info.daemon_sleep);
+	ret = sprintf(page,
+		      "chunksize %lu\n"
+		      "chunkshift %lu\n"
+		      "chunks %lu\n"
+		      "offset %llu\n"
+		      "daemon_sleep %lu\n"
+		      "resync_mode %s\n",
+		      llbitmap->chunksize, llbitmap->chunkshift,
+		      llbitmap->chunks, mddev->bitmap_info.offset,
+		      llbitmap->mddev->bitmap_info.daemon_sleep,
+		      llbitmap_resync_mode_names[llbitmap->resync_mode]);
 	mutex_unlock(&mddev->bitmap_info.mutex);
 
 	return ret;
 }
 
 static struct md_sysfs_entry llbitmap_metadata = __ATTR_RO(metadata);
 
+static ssize_t
+resync_mode_show(struct mddev *mddev, char *page)
+{
+	struct llbitmap *llbitmap;
+	ssize_t ret;
+
+	mutex_lock(&mddev->bitmap_info.mutex);
+	llbitmap = mddev->bitmap;
+	if (!llbitmap) {
+		mutex_unlock(&mddev->bitmap_info.mutex);
+		return sprintf(page, "no bitmap\n");
+	}
+
+	ret = sprintf(page, "%s\n",
+		      llbitmap_resync_mode_names[llbitmap->resync_mode]);
+	mutex_unlock(&mddev->bitmap_info.mutex);
+
+	return ret;
+}
+
+static ssize_t
+resync_mode_store(struct mddev *mddev, const char *buf, size_t len)
+{
+	struct llbitmap *llbitmap;
+	u32 mode;
+	int ret = len;
+
+	mutex_lock(&mddev->bitmap_info.mutex);
+	llbitmap = mddev->bitmap;
+	if (!llbitmap || !llbitmap->pctl) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
+	for (mode = 0; mode < ARRAY_SIZE(llbitmap_resync_mode_names); mode++) {
+		if (sysfs_streq(buf, llbitmap_resync_mode_names[mode]))
+			break;
+	}
+
+	if (mode == ARRAY_SIZE(llbitmap_resync_mode_names)) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+	if (mode == LLBITMAP_RESYNC_MODE_RECOVERY && !raid_is_456(mddev)) {
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+	if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
+	    llbitmap_has_sync_work(llbitmap)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	llbitmap->resync_mode = mode;
+
+out_unlock:
+	mutex_unlock(&mddev->bitmap_info.mutex);
+	return ret;
+}
+
+static struct md_sysfs_entry llbitmap_resync_mode = __ATTR_RW(resync_mode);
+
 static ssize_t
 daemon_sleep_show(struct mddev *mddev, char *page)
 {
 	return sprintf(page, "%lu\n", mddev->bitmap_info.daemon_sleep);
 }
@@ -2476,10 +2590,11 @@ static struct md_sysfs_entry llbitmap_proactive_sync =
 	__ATTR(proactive_sync, 0200, NULL, proactive_sync_store);
 
 static struct attribute *md_llbitmap_attrs[] = {
 	&llbitmap_bits.attr,
 	&llbitmap_metadata.attr,
+	&llbitmap_resync_mode.attr,
 	&llbitmap_daemon_sleep.attr,
 	&llbitmap_barrier_idle.attr,
 	&llbitmap_proactive_sync.attr,
 	NULL
 };
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index eae66deaf9db..2da7d1dbba54 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -3868,10 +3868,15 @@ static int want_replace(struct stripe_head *sh, int disk_idx)
 	     rdev->mddev->resync_offset <= sh->sector))
 		rv = 1;
 	return rv;
 }
 
+static bool raid5_target_missing(struct r5conf *conf, int disk, sector_t sector)
+{
+	return md_llbitmap_sync_target(conf->mddev, sector) == disk;
+}
+
 static int need_this_block(struct stripe_head *sh, struct stripe_head_state *s,
 			   int disk_idx, int disks)
 {
 	struct r5dev *dev = &sh->dev[disk_idx];
 	struct r5dev *fdev[2] = { &sh->dev[s->failed_num[0]],
@@ -4820,10 +4825,16 @@ static void analyse_stripe(struct stripe_head *sh, struct stripe_head_state *s)
 				 * which we can now try to correct
 				 */
 				set_bit(R5_Insync, &dev->flags);
 				set_bit(R5_ReadError, &dev->flags);
 			}
+		} else if (raid5_target_missing(conf, i, sh->sector)) {
+			/*
+			 * llbitmap recovery-style resync rebuilds this chunk
+			 * onto a chosen member, so don't trust it as an
+			 * in-sync source until the chunk is done.
+			 */
 		} else if (test_bit(In_sync, &rdev->flags))
 			set_bit(R5_Insync, &dev->flags);
 		else if (sh->sector + RAID5_STRIPE_SECTORS(conf) <=
 			 READ_ONCE(rdev->recovery_offset))
 			set_bit(R5_Insync, &dev->flags);
@@ -5590,10 +5601,13 @@ static int raid5_read_one_chunk(struct mddev *mddev, struct bio *raid_bio)
 
 	sector = raid5_compute_sector(conf, raid_bio->bi_iter.bi_sector, 0,
 				      &dd_idx, NULL);
 	end_sector = sector + bio_sectors(raid_bio);
 
+	if (raid5_target_missing(conf, dd_idx, sector))
+		return 0;
+
 	if (r5c_big_stripe_cached(conf, sector))
 		return 0;
 
 	rdev = conf->disks[dd_idx].replacement;
 	if (!rdev || test_bit(Faulty, &rdev->flags) ||
-- 
2.51.0
