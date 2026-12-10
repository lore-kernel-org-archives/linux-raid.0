Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892892;
	b=HcNwuECQv4Q07KYHkRvBo6s6SVogNTw74tRvINjh/xIpxgtghuWZjercaECe4RtKe1Qo
	 GpvXwb5dyjrrn32vjxpKyZbnzFSzPGr358g64oCFvDf/Kb9mw+BgDa2hBR7I3LOgqpnXt
	 Itr614X5ecIQ50DiuEYeUPtLQOlewOJQxxnleYsFu6x2eGk0zHbaj3u625VsaaBbb9vS5
	 SHNsOsSvbX8ROG0BDSgykbci3HXvkJ2CjrdJDxwj89kpdV4GRrjSpgW/sIbr9fkQqYH4A
	 2RoXq1crK2DMmN3dkXCF2Vb7tJHUxIw74T7BIyy8g4dpucYfaWhQ/WjLesWlW9OAsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CH4HEMRg49Hnowyteucv042bcQSHAqHOXMx/vb08eUg=;
	b=JhMwt4Ng8qsQO87zEogIJvWDk5jZJeFSQc7RdT2NmZfk3NoWpaxBAuXrEmQ5nlT/G0yB
	 lhlB+lWHwj5SE42CNxpCg1Syf/9ObrXJflYrQI64VoTWC8zGmbKIiLldp++UqjFceWZ8z
	 Q1w38zz+FqiokboBnevqMizbQASUDp9Dv6dnPzy4SJjjI9a4zwzuYzJildOSTliqrJLBF
	 ZhPn+tKe/EseOmDVQ2T8eaJOh+JI1feku3Z+DwK+6dzCK/unjLEUCQjC9Iupfu5XaWMTw
	 bS60rrvMAxjj995kgnhshGLhjzcM5F61Sc3TGWAJFKG6JXLsfVBSe/HJRXmK13YNkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLwrOGUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ACD60A5BDE;
	Thu, 10 Dec 2026 08:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLwrOGUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653261F00A07;
	Thu, 10 Dec 2026 08:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892892;
	bh=CH4HEMRg49Hnowyteucv042bcQSHAqHOXMx/vb08eUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XLwrOGUGJabozP5iXKs71zzPJn3wuiVMT+mIlFR1InRdTiWZKgSy1ZgrdHip0nFFx
	 bjAkQmOY50gzxkLnigZUUgdsN8L18P2jksiDJrO2FxRR9o/Hkf1ejycNXbupj27WeU
	 lh7gKDKMXe9FTmvsc4m3gqFblhEnhuX242YBpIcT+1FiSpWpZTZVDn8wCOMKo6sOZJ
	 Ne1C32Lxv18d1xO4prWlrAr+g1WEVqKxTs3L8xq7nxgD3dwvvgb+HWY9h1YE5lMLV5
	 YSrq3iVW04swOiHnMGjhSQMh/DTu0KJu3yTJfyLamFUsHbW36O7PqnqR/cXU7sGD7z
	 NFSNiU2z4C+Hw==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: support online conversion to llbitmap
Date: Thu, 10 Dec 2026 16:53:55 +0800
Message-ID: <20261210085356.413116-25-yukuai@kernel.org>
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

bitmap_type can select llbitmap before a bitmap is created, but once an
array has no active bitmap or already has the legacy bitmap active there
is no online path to switch to llbitmap. bitmap_type_store() rejects any
active bitmap_ops, and legacy bitmap/location only creates or removes the
legacy bitmap implementation.

Add a narrow online conversion path for writing "llbitmap" to
bitmap_type. The conversion supports active persistent v1 arrays with
no bitmap or the internal legacy bitmap. It rejects bitmap files,
external or clustered metadata, unsupported personalities, and arrays
that are already running recovery, resync, or reshape.

Flush and detach the old bitmap operations before marking the md v1
superblock with an in-progress feature bit. Keep the old bitmap alive
until llbitmap creation succeeds. Initialize converted bits as need-sync
for parity arrays or dirty for mirror arrays. After llbitmap is ready,
clear the marker and schedule a resync pass.

