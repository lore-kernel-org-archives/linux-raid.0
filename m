Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891121;
	b=JBGt5tN0rgwUbqaRfkEwjZpDtArR0zKPYxQ++DQB7tTh8Rg6+7WRIUW+Rvd/wq8T/vmP
	 I1sGfEMyB05PMDmraC05QXiTfdsYc9+lqg3MSXOFwx9LUHpUn6CPdUklIfQRsm2xYjn0a
	 NT84fatwqLtf8XjOHgqHe6EWEKYG/zh3MJalXeekLU8Bm7I7WgL4Unt77rOdRH+lWslsM
	 88U4ll07XVCuOwWe2TlK/HN8KCzpzMOb8qRqXhEysUAdZ/2GkhzvtyzwSsHE9EgjyoZ3z
	 6s5R0q/N88wdnsFmvA8JqaHKcmDnAaQEUOy5wNfsc/lva5e6x5D7PVNNR5xjLq4YGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891121;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=R2Ti4WNWaBJCcT2st74FL6DM0eXaWh4mU5qEr/OoT9Y=;
	b=xVobPnbaClLyGrqcNRVOG+fKXSoU0nFy6s4euUZALS50ZKw290J7h/sn+kCqNQTLL7Ni
	 AOvNjyWYAdJDuf3PYK3AQfnl1F7AwPY/+q1smXjHOKrAJVvu7nhOlFPyuNWW6ZMKDob3p
	 c8c26+AiOqsJJ+qANNCbKVE+NNgbGUrw152HWsGji1hNq4V8UKcMHcpqvgYHYT8WF66hG
	 TR7zWPTFyWDRe+ycMJgGdeKa/7lk1/NIobxbrhZihIn0SznARCgotixMk1YuGKTklVzeM
	 HGvQzUCYutm4R+1rZd8VII6ySIhbcRMLJardwoRWRjGVRAf+ufyHC71hCilUOXb/ZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=VsdFp7bm;
	arc=none smtp.remote-ip=106.153.227.39
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52238606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 08:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52238606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=VsdFp7bm
Received: from sakura.ysato.name by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261210082511167.ZDYB.18412.sakura.ysato.name@nifty.com>;
          Thu, 10 Dec 2026 17:25:11 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id 9AF221C038F;
	Thu, 10 Dec 2026 17:25:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org,
	yo-satoh@sios.com
Subject: [RFC PATCH 1/1] md/bitmap: allow the write-intent bitmap to live on a separate block device
Date: Thu, 10 Dec 2026 17:24:44 +0900
Message-ID: <20261210082448.389528-2-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210082448.389528-1-yoshinori.sato@nifty.com>
References: <20261210082448.389528-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1796891111;
 bh=R2Ti4WNWaBJCcT2st74FL6DM0eXaWh4mU5qEr/OoT9Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=VsdFp7bmTXasgLWTJwfYhV+JeBvys1v0NweQJ+gSrkbqvjVOsASMfrwK7r0hEI21NBYeVaqy
 1S2nkG/zk2LS0DsvMk/2ZDKusFHWP9hnZSrgw5Uhn9cu0PNvu/mG9aHtxIUIFiu+8dvAWxt2sP
 y/xQA7Aaemqwp5UlnJc3/bIhKZbq97beu2e6lUwtTCjpHQAlHavaEPj0mWmFgTBnNp9cmmlNHV
 onsnNDfZV2iJT1TJ7UUkBfDvBVc448wkrnMffvr0TH6qK3g2NkySfMskqnY6i9NYz9S4uOOX62
 LP1C614cVSHdLjsnMERJEBpCncfps4WH6CmD7vZZtXgJbLgg==

Historically the bitmap could be stored in a file (SET_BITMAP_FILE, now
removed) or next to the array superblocks.  Add a third option: a
dedicated block device, selected by writing "dev:MAJ:MIN" to
md/bitmap/location, or "MAJ:MIN" to the new md/bitmap_dev attribute
before the array is started.

The bitmap superblock is read and written at 4KiB into the device using
the existing page-based bitmap code.  The kernel never initialises it;
an invalid superblock fails creation with -EINVAL.  bitmap_info.offset
is left at 0, like file bitmaps, and all places that tested file/offset
now also test ext_bdev_file.

