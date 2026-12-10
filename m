Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892860;
	b=nsNrZ/vaf155Y2GR7C18xHkzZyiJfA3btrrHm1XPAjcYslBvJnuk6WZ+K1TQcIO7Earp
	 xfk5JVBoXVsPknwEp4hkH3XRney0EYZ+TUsJ1Xmsdpwld8+uATNDhJ3h3azzE2GP0gJPs
	 DL6Gl2rNaR/EuFbbdofU9VozLcpWeQC4wDCLI6IWIpiekkcx9yPh3YgeoZbVyiB4kGv5K
	 +OS9IFi1HxnqFK35TZt3Xlte882zjbN7JN+lG68l0pMD7aalghqzj1OkRHO3PcHlkhIZE
	 tGACopy7eTjcbI+9MileshD7tI3b4C24dzD9uU5VAPAU27wkOxwsMqMyNXcl4NL8KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CM4hXRxvMpRkUbP7zk5p+HPO6dOH/UPwPtfvfApsLxg=;
	b=F7OaEv8dJhO9sOUYA5llEkusAx8pEYTuF3XsCxC4jAENQSQAiKF/ffxTvxVDmN0Qbz9L
	 3oocN5DTWottyS+7iBxHnhDLUV1JKmPJLsLaVES41KcwrMQo+YaO/hNNaPpSMucpPnWYQ
	 H2+rNjq6EvWlXxCljbn6IDBetAGFmKF9Gy40FuXFlYULiIHITxgornRXTMGbx/Bo/euUt
	 YMoop+c3OUEE9aOB9lbSnczWXBoMkpcbSscA7YYeM6K0KH8jQ0M9rLipIv6spuEvoVbni
	 3241BdzJOBtaI7WWWxDQ30wz2oX1kvJSBSb0JWQ2mxJRuV1CPl8rcms31s8s7evmE3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCyuSvM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B4B606A6AE;
	Thu, 10 Dec 2026 08:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCyuSvM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1204B1F00A06;
	Thu, 10 Dec 2026 08:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892860;
	bh=CM4hXRxvMpRkUbP7zk5p+HPO6dOH/UPwPtfvfApsLxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCyuSvM49Bl6En9CR1PIXEQb2G3Zyw94wNyxJAyEPxQ6OmOyfThErPvLS/IiNYeg6
	 dRY+kv3bTJukRg8ajLijl4mvuII20aW6O5+BtDW854hCBbthWOkY+IMeCyOfBXdPiu
	 3WUvaZaOrixbXbIWZsuW+ZcFPk8jkyT7+a1JYnRqNZfIMwbsB3YjcIiXmLjQsh/uVy
	 scu0VUiHALeNnb46sjpyW8R5X3huHpqRXigtkIeWYlEF0S05An5wG9iUXSHbwu64PP
	 R8DjBR/VwuwLTtBeTCdsH7rXmUIqScIta8mZCDaMThmD0/cO5t6fKCBX7Os4+jl1wX
	 S8xhYmGAV8etQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid5: skip llbitmap unwritten reshape ranges
Date: Thu, 10 Dec 2026 16:53:40 +0800
Message-ID: <20261210085356.413116-10-yukuai@kernel.org>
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

llbitmap can identify regions that have never contained user data. Normal
resync and recovery can skip those regions, but reshape cannot use the
generic bitmap skip hook because the personality must still advance its
own reshape cursor and checkpoint the bitmap using the old and new
geometries.

Teach llbitmap to report whether a reshape range is BitUnwritten in both
the previous and target geometries. RAID5 can then skip submitting expand
stripes for those ranges while advancing conf->reshape_progress itself.

Keep the fast path conservative: only forward, non-degraded reshape is
skipped, and the range must be unwritten in both mappings. Report the
range as skipped so md_do_sync() advances past it without charging the
speed limiter for data that was not moved.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-bitmap.h   |  2 ++
 drivers/md/md-llbitmap.c | 57 ++++++++++++++++++++++++++++++++++++++++
 drivers/md/raid5.c       | 18 +++++++++++++
 3 files changed, 77 insertions(+)

diff --git a/drivers/md/md-bitmap.h b/drivers/md/md-bitmap.h
index b69c78174f02..dc96d3f37c85 100644
--- a/drivers/md/md-bitmap.h
+++ b/drivers/md/md-bitmap.h
@@ -101,10 +101,12 @@ struct bitmap_operations {
 			      bool discard);
 	void (*reshape_finish)(struct mddev *mddev);
 	int (*reshape_can_start)(struct mddev *mddev);
 	void (*reshape_mark)(struct mddev *mddev, sector_t old_pos,
 			     sector_t new_pos);
+	bool (*reshape_can_skip)(struct mddev *mddev, sector_t old_pos,
+				 sector_t new_pos);
 	void (*unplug)(struct mddev *mddev, bool sync);
 	void (*daemon_work)(struct mddev *mddev);
 
 	void (*start_behind_write)(struct mddev *mddev);
 	void (*end_behind_write)(struct mddev *mddev);
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 3abf7d467bce..9ad3119621e5 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1012,10 +1012,45 @@ static bool llbitmap_has_sync_work(struct llbitmap *llbitmap)
 	}
 
 	return false;
 }
 