Reuse the legacy bitmap offset when present, including negative offsets
used by v1.0 metadata. Without a bitmap, round the default offset up to
the array logical block size: two 512-byte sectors on 512-byte devices,
or eight sectors on 4Kn devices. This avoids unaligned bitmap writes
that can disable a healthy 4Kn member during conversion.

If creation fails, restore the legacy bitmap and its offset, space,
chunk size and daemon interval before updating its superblock. llbitmap
initialization changes the units of the shared chunk size and interval;
leaving these changed would make the restored legacy bitmap invalid and
prevent ordinary assembly.

Record the chosen bitmap location in the conversion marker even when
there was no bitmap. If power is lost before the marker is cleared,
assembly uses the recorded location to create a fresh llbitmap, marks
every bit need-sync, forces resync from zero, and clears the marker on
the next metadata update. This avoids trusting incomplete llbitmap
contents or falling back to an unaligned default location.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c       |  18 +++-
 drivers/md/md.c                | 155 +++++++++++++++++++++++++++++----
 drivers/md/md.h                |   2 +
 include/uapi/linux/raid/md_p.h |   2 +
 4 files changed, 157 insertions(+), 20 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 2d2cdc6aa285..90ee1c7f2263 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1028,14 +1028,18 @@ llbitmap_rmerge_state(struct llbitmap *llbitmap,
 	return BitUnwritten;
 }
 
 static void llbitmap_init_state(struct llbitmap *llbitmap)
 {
+	struct mddev *mddev = llbitmap->mddev;
 	enum llbitmap_state state = BitUnwritten;
 	unsigned long i;
 
-	if (test_and_clear_bit(BITMAP_CLEAN, &llbitmap->flags)) {
+	if (test_bit(MD_ARRAY_FIRST_USE, &mddev->flags)) {
+		state = test_bit(MD_RECOVERY_SYNC, &mddev->recovery) ?
+			BitDirty : BitNeedSync;
+	} else if (test_and_clear_bit(BITMAP_CLEAN, &llbitmap->flags)) {
 		state = BitClean;
 	}
 
 	for (i = 0; i < llbitmap->chunks; i++)
 		llbitmap_write(llbitmap, state, i);
@@ -1294,19 +1298,19 @@ static int llbitmap_init(struct llbitmap *llbitmap)
 	llbitmap->chunkshift = ffz(~chunksize);
 	llbitmap->chunksize = chunksize;
 	llbitmap->chunks = chunks;
 	llbitmap->sync_size = blocks;
 	llbitmap_refresh_reshape(llbitmap);
+	mddev->bitmap_info.chunksize = chunksize;
 	mddev->bitmap_info.daemon_sleep = DEFAULT_DAEMON_SLEEP;
 
 	ret = llbitmap_alloc_pages(llbitmap);
 	if (ret)
 		return ret;
 
 	llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
 			       BitmapActionInit);
-	/* flush initial llbitmap to disk */
 	__llbitmap_flush(mddev);
 
 	return 0;
 }
 
@@ -1521,11 +1525,16 @@ static int llbitmap_create(struct mddev *mddev)
 	atomic_set(&llbitmap->behind_writes, 0);
 	init_waitqueue_head(&llbitmap->behind_wait);
 
 	mutex_lock(&mddev->bitmap_info.mutex);
 	mddev->bitmap = llbitmap;