When the array has no persistent metadata, mddev->events restarts from 0
on every start, so bitmap_load() must not compare it with events_cleared
to decide whether dirty bits can be discarded; otherwise dirty bits are
lost across a stop/start of a degraded array.

Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 Documentation/admin-guide/md.rst |  32 ++++++--
 drivers/md/md-bitmap.c           | 129 +++++++++++++++++++++++++------
 drivers/md/md.c                  |  86 ++++++++++++++++-----
 drivers/md/md.h                  |   4 +
 4 files changed, 204 insertions(+), 47 deletions(-)

diff --git a/Documentation/admin-guide/md.rst b/Documentation/admin-guide/md.rst
index 003fd34f73bc..7932d5b261f0 100644
--- a/Documentation/admin-guide/md.rst
+++ b/Documentation/admin-guide/md.rst
@@ -400,6 +400,16 @@ All md devices contain:
      llbitmap
          The lockless internal bitmap
 
+   bitmap_dev
+     [WO] Attach a bitmap device to an array that is not yet running,
+     in the form ``MAJ:MIN``.  ``bitmap/location`` does not exist until
+     a bitmap has been created, so this is the only way to configure a
+     bitmap device before the array is started.  Writing fails with
+     ``-EBUSY`` if the array is running or a bitmap is already
+     configured.  The bitmap is created and loaded from the device when
+     the array is started, and the array fails to start if the bitmap
+     superblock is invalid.  See ``dev:MAJ:MIN`` in ``bitmap/location``.
+
 If bitmap_type is not none, then additional bitmap attributes bitmap/xxx or
 llbitmap/xxx will be created after md device KOBJ_CHANGE event.
 
@@ -409,13 +419,25 @@ If bitmap_type is bitmap, then the md device will also contain:
      This indicates where the write-intent bitmap for the array is
      stored.
 
-     It can be one of ``none``, ``file`` or ``[+-]N``.
+     It can be one of ``none``, ``file``, ``dev:MAJ:MIN`` or ``[+-]N``.
      ``file`` may later be extended to ``file:/file/name``
      ``[+-]N`` means that many sectors from the start of the metadata.
-
-     This is replicated on all devices.  For arrays with externally
-     managed metadata, the offset is from the beginning of the
-     device.
+     ``dev:MAJ:MIN`` means that the bitmap is stored on a separate
+     block device.  The bitmap superblock is located 4KiB from the
+     start of that device, followed by the bitmap bits; the first 4KiB
+     is not used.  The device must already contain a valid bitmap
+     superblock written by user space (e.g. mdadm); the kernel never
+     initialises it, and the write fails with ``-EINVAL`` if the
+     superblock is invalid.  The device is opened exclusively and is
+     released when ``none`` is written or the array is stopped.
+
+     When the array has no persistent metadata (for example one created
+     with ``mdadm --build``), the UUID and event counters in the
+     bitmap superblock cannot be checked against the array, so user
+     space is responsible for pairing the bitmap device with the
+     correct array and members.  If such an array is started degraded,
+     dirty bits are preserved so that a missing device can later be
+     re-added and resynced using the bitmap.
 
   bitmap/chunksize
      The size, in bytes, of the chunk which will be represented by a
diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 8adf6ddca3d6..c7ec19c18c48 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -344,6 +344,26 @@ static void md_bitmap_checkfree(struct bitmap_counts *bitmap, unsigned long page
 
 /* IO operations when bitmap is stored near all superblocks */
 
+static inline struct block_device *bitmap_ext_bdev(struct mddev *mddev)
+{
+	return mddev->bitmap_info.ext_bdev_file ?
+		file_bdev(mddev->bitmap_info.ext_bdev_file) : NULL;
+}
+
+static int bitmap_ext_io(struct block_device *bdev, sector_t sector,
+			 struct page *page, blk_opf_t op)
+{
+	struct bio *bio;
+	int ret;
+
+	bio = bio_alloc(bdev, 1, op | REQ_SYNC, GFP_NOIO);
+	bio->bi_iter.bi_sector = sector;
+	__bio_add_page(bio, page, PAGE_SIZE, 0);
+	ret = submit_bio_wait(bio);
+	bio_put(bio);
+	return ret;
+}
+
 /* choose a good rdev and read the page from there */
 static int read_sb_page(struct mddev *mddev, loff_t offset,
 		struct page *page, unsigned long index, int size)
@@ -352,6 +372,10 @@ static int read_sb_page(struct mddev *mddev, loff_t offset,
 	sector_t sector = mddev->bitmap_info.offset + offset +
 		index * (PAGE_SIZE / SECTOR_SIZE);
 	struct md_rdev *rdev;
+	struct block_device *bdev = bitmap_ext_bdev(mddev);
+
+	if (bdev)	/* have extrnal bitmmap. */
+		return bitmap_ext_io(bdev, sector, page,  REQ_OP_READ);
 
 	rdev_for_each(rdev, mddev) {
 		u32 iosize = roundup(size, bdev_logical_block_size(rdev->bdev));
@@ -486,7 +510,16 @@ static void write_sb_page(struct bitmap *bitmap, unsigned long pg_index,
 			  struct page *page, bool wait)
 {
 	struct mddev *mddev = bitmap->mddev;
-
+	struct block_device *bdev = bitmap_ext_bdev(mddev);
+
+	if (bdev) {
+		int err = bitmap_ext_io(bdev,
+				mddev->bitmap_info.offset + pg_index * (PAGE_SIZE / SECTOR_SIZE),
+				page, REQ_OP_WRITE | REQ_PREFLUSH | REQ_FUA);
+		if (err)
+			set_bit(BITMAP_WRITE_ERROR, &bitmap->flags);
+		return;
+	}
 	do {
 		struct md_rdev *rdev = NULL;
 
@@ -826,7 +859,8 @@ static int md_bitmap_read_sb(struct bitmap *bitmap)
 	struct page *sb_page;
 	loff_t offset = 0;
 
-	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset) {
+	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset &&
+	    !bitmap->mddev->bitmap_info.ext_bdev_file) {
 		chunksize = 128 * 1024 * 1024;
 		daemon_sleep = 5 * HZ;
 		write_behind = 0;
@@ -1227,6 +1261,35 @@ static int md_bitmap_file_test_bit(struct bitmap *bitmap, sector_t block)
 	return set;
 }
 
+int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec)
+{
+	unsigned int maj, min;
+	struct file *f;
+
+	if (sscanf(spec, "%u:%u", &maj, &min) != 2)
+		return -EINVAL;
+	f = bdev_file_open_by_dev(MKDEV(maj, min),
+			BLK_OPEN_READ | BLK_OPEN_WRITE, mddev, NULL);
+	if (IS_ERR(f))
+		return PTR_ERR(f);
+
+	mddev->bitmap_info.ext_bdev_file = f;
+	mddev->bitmap_info.offset = 0;
+	mddev->bitmap_info.space = round_down(
+		bdev_nr_sectors(file_bdev(f)) - mddev->bitmap_info.offset,
+		PAGE_SIZE >> SECTOR_SHIFT);
+	return 0;
+}
+
+void md_bitmap_clear_ext_bdev(struct mddev *mddev)
+{
+	if (!mddev->bitmap_info.ext_bdev_file)
+		return;
+	fput(mddev->bitmap_info.ext_bdev_file);
+	mddev->bitmap_info.ext_bdev_file = NULL;
+	mddev->bitmap_info.space = 0;
+}
+
 /* this gets called when the md device is ready to unplug its underlying
  * (slave) device queues -- before we let any writes go down, we need to
  * sync the dirty pages of the bitmap file to disk */
@@ -1330,7 +1393,7 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 	unsigned long i;
 	int ret;
 
-	if (!file && !mddev->bitmap_info.offset) {
+	if (!file && !mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev_file) {
 		/* No permanent bitmap - fill with '1s'. */
 		store->filemap = NULL;
 		store->file_pages = 0;
@@ -2238,7 +2301,7 @@ static int bitmap_load(struct mddev *mddev)
 	bitmap_close_sync(mddev);
 
 	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	    || (mddev->persistent && bitmap->events_cleared == mddev->events))
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;
@@ -2430,7 +2493,8 @@ static int __bitmap_resize(struct bitmap *bitmap, sector_t blocks,
 
 	chunks = DIV_ROUND_UP_SECTOR_T(blocks, 1 << chunkshift);
 	memset(&store, 0, sizeof(store));
-	if (bitmap->mddev->bitmap_info.offset || bitmap->mddev->bitmap_info.file)
+	if (bitmap->mddev->bitmap_info.offset || bitmap->mddev->bitmap_info.file ||
+	    bitmap->mddev->bitmap_info.ext_bdev_file)
 		ret = md_bitmap_storage_alloc(&store, chunks,
 					      !bitmap->mddev->bitmap_info.external,
 					      mddev_is_clustered(bitmap->mddev)
@@ -2617,7 +2681,11 @@ location_show(struct mddev *mddev, char *page)
 	ssize_t len;
 	if (mddev->bitmap_info.file)
 		len = sprintf(page, "file");
-	else if (mddev->bitmap_info.offset)
+	else if (mddev->bitmap_info.ext_bdev_file) {
+		struct block_device *bd = file_bdev(mddev->bitmap_info.ext_bdev_file);
+
+		len = sprintf(page, "dev:%u:%u", MAJOR(bd->bd_dev), MINOR(bd->bd_dev));
+	} else if (mddev->bitmap_info.offset)
 		len = sprintf(page, "%+lld", (long long)mddev->bitmap_info.offset);
 	else
 		len = sprintf(page, "none");
@@ -2644,7 +2712,7 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 
 	if (mddev->bitmap || mddev->bitmap_info.file ||
-	    mddev->bitmap_info.offset) {
+	    mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file) {
 		/* bitmap already configured.  Only option is to clear it */
 		if (strncmp(buf, "none", 4) != 0) {
 			rv = -EBUSY;
@@ -2662,6 +2730,11 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 			mddev->bitmap_info.file = NULL;
 			fput(f);
 		}
+		if (mddev->bitmap_info.ext_bdev_file) {
+			fput(mddev->bitmap_info.ext_bdev_file);
+			mddev->bitmap_info.ext_bdev_file = NULL;
+			mddev->bitmap_info.space = 0;
+		}
 	} else {
 		/* No bitmap, OK to set a location */
 		long long offset;
@@ -2673,26 +2746,33 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 			rv = -EINVAL;
 			goto out;
 		} else {
-			if (buf[0] == '+')
-				rv = kstrtoll(buf+1, 10, &offset);
-			else
-				rv = kstrtoll(buf, 10, &offset);
-			if (rv)
-				goto out;
-			if (offset == 0) {
-				rv = -EINVAL;
-				goto out;
-			}
-			if (mddev->bitmap_info.external == 0 &&
-			    mddev->major_version == 0 &&
-			    offset != mddev->bitmap_info.default_offset) {
-				rv = -EINVAL;
-				goto out;
-			}
+			if (strncmp(buf, "dev:", 4) == 0) {
+				rv = md_bitmap_set_ext_bdev(mddev, buf + 4);
+				if (rv)
+					goto out;
+			} else {
+				if (buf[0] == '+')
+					rv = kstrtoll(buf+1, 10, &offset);
+				else
+					rv = kstrtoll(buf, 10, &offset);
+				if (rv)
+					goto out;
+				if (offset == 0) {
+					rv = -EINVAL;
+					goto out;
+				}
+				if (mddev->bitmap_info.external == 0 &&
+				    mddev->major_version == 0 &&
+				    offset != mddev->bitmap_info.default_offset) {
+					rv = -EINVAL;
+					goto out;
+				}
 
-			mddev->bitmap_info.offset = offset;
+				mddev->bitmap_info.offset = offset;
+			}
 			md_bitmap_destroy_nosysfs(mddev);
 			mddev->bitmap_id = ID_BITMAP;
+
 			if (!mddev_set_bitmap_ops_nosysfs(mddev))
 				goto bitmap_err;
 
@@ -2721,6 +2801,7 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 	rv = 0;
 out:
+	md_bitmap_clear_ext_bdev(mddev);
 	memalloc_noio_restore(noio_flags);
 	mddev_unlock_and_resume(mddev);
 	if (rv)
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..f2e7ec618f4d 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1360,7 +1360,8 @@ struct super_type  {
  */
 int md_check_no_bitmap(struct mddev *mddev)
 {
-	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset)
+	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset &&
+	    !mddev->bitmap_info.ext_bdev_file)
 		return 0;
 	pr_warn("%s: bitmaps are not supported for %s\n",
 		mdname(mddev), mddev->pers->head.name);
@@ -1515,8 +1516,10 @@ static int super_90_validate(struct mddev *mddev, struct md_rdev *freshest, stru
 		mddev->raid_disks = sb->raid_disks;
 		mddev->dev_sectors = ((sector_t)sb->size) * 2;
 		mddev->events = ev1;
-		mddev->bitmap_info.offset = 0;
-		mddev->bitmap_info.space = 0;
+		if (!mddev->bitmap_info.ext_bdev_file) {
+			mddev->bitmap_info.offset = 0;
+			mddev->bitmap_info.space = 0;
+		}
 		/* bitmap can use 60 K after the 4K superblocks */
 		mddev->bitmap_info.default_offset = MD_SB_BYTES >> 9;
 		mddev->bitmap_info.default_space = 64*2 - (MD_SB_BYTES >> 9);
@@ -1558,7 +1561,8 @@ static int super_90_validate(struct mddev *mddev, struct md_rdev *freshest, stru
 		mddev->max_disks = MD_SB_DISKS;
 
 		if (sb->state & (1<<MD_SB_BITMAP_PRESENT) &&
-		    mddev->bitmap_info.file == NULL) {
+		    mddev->bitmap_info.file == NULL &&
+		    mddev->bitmap_info.ext_bdev_file == NULL) {
 			mddev->bitmap_info.offset =
 				mddev->bitmap_info.default_offset;
 			mddev->bitmap_info.space =
@@ -1684,7 +1688,8 @@ static void super_90_sync(struct mddev *mddev, struct md_rdev *rdev)
 	sb->layout = mddev->layout;
 	sb->chunk_size = mddev->chunk_sectors << 9;
 
-	if (mddev->bitmap && mddev->bitmap_info.file == NULL)
+	if (mddev->bitmap && mddev->bitmap_info.file == NULL &&
+	    mddev->bitmap_info.ext_bdev_file == NULL)
 		sb->state |= (1<<MD_SB_BITMAP_PRESENT);
 
 	sb->disks[0].state = (1<<MD_DISK_REMOVED);
@@ -2032,8 +2037,10 @@ static int super_1_validate(struct mddev *mddev, struct md_rdev *freshest, struc
 		mddev->raid_disks = le32_to_cpu(sb->raid_disks);
 		mddev->dev_sectors = le64_to_cpu(sb->size);
 		mddev->events = ev1;
-		mddev->bitmap_info.offset = 0;
-		mddev->bitmap_info.space = 0;
+		if (!mddev->bitmap_info.ext_bdev_file) {
+			mddev->bitmap_info.offset = 0;
+			mddev->bitmap_info.space = 0;
+		}
 		/* Default location for bitmap is 1K after superblock
 		 * using 3K - total of 4K
 		 */
@@ -2050,7 +2057,7 @@ static int super_1_validate(struct mddev *mddev, struct md_rdev *freshest, struc
 			mddev->logical_block_size = le32_to_cpu(sb->logical_block_size);
 
 		if ((le32_to_cpu(sb->feature_map) & MD_FEATURE_BITMAP_OFFSET) &&
-		    mddev->bitmap_info.file == NULL) {
+		    mddev->bitmap_info.file == NULL && !mddev->bitmap_info.ext_bdev_file)  {
 			mddev->bitmap_info.offset =
 				(__s32)le32_to_cpu(sb->bitmap_offset);
 			/* Metadata doesn't record how much space is available.
@@ -2256,7 +2263,8 @@ static void super_1_sync(struct mddev *mddev, struct md_rdev *rdev)
 	sb->data_offset = cpu_to_le64(rdev->data_offset);
 	sb->data_size = cpu_to_le64(rdev->sectors);
 
-	if (mddev->bitmap && mddev->bitmap_info.file == NULL) {
+	if (mddev->bitmap && mddev->bitmap_info.file == NULL &&
+	    !mddev->bitmap_info.ext_bdev_file) {
 		sb->bitmap_offset = cpu_to_le32((__u32)mddev->bitmap_info.offset);
 		sb->feature_map = cpu_to_le32(MD_FEATURE_BITMAP_OFFSET);
 	}
@@ -2473,7 +2481,8 @@ super_1_allow_new_offset(struct md_rdev *rdev,
 	if (rdev->sb_start + (32+4)*2 > new_offset)
 		return 0;
 
-	if (md_bitmap_registered(mddev) && !mddev->bitmap_info.file) {
+	if (md_bitmap_registered(mddev) && !mddev->bitmap_info.file &&
+	    !mddev->bitmap_info.ext_bdev_file) {
 		struct md_bitmap_stats stats;
 		int err;
 
@@ -6079,6 +6088,25 @@ lbs_store(struct mddev *mddev, const char *buf, size_t len)
 static struct md_sysfs_entry md_logical_block_size =
 __ATTR(logical_block_size, 0644, lbs_show, lbs_store);
 
+static ssize_t
+bitmap_dev_store(struct mddev *mddev, const char *buf, size_t len)
+{
+	int err;
+
+	if (mddev->pers)
+		return -EBUSY;
+	if (mddev->bitmap_info.ext_bdev_file ||
+	    mddev->bitmap_info.file || mddev->bitmap_info.offset)
+		return -EBUSY;
+	err = md_bitmap_set_ext_bdev(mddev, buf);
+	if (err)
+		return err;
+	mddev->bitmap_id = ID_BITMAP;
+	return len;
+}
+static struct md_sysfs_entry md_bitmap_dev =
+__ATTR(bitmap_dev, 0200, null_show, bitmap_dev_store);
+
 static struct attribute *md_default_attrs[] = {
 	&md_level.attr,
 	&md_new_level.attr,
@@ -6101,6 +6129,7 @@ static struct attribute *md_default_attrs[] = {
 	&md_fail_last_dev.attr,
 	&md_serialize_policy.attr,
 	&md_logical_block_size.attr,
+	&md_bitmap_dev.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(md_default);
@@ -6524,7 +6553,7 @@ static enum md_submodule_id md_bitmap_get_id_from_sb(struct mddev *mddev)
 	sector_t sector;
 	u32 version;
 
-	if (!mddev->bitmap_info.offset)
+	if (!mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev_file)
 		return ID_BITMAP_NONE;
 
 	sb_page = alloc_page(GFP_KERNEL);
@@ -6610,6 +6639,11 @@ int md_bitmap_create_nosysfs(struct mddev *mddev)
 	 */
 	mddev->bitmap_ops = NULL;
 
+	if (mddev->bitmap_info.ext_bdev_file) {
+		mddev->bitmap_id = orig_id;
+		return err;
+	}
+
 	sb_id = md_bitmap_get_id_from_sb(mddev);
 	if (sb_id == ID_BITMAP_NONE || sb_id == orig_id) {
 		mddev->bitmap_id = orig_id;
@@ -6818,11 +6852,17 @@ int md_run(struct mddev *mddev)
 		err = -EINVAL;
 	}
 	if (err == 0 && pers->sync_request &&
-	    (mddev->bitmap_info.file || mddev->bitmap_info.offset)) {
+	    (mddev->bitmap_info.file || mddev->bitmap_info.offset ||
+	     mddev->bitmap_info.ext_bdev_file)) {
 		err = md_bitmap_create(mddev);
-		if (err)
+		if (err)  {
 			pr_warn("%s: failed to create bitmap (%d)\n",
 				mdname(mddev), err);
+			if (mddev->bitmap_info.ext_bdev_file) {
+				md_bitmap_clear_ext_bdev(mddev);
+				mddev->bitmap_info.offset = 0;
+			}
+		}
 	}
 	if (err)
 		goto bitmap_abort;
@@ -6884,7 +6924,7 @@ int md_run(struct mddev *mddev)
 		md_update_sb(mddev, 0);
 
 	if (IS_ENABLED(CONFIG_MD_BITMAP) && !mddev->bitmap_info.file &&
-	    !mddev->bitmap_info.offset)
+	    !mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev_file)
 		md_bitmap_set_none(mddev);
 
 	md_new_event();
@@ -7056,6 +7096,8 @@ static void md_clean(struct mddev *mddev)
 	mddev->bitmap_info.daemon_sleep = 0;
 	mddev->bitmap_info.max_write_behind = 0;
 	mddev->bitmap_info.nodes = 0;
+	if (mddev->bitmap_info.ext_bdev_file)
+		md_bitmap_clear_ext_bdev(mddev);
 }
 
 static void __md_stop_writes(struct mddev *mddev)
@@ -7425,7 +7467,8 @@ static int get_array_info(struct mddev *mddev, void __user *arg)
 	info.state         = 0;
 	if (mddev->in_sync)
 		info.state = (1<<MD_SB_CLEAN);
-	if (mddev->bitmap && mddev->bitmap_info.offset)
+	if (mddev->bitmap &&
+	    (mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file))
 		info.state |= (1<<MD_SB_BITMAP_PRESENT);
 	if (mddev_is_clustered(mddev))
 		info.state |= (1<<MD_SB_CLUSTERED);
@@ -7533,13 +7576,15 @@ int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
 	if (!mddev->raid_disks) {
 		int err;
 		/* expecting a device which has a superblock */
-		rdev = md_import_device(dev, mddev->major_version, mddev->minor_version);
+		rdev = md_import_device(dev,
+					mddev->persistent ? mddev->major_version : -2,
+					mddev->persistent ? mddev->minor_version : -1);
 		if (IS_ERR(rdev)) {
 			pr_warn("md: md_import_device returned %ld\n",
 				PTR_ERR(rdev));
 			return PTR_ERR(rdev);
 		}
-		if (!list_empty(&mddev->disks)) {
+		if (!list_empty(&mddev->disks) && mddev->persistent) {
 			struct md_rdev *rdev0
 				= list_entry(mddev->disks.next,
 					     struct md_rdev, same_set);
@@ -8133,7 +8178,8 @@ static int update_array_info(struct mddev *mddev, mdu_array_info_t *info)
 	int state = 0;
 
 	/* calculate expected state,ignoring low bits */
-	if (mddev->bitmap && mddev->bitmap_info.offset)
+	if (mddev->bitmap &&
+	    (mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file))
 		state |= (1 << MD_SB_BITMAP_PRESENT);
 
 	if (mddev->major_version != info->major_version ||
@@ -8192,6 +8238,10 @@ static int update_array_info(struct mddev *mddev, mdu_array_info_t *info)
 			rv = -EBUSY;
 			goto err;
 		}
+		if (mddev->bitmap_info.ext_bdev_file) {
+			rv = -EBUSY;
+			goto err;
+		}
 		if (info->state & (1<<MD_SB_BITMAP_PRESENT)) {
 			/* add the bitmap */
 			if (mddev->bitmap) {
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..b82b30b3b8f9 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -588,6 +588,7 @@ struct mddev {
 						 * For external metadata, offset
 						 * from start of device.
 						 */
+		struct file		*ext_bdev_file; /* the bitmap dev */
 		unsigned long		space; /* space available at this offset */
 		loff_t			default_offset; /* this is the offset to use when
 							 * hot-adding a bitmap.  It should
@@ -975,6 +976,9 @@ extern void mddev_destroy_serial_pool(struct mddev *mddev,
 struct md_rdev *md_find_rdev_nr_rcu(struct mddev *mddev, int nr);
 struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev);
 
+extern int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec);
+extern void md_bitmap_clear_ext_bdev(struct mddev *mddev);
+
 static inline bool is_rdev_broken(struct md_rdev *rdev)
 {
 	return !disk_live(rdev->bdev->bd_disk);
-- 
2.47.3