+static bool llbitmap_range_unwritten(struct llbitmap *llbitmap,
+				     sector_t start, sector_t end,
+				     bool previous)
+{
+	unsigned long chunksize = previous ? llbitmap->chunksize :
+					      llbitmap->reshape_chunksize;
+	sector_t offset = start;
+	unsigned long sectors;
+	unsigned long chunk;
+	unsigned long last;
+
+	if (start >= end)
+		return true;
+	if (end - start > ULONG_MAX)
+		return false;
+
+	sectors = end - start;
+	llbitmap_map_layout(llbitmap, &offset, &sectors, previous);
+	if (!sectors)
+		return true;
+
+	chunk = div64_u64(offset, chunksize);
+	last = div64_u64(offset + sectors - 1, chunksize);
+	if (last >= llbitmap->chunks)
+		return false;
+
+	while (chunk <= last) {
+		if (llbitmap_read(llbitmap, chunk) != BitUnwritten)
+			return false;
+		chunk++;
+	}
+
+	return true;
+}
+
 /* The return value is only used from resync, where @start == @end. */
 static enum llbitmap_state llbitmap_state_machine(struct llbitmap *llbitmap,
 						  unsigned long start,
 						  unsigned long end,
 						  enum llbitmap_action action)
@@ -2180,10 +2215,31 @@ static void llbitmap_reshape_mark(struct mddev *mddev, sector_t old_pos,
 	write_lock(&llbitmap->reshape_lock);
 	llbitmap_reshape_merge(llbitmap, &old, &new);
 	write_unlock(&llbitmap->reshape_lock);
 }
 
+static bool llbitmap_reshape_can_skip(struct mddev *mddev, sector_t old_pos,
+				      sector_t new_pos)
+{
+	struct llbitmap *llbitmap = mddev->bitmap;
+	sector_t lo = min(old_pos, new_pos);
+	sector_t hi = max(old_pos, new_pos);
+
+	if (!llbitmap || old_pos == new_pos)
+		return false;
+	if (test_bit(BITMAP_WRITE_ERROR, &llbitmap->flags))
+		return false;
+	if (READ_ONCE(mddev->reshape_position) == MaxSector ||
+	    mddev->reshape_backwards)
+		return false;
+	if (mddev->degraded)
+		return false;
+
+	return llbitmap_range_unwritten(llbitmap, lo, hi, true) &&
+	       llbitmap_range_unwritten(llbitmap, lo, hi, false);
+}
+
 static void llbitmap_write_sb(struct llbitmap *llbitmap)
 {
 	int nr_blocks = DIV_ROUND_UP(BITMAP_DATA_OFFSET, llbitmap->io_size);
 
 	bitmap_fill(llbitmap->pctl[0]->dirty, nr_blocks);
@@ -2474,10 +2530,11 @@ static struct bitmap_operations llbitmap_ops = {
 	.dirty_bits		= llbitmap_dirty_bits,
 	.prepare_range		= llbitmap_prepare_range,
 	.reshape_finish		= llbitmap_reshape_finish,
 	.reshape_can_start	= llbitmap_reshape_can_start,
 	.reshape_mark		= llbitmap_reshape_mark,
+	.reshape_can_skip	= llbitmap_reshape_can_skip,
 	.write_all		= llbitmap_write_all,
 
 	.groups			= md_llbitmap_groups,
 };
 
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 964b749bf9a9..eae66deaf9db 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6464,10 +6464,11 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 	int new_data_disks = conf->raid_disks - conf->max_degraded;
 	int i;
 	int dd_idx;
 	sector_t writepos, readpos, safepos;
 	sector_t stripe_addr;
+	sector_t reshape_next;
 	int reshape_sectors;
 	struct list_head stripes;
 	sector_t retn;
 
 	if (sector_nr == 0) {
@@ -6614,10 +6615,27 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 		spin_unlock_irq(&conf->device_lock);
 		wake_up(&conf->wait_for_reshape);
 		sysfs_notify_dirent_safe(mddev->sysfs_completed);
 	}
 
+	reshape_next = conf->reshape_progress +
+		(sector_t)reshape_sectors * new_data_disks;
+	if (!mddev->reshape_backwards &&
+	    md_bitmap_enabled(mddev, false) &&
+	    mddev->bitmap_ops->reshape_can_skip &&
+	    mddev->bitmap_ops->reshape_can_skip(mddev, conf->reshape_progress,
+						reshape_next)) {
+		spin_lock_irq(&conf->device_lock);
+		conf->reshape_progress = reshape_next;
+		spin_unlock_irq(&conf->device_lock);
+		wake_up(&conf->wait_for_reshape);
+		sector_nr += reshape_sectors;
+		retn = reshape_sectors;
+		*skipped = 1;
+		goto finish;
+	}
+
 	INIT_LIST_HEAD(&stripes);
 	for (i = 0; i < reshape_sectors; i += RAID5_STRIPE_SECTORS(conf)) {
 		int j;
 		int skipped_disk = 0;
 		sh = raid5_get_active_stripe(conf, NULL, stripe_addr+i,
-- 
2.51.0