-	ret = llbitmap_read_sb(llbitmap);
+	if (test_bit(MD_ARRAY_FIRST_USE, &mddev->flags)) {
+		ret = llbitmap_init(llbitmap);
+		clear_bit(MD_ARRAY_FIRST_USE, &mddev->flags);
+	} else {
+		ret = llbitmap_read_sb(llbitmap);
+	}
 	if (ret)
 		mddev->bitmap = NULL;
 	mutex_unlock(&mddev->bitmap_info.mutex);
 	if (ret) {
 		kfree(llbitmap);
@@ -2396,10 +2405,13 @@ static void llbitmap_update_sb(void *data)
 
 	if (mddev->events < llbitmap->events_cleared)
 		llbitmap->events_cleared = mddev->events;
 
 	sb = kmap_local_page(sb_page);
+	sb->magic = cpu_to_le32(BITMAP_MAGIC);
+	sb->version = cpu_to_le32(BITMAP_MAJOR_LOCKLESS);
+	memcpy(sb->uuid, mddev->uuid, 16);
 	sb->events = cpu_to_le64(mddev->events);
 	sb->state = cpu_to_le32(llbitmap->flags & ~BIT(BITMAP_SHUTDOWN));
 	sb->chunksize = cpu_to_le32(llbitmap->chunksize);
 	sb->sync_size = cpu_to_le64(llbitmap->sync_size);
 	sb->events_cleared = cpu_to_le64(llbitmap->events_cleared);
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 0eaa7d77c081..0ec1dcf32bd2 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2101,19 +2101,31 @@ static int super_1_validate(struct mddev *mddev, struct md_rdev *freshest, struc
 		mddev->bitmap_info.default_offset = 1024 >> 9;
 		mddev->bitmap_info.default_space = (4096-1024) >> 9;
 		mddev->reshape_backwards = 0;
 
 		mddev->resync_offset = le64_to_cpu(sb->resync_offset);
+		if (le32_to_cpu(sb->feature_map) & MD_FEATURE_LLBITMAP_CONVERTING) {
+			mddev->resync_offset = 0;
+			mddev->bitmap_id = ID_LLBITMAP;
+			set_bit(MD_ARRAY_FIRST_USE, &mddev->flags);
+			set_bit(MD_LLBITMAP_CONVERTING, &mddev->flags);
+		}
 		memcpy(mddev->uuid, sb->set_uuid, 16);
 
 		mddev->max_disks =  (4096-256)/2;
 
 		if (!mddev->logical_block_size)
 			mddev->logical_block_size = le32_to_cpu(sb->logical_block_size);
 
-		if ((le32_to_cpu(sb->feature_map) & MD_FEATURE_BITMAP_OFFSET) &&
-		    mddev->bitmap_info.file == NULL) {
+		if (test_bit(MD_LLBITMAP_CONVERTING, &mddev->flags)) {
+			mddev->bitmap_info.offset =
+				(le32_to_cpu(sb->feature_map) & MD_FEATURE_BITMAP_OFFSET) ?
+				(__s32)le32_to_cpu(sb->bitmap_offset) :
+				mddev->bitmap_info.default_offset;
+			mddev->bitmap_info.space = mddev->bitmap_info.default_space;
+		} else if ((le32_to_cpu(sb->feature_map) & MD_FEATURE_BITMAP_OFFSET) &&
+			   !mddev->bitmap_info.file) {
 			mddev->bitmap_info.offset =
 				(__s32)le32_to_cpu(sb->bitmap_offset);
 			/* Metadata doesn't record how much space is available.
 			 * For 1.0, we assume we can use up to the superblock
 			 * if before, else to 4K beyond superblock.
@@ -2315,11 +2327,12 @@ static void super_1_sync(struct mddev *mddev, struct md_rdev *rdev)
 	else
 		sb->devflags &= ~WriteMostly1;
 	sb->data_offset = cpu_to_le64(rdev->data_offset);
 	sb->data_size = cpu_to_le64(rdev->sectors);
 
-	if (mddev->bitmap && mddev->bitmap_info.file == NULL) {
+	if ((mddev->bitmap || test_bit(MD_LLBITMAP_CONVERTING, &mddev->flags)) &&
+	    !mddev->bitmap_info.file) {
 		sb->bitmap_offset = cpu_to_le32((__u32)mddev->bitmap_info.offset);
 		sb->feature_map = cpu_to_le32(MD_FEATURE_BITMAP_OFFSET);
 	}
 
 	if (rdev->raid_disk >= 0 && !test_bit(Journal, &rdev->flags) &&
@@ -2423,10 +2436,12 @@ static void super_1_sync(struct mddev *mddev, struct md_rdev *rdev)
 		else
 			sb->feature_map |= cpu_to_le32(MD_FEATURE_PPL);
 		sb->ppl.offset = cpu_to_le16(rdev->ppl.offset);
 		sb->ppl.size = cpu_to_le16(rdev->ppl.size);
 	}
+	if (test_bit(MD_LLBITMAP_CONVERTING, &mddev->flags))
+		sb->feature_map |= cpu_to_le32(MD_FEATURE_LLBITMAP_CONVERTING);
 
 	rdev_for_each(rdev2, mddev) {
 		i = rdev2->desc_nr;
 		if (test_bit(Faulty, &rdev2->flags))
 			sb->dev_roles[i] = cpu_to_le16(MD_DISK_ROLE_FAULTY);
@@ -4392,10 +4407,109 @@ new_level_store(struct mddev *mddev, const char *buf, size_t len)
 	return len;
 }
 static struct md_sysfs_entry md_new_level =
 __ATTR(new_level, 0664, new_level_show, new_level_store);
 
+static int md_bitmap_store_llbitmap(struct mddev *mddev)
+{
+	enum md_submodule_id old_id = mddev->bitmap_id;
+	struct bitmap_operations *old_ops = mddev->bitmap_ops;
+	void *old_bitmap = mddev->bitmap;
+	loff_t old_offset = mddev->bitmap_info.offset;
+	unsigned long old_space = mddev->bitmap_info.space;
+	unsigned long old_chunksize = mddev->bitmap_info.chunksize;
+	unsigned long old_daemon_sleep = mddev->bitmap_info.daemon_sleep;
+	int err;
+
+	err = mddev_suspend_and_lock(mddev);
+	if (err)
+		return err;
+
+	if (mddev->bitmap_id == ID_LLBITMAP)
+		goto out;
+
+	err = -EOPNOTSUPP;
+	if ((mddev->bitmap_id != ID_BITMAP_NONE && mddev->bitmap_id != ID_BITMAP) ||
+	    mddev->major_version != 1 || mddev->bitmap_info.file ||
+	    mddev->bitmap_info.external || mddev->bitmap_info.nodes)
+		goto out;
+
+	err = -EBUSY;
+	if (!mddev->pers || !mddev->pers->sync_request || !mddev->thread ||
+	    mddev->recovery || mddev->sync_thread)
+		goto out;
+
+	if (old_bitmap)
+		old_ops->flush(mddev);
+	if (!mddev_is_dm(mddev) && mddev->bitmap_ops &&
+	    mddev->bitmap_ops->groups)
+		md_bitmap_sysfs_del(mddev);
+	mddev->bitmap_ops = NULL;
+	mddev->bitmap_info.offset = old_bitmap ? old_offset :
+			round_up(mddev->bitmap_info.default_offset,
+				 bdev_logical_block_size(mddev->gendisk->part0) >> 9);
+	mddev->bitmap_info.space = mddev->bitmap_info.default_space;
+
+	set_bit(MD_LLBITMAP_CONVERTING, &mddev->flags);
+	set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
+	md_update_sb(mddev, 1);
+	if (test_bit(MD_SB_NEED_REWRITE, &mddev->sb_flags)) {
+		err = -EIO;
+		goto restore;
+	}
+
+	mddev->bitmap_id = ID_LLBITMAP;
+	err = -ENOENT;
+	if (!mddev_set_bitmap_ops_nosysfs(mddev))
+		goto restore;
+	if (!mddev_is_dm(mddev) && mddev->bitmap_ops->groups)
+		md_bitmap_sysfs_add(mddev);
+
+	if (!raid_is_456(mddev))
+		set_bit(MD_RECOVERY_SYNC, &mddev->recovery);
+	set_bit(MD_ARRAY_FIRST_USE, &mddev->flags);
+	err = mddev->bitmap_ops->create(mddev);
+	clear_bit(MD_ARRAY_FIRST_USE, &mddev->flags);
+	if (err) {
+		clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
+		if (!mddev_is_dm(mddev) && mddev->bitmap_ops &&
+		    mddev->bitmap_ops->groups)
+			md_bitmap_sysfs_del(mddev);
+		mddev->bitmap_ops = NULL;
+		goto restore;
+	}
+
+	if (old_bitmap) {
+		if (!test_bit(MD_SERIALIZE_POLICY, &mddev->flags))
+			mddev_destroy_serial_pool(mddev, NULL);
+		old_ops->free(old_bitmap);
+	}
+
+	set_bit(MD_RECOVERY_SYNC, &mddev->recovery);
+	set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
+	clear_bit(MD_LLBITMAP_CONVERTING, &mddev->flags);
+	set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
+	md_update_sb(mddev, 1);
+	goto out;
+restore:
+	clear_bit(MD_LLBITMAP_CONVERTING, &mddev->flags);
+	mddev->bitmap = old_bitmap;
+	mddev->bitmap_id = old_id;
+	mddev->bitmap_info.offset = old_offset;
+	mddev->bitmap_info.space = old_space;
+	mddev->bitmap_info.chunksize = old_chunksize;
+	mddev->bitmap_info.daemon_sleep = old_daemon_sleep;
+	if (!mddev->bitmap_ops && mddev_set_bitmap_ops_nosysfs(mddev) &&
+	    !mddev_is_dm(mddev) && mddev->bitmap_ops->groups)
+		md_bitmap_sysfs_add(mddev);
+	set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
+	md_update_sb(mddev, 1);
+out:
+	mddev_unlock_and_resume(mddev);
+	return err;
+}
+
 static ssize_t
 bitmap_type_show(struct mddev *mddev, char *page)
 {
 	struct md_submodule_head *head;
 	unsigned long i;
@@ -4430,47 +4544,47 @@ bitmap_type_store(struct mddev *mddev, const char *buf, size_t len)
 	unsigned long i;
 	int err = 0;
 
 	xa_lock(&md_submodule);
 
-	if (mddev->bitmap_ops) {
-		err = -EBUSY;
-		goto out;
-	}
-
 	if (cmd_match(buf, "none")) {
-		mddev->bitmap_id = ID_BITMAP_NONE;
+		id = ID_BITMAP_NONE;
 		goto out;
 	}
 
 	xa_for_each(&md_submodule, i, head) {
 		if (head->type == MD_BITMAP && cmd_match(buf, head->name)) {
-			mddev->bitmap_id = head->id;
+			id = head->id;
 			goto out;
 		}
 	}
 
 	err = kstrtoint(buf, 10, &id);
 	if (err)
 		goto out;
 
-	if (id == ID_BITMAP_NONE) {
-		mddev->bitmap_id = id;
+	if (id == ID_BITMAP_NONE)
 		goto out;
-	}
 
 	head = xa_load(&md_submodule, id);
-	if (head && head->type == MD_BITMAP) {
-		mddev->bitmap_id = id;
+	if (head && head->type == MD_BITMAP)
 		goto out;
-	}
 
 	err = -ENOENT;
 
 out:
 	xa_unlock(&md_submodule);
-	return err ? err : len;
+	if (err)
+		return err;
+	if (!mddev->pers && !mddev->bitmap_ops) {
+		mddev->bitmap_id = id;
+		return len;
+	}
+	if (id != ID_LLBITMAP)
+		return -EBUSY;
+
+	return md_bitmap_store_llbitmap(mddev) ?: len;
 }
 
 static struct md_sysfs_entry md_bitmap_type =
 __ATTR(bitmap_type, 0664, bitmap_type_show, bitmap_type_store);
 
@@ -6827,10 +6941,15 @@ int md_run(struct mddev *mddev)
 			return -EINVAL;
 		err = analyze_sbs(mddev);
 		if (err)
 			return -EINVAL;
 	}
+	if (mddev->bitmap_id == ID_LLBITMAP && !mddev->bitmap_info.offset) {
+		mddev->bitmap_info.offset = mddev->bitmap_info.default_offset;
+		mddev->bitmap_info.space = mddev->bitmap_info.default_space;
+		set_bit(MD_ARRAY_FIRST_USE, &mddev->flags);
+	}
 
 	if (mddev->level != LEVEL_NONE)
 		request_module("md-level-%d", mddev->level);
 	else if (mddev->clevel[0])
 		request_module("md-%s", mddev->clevel);
@@ -6951,10 +7070,12 @@ int md_run(struct mddev *mddev)
 			pr_warn("%s: failed to create bitmap (%d)\n",
 				mdname(mddev), err);
 	}
 	if (err)
 		goto bitmap_abort;
+	if (test_and_clear_bit(MD_LLBITMAP_CONVERTING, &mddev->flags))
+		set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
 
 	if (mddev->bitmap_info.max_write_behind > 0) {
 		bool create_pool = false;
 
 		rdev_for_each(rdev, mddev) {
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 0bd7387e4b83..146bc1f74472 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -346,10 +346,11 @@ struct md_cluster_operations;
  * @MD_DELETED: This device is being deleted
  * @MD_HAS_SUPERBLOCK: There is persistence sb in member disks.
  * @MD_FAILLAST_DEV: Allow last rdev to be removed.
  * @MD_SERIALIZE_POLICY: Enforce write IO is not reordered, just used by raid1.
  * @MD_DM_SUSPENDING: This DM raid device is suspending.
+ * @MD_LLBITMAP_CONVERTING: llbitmap online conversion is not committed.
  * @MD_HAS_WRITE_ZEROES: All active members support write zeroes with unmap.
  * @MD_NO_DISCARD: No active member supports discard.
  * @MD_FAST_DISCARD: Use the core fast discard path for this personality.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
@@ -369,10 +370,11 @@ enum mddev_flags {
 	MD_DELETED,
 	MD_HAS_SUPERBLOCK,
 	MD_FAILLAST_DEV,
 	MD_SERIALIZE_POLICY,
 	MD_DM_SUSPENDING,
+	MD_LLBITMAP_CONVERTING,
 	MD_HAS_WRITE_ZEROES,
 	MD_NO_DISCARD,
 	MD_FAST_DISCARD,
 };
 
diff --git a/include/uapi/linux/raid/md_p.h b/include/uapi/linux/raid/md_p.h
index 310068bb2a1d..887908c9708c 100644
--- a/include/uapi/linux/raid/md_p.h
+++ b/include/uapi/linux/raid/md_p.h
@@ -325,10 +325,11 @@ struct mdp_superblock_1 {
 #define	MD_FEATURE_CLUSTERED		256 /* clustered MD */
 #define	MD_FEATURE_JOURNAL		512 /* support write cache */
 #define	MD_FEATURE_PPL			1024 /* support PPL */
 #define	MD_FEATURE_MULTIPLE_PPLS	2048 /* support for multiple PPLs */
 #define	MD_FEATURE_RAID0_LAYOUT		4096 /* layout is meaningful for RAID0 */
+#define	MD_FEATURE_LLBITMAP_CONVERTING	8192 /* llbitmap conversion in progress */
 #define	MD_FEATURE_ALL			(MD_FEATURE_BITMAP_OFFSET	\
 					|MD_FEATURE_RECOVERY_OFFSET	\
 					|MD_FEATURE_RESHAPE_ACTIVE	\
 					|MD_FEATURE_BAD_BLOCKS		\
 					|MD_FEATURE_REPLACEMENT		\
@@ -338,10 +339,11 @@ struct mdp_superblock_1 {
 					|MD_FEATURE_CLUSTERED		\
 					|MD_FEATURE_JOURNAL		\
 					|MD_FEATURE_PPL			\
 					|MD_FEATURE_MULTIPLE_PPLS	\
 					|MD_FEATURE_RAID0_LAYOUT	\
+					| MD_FEATURE_LLBITMAP_CONVERTING \
 					)
 
 struct r5l_payload_header {
 	__le16 type;
 	__le16 flags;
-- 
2.51.0
