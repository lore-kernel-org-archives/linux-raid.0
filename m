Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843200;
	b=RV6Hf+RlwesvacKms8wU3csNkaDTaoJN7FU5QHoIK0KbO8kPX3cdLAQ29u5AbFKAxSle
	 I/60QGZkgjUX9WKKM+1DVX6/0zE8RBvtbwJ5qYPPxbXd8f14ynXeqrAGG78pSNTKfkQzV
	 9hm1a18i1sYg1XCPNRGYNLglMaRSHhyF9g1Akz7rqnutJDD9DGE55tw0SDkM3//tRpwMH
	 gGS2wAYbmnaVeoxMJoXg9MWa6ZdChQcKCzw7w+hBo+T9Nuh1e5+CiF7e4mV1VMDPGru3a
	 LdPk4JMNWdyZ9Dplud20qcYPzNUoXfKnLYhd97y/MrJdYxi6gDBl6+5B4tH9ECR94og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843200;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=9ffyWOfZHJM0zoWSxk19i5J/N1SBCMpFore6C6FITNg=;
	b=GWljW8UX/ZLG4WyjC+EoC9pdBee5jUF+fdj32K5tF+aXvmvNMMRHjZumgVKyh7cWtwjT
	 54XODDJVW6y6yXv5og6gipTfzdgG/MjF5Z14hj6hfFdLIU7yMLkBws3Him8QbVgGWI9uB
	 O9kBflO0oEw3KsSz3KNcQ3yEfNl4afJroUBxm57ACc1QBbU0MoKgBL6Gu2AWpELUn/knj
	 +9626L3nYLcWpqSY3iW0q+tK0HnVYe1yIk4BG0MJKA4dqH2vilg7TjTnqqnZj+ii4gfj4
	 ZLIWk/1KmspGRGpAl0SN7F2NWDswNJEkw0kHUJbrPA/Ba4sop++Lu1SOztHCy4iPtqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=eKjc2Dql;
	arc=none smtp.remote-ip=106.153.227.39
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20792606A33A
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20792606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=eKjc2Dql
Received: from sakura.ysato.name by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261221085310987.IDUY.18412.sakura.ysato.name@nifty.com>;
          Mon, 21 Dec 2026 17:53:10 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id 61AB91C0488;
	Mon, 21 Dec 2026 17:53:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [RFC PATCH v2 2/4] md/bitmap: allow the write-intent bitmap to live on a separate block device
Date: Mon, 21 Dec 2026 17:53:02 +0900
Message-ID: <20261221085306.106606-3-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221085306.106606-1-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1797843191;
 bh=9ffyWOfZHJM0zoWSxk19i5J/N1SBCMpFore6C6FITNg=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=eKjc2Dql3eyMmH4nNBqycRa+9UToApyxMH7QSoGk1CftDPxfcpi2ofiIWFTgvUCxcUoRxzmU
 kP0+t45imE6FxBOIYTGTMI6oRX7Pp9oH35XUOQKGU3Ct4YlPSxZO/gD+vjNDukp2IovrcXGcj1
 f/r7tHMGBYzp8Zo3vl07P7ULTijX8ouvd547/IIw9BkRZUItqejoFLyMhFjEtTsEPz+4VrrUIW
 TGNQ04CBf2UglWNXHtjqGwv/5vPtVciqkjiF2GoMwbTf0v0ezYcYSeXyWCRrPSJsVNbL87Q/FL
 mo2bF6RIHamcAap+VZS/beVhpQk2JuM1L2ihEkiWHm51a0ZA==

The bitmap can be stored next to the array superblocks or in a file
(SET_BITMAP_FILE).  Add another option: a dedicated block device,
selected by writing "dev:MAJ:MIN" to md/bitmap/location, or "MAJ:MIN" to
the new md/bitmap_dev attribute before the array is started.

The bitmap superblock is at sector 0 of the device, followed by the bits,
and is read and written with the existing page-based bitmap code.  The
kernel never initialises it; an invalid superblock fails creation with
-EINVAL, and a device too small for the bits fails with -ENOSPC.
bitmap_info.offset is left at 0, like file bitmaps, and everything that
tested file/offset now also tests ext_bdev_file.  The device is opened
exclusively and released when "none" is written, when creation fails, and
when the array is stopped or removed.  It is not recorded in the member
superblocks.  llbitmap does not support it.

The device must not be the array itself, an md device or a disk that
holds a member.

For an array without persistent metadata (e.g. one created with
mdadm --build), the UUID and event counters of the bitmap cannot be
validated; as with file bitmaps, pairing the bitmap with the array is
up to user space.

Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 drivers/md/md-bitmap.c   | 266 ++++++++++++++++++++++++++++++++++-----
 drivers/md/md-llbitmap.c |   2 +-
 drivers/md/md.c          |  87 ++++++++++---
 drivers/md/md.h          |  18 ++-
 4 files changed, 325 insertions(+), 48 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 8adf6ddca3d6..4a63edc76be3 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -344,6 +344,57 @@ static void md_bitmap_checkfree(struct bitmap_counts *bitmap, unsigned long page
 
 /* IO operations when bitmap is stored near all superblocks */
 
+static inline struct block_device *bitmap_ext_bdev(struct mddev *mddev)
+{
+	return mddev->bitmap_info.ext_bdev_file ?
+		file_bdev(mddev->bitmap_info.ext_bdev_file) : NULL;
+}
+
+static int bitmap_ext_read(struct block_device *bdev, sector_t sector,
+			   struct page *page, int size)
+{
+	struct bio_vec bvec;
+	struct bio bio;
+	int ret;
+
+	bio_init(&bio, bdev, &bvec, 1, REQ_OP_READ | REQ_SYNC);
+	bio.bi_iter.bi_sector = sector;
+	__bio_add_page(&bio, page,
+		       roundup(size, bdev_logical_block_size(bdev)), 0);
+	ret = submit_bio_wait(&bio);
+	bio_uninit(&bio);
+	return ret;
+}
+
+static void bitmap_ext_write_end(struct bio *bio)
+{
+	struct bitmap *bitmap = bio->bi_private;
+	struct mddev *mddev = bitmap->mddev;
+
+	if (bio->bi_status)
+		set_bit(BITMAP_WRITE_ERROR, &bitmap->flags);
+	bio_put(bio);
+	if (atomic_dec_and_test(&mddev->pending_writes))
+		wake_up(&mddev->sb_wait);
+}
+
+static void bitmap_ext_write(struct bitmap *bitmap, sector_t sector,
+			     struct page *page, unsigned int len)
+{
+	struct mddev *mddev = bitmap->mddev;
+	struct bio *bio;
+
+	bio = bio_alloc_bioset(bitmap_ext_bdev(mddev), 1,
+			       REQ_OP_WRITE | REQ_SYNC | REQ_PREFLUSH | REQ_FUA,
+			       GFP_NOIO, &mddev->sync_set);
+	bio->bi_iter.bi_sector = sector;
+	__bio_add_page(bio, page, len, 0);
+	bio->bi_private = bitmap;
+	bio->bi_end_io = bitmap_ext_write_end;
+	atomic_inc(&mddev->pending_writes);
+	submit_bio(bio);
+}
+
 /* choose a good rdev and read the page from there */
 static int read_sb_page(struct mddev *mddev, loff_t offset,
 		struct page *page, unsigned long index, int size)
@@ -352,6 +403,10 @@ static int read_sb_page(struct mddev *mddev, loff_t offset,
 	sector_t sector = mddev->bitmap_info.offset + offset +
 		index * (PAGE_SIZE / SECTOR_SIZE);
 	struct md_rdev *rdev;
+	struct block_device *bdev = bitmap_ext_bdev(mddev);
+
+	if (bdev)	/* have external bitmap. */
+		return bitmap_ext_read(bdev, sector, page, size);
 
 	rdev_for_each(rdev, mddev) {
 		u32 iosize = roundup(size, bdev_logical_block_size(rdev->bdev));
@@ -425,6 +480,19 @@ static unsigned int bitmap_io_size(unsigned int io_size, unsigned int opt_size,
 	return 0;
 }
 
+static unsigned int bitmap_last_page_size(struct bitmap_storage *store,
+					  unsigned long pg_index)
+{
+	unsigned int last;
+
+	/* we compare length (page numbers), not page offset. */
+	if ((pg_index - store->sb_index) != store->file_pages - 1)
+		return 0;
+
+	last = store->bytes & (PAGE_SIZE - 1);
+	return last ? last : PAGE_SIZE;
+}
+
 static int __write_sb_page(struct md_rdev *rdev, struct bitmap *bitmap,
 			   unsigned long pg_index, struct page *page)
 {
@@ -438,14 +506,12 @@ static int __write_sb_page(struct md_rdev *rdev, struct bitmap *bitmap,
 	unsigned int size = PAGE_SIZE;
 	unsigned int opt_size = PAGE_SIZE;
 	sector_t doff;
+	unsigned int last_page_size;
 
 	bdev = (rdev->meta_bdev) ? rdev->meta_bdev : rdev->bdev;
-	/* we compare length (page numbers), not page offset. */
-	if ((pg_index - store->sb_index) == num_pages - 1) {
-		unsigned int last_page_size = store->bytes & (PAGE_SIZE - 1);
 
-		if (last_page_size == 0)
-			last_page_size = PAGE_SIZE;
+	last_page_size = bitmap_last_page_size(store, pg_index);
+	if (last_page_size) {
 		size = roundup(last_page_size, bdev_logical_block_size(bdev));
 		opt_size = optimal_io_size(bdev, last_page_size, size);
 	}
@@ -486,7 +552,21 @@ static void write_sb_page(struct bitmap *bitmap, unsigned long pg_index,
 			  struct page *page, bool wait)
 {
 	struct mddev *mddev = bitmap->mddev;
+	struct block_device *bdev = bitmap_ext_bdev(mddev);
 
+	if (bdev) {
+		unsigned int last = bitmap_last_page_size(&bitmap->storage, pg_index);
+		unsigned int len = last ?
+			roundup(last, bdev_logical_block_size(bdev)) : PAGE_SIZE;
+
+		do {
+			bitmap_ext_write(bitmap,
+					 mddev->bitmap_info.offset +
+					 pg_index * (PAGE_SIZE / SECTOR_SIZE),
+					 page, len);
+		} while (wait && md_super_wait(mddev) < 0);
+		return;
+	}
 	do {
 		struct md_rdev *rdev = NULL;
 
@@ -826,7 +906,8 @@ static int md_bitmap_read_sb(struct bitmap *bitmap)
 	struct page *sb_page;
 	loff_t offset = 0;
 
-	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset) {
+	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset &&
+	    !bitmap->mddev->bitmap_info.ext_bdev_file) {
 		chunksize = 128 * 1024 * 1024;
 		daemon_sleep = 5 * HZ;
 		write_behind = 0;
@@ -1227,6 +1308,100 @@ static int md_bitmap_file_test_bit(struct bitmap *bitmap, sector_t block)
 	return set;
 }
 
+int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec)
+{
+	struct block_device *bd;
+	struct md_rdev *rdev;
+	unsigned int maj, min;
+	sector_t bdev_sector;
+	const char *colon;
+	char major_str[16];
+	size_t major_len;
+	struct file *f;
+	dev_t dev;
+	int err;
+
+	colon = strchr(spec, ':');
+	if (!colon)
+		return -EINVAL;
+
+	major_len = colon - spec;
+	if (major_len == 0 || major_len >= sizeof(major_str))
+		return -EINVAL;
+
+	memcpy(major_str, spec, major_len);
+	major_str[major_len] = '\0';
+
+	err = kstrtouint(major_str, 10, &maj);
+	if (err)
+		return err;
+
+	err = kstrtouint(colon + 1, 10, &min);
+	if (err)
+		return err;
+
+	dev = MKDEV(maj, min);
+	if (maj != MAJOR(dev) || min != MINOR(dev))
+		return -EOVERFLOW;
+
+	f = bdev_file_open_by_dev(dev, BLK_OPEN_READ | BLK_OPEN_WRITE, mddev, NULL);
+	if (IS_ERR(f))
+		return PTR_ERR(f);
+	bd = file_bdev(f);
+	/*
+	 * Placing a bitmap on the following devices is prohibited:
+	 * - The device itself or any partitions within it.
+	 * - Other md devices.
+	 */
+	if (bd->bd_disk == mddev->gendisk || bd->bd_disk->fops == &md_fops) {
+		err = -EINVAL;
+		goto fail;
+	}
+	if (bdev_read_only(bd)) {
+		err = -EROFS;
+		goto fail;
+	}
+	if (bdev_logical_block_size(bd) > PAGE_SIZE) {
+		err = -EINVAL;
+		goto fail;
+	}
+	rdev_for_each(rdev, mddev) {
+		if (bdev_whole(rdev->bdev) == bdev_whole(bd)) {
+			err = -EBUSY;
+			goto fail;
+		}
+	}
+
+	bdev_sector = round_down(bdev_nr_sectors(file_bdev(f)),
+				 PAGE_SIZE >> SECTOR_SHIFT);
+	if (!bdev_sector) {
+		err = -ENOSPC;
+		goto fail;
+	}
+	mddev->bitmap_info.ext_bdev_file = f;
+	mddev->bitmap_info.offset = 0;
+	mddev->bitmap_info.space = min_t(sector_t, bdev_sector, U32_MAX);
+	return 0;
+fail:
+	fput(f);
+	return err;
+}
+
+void md_bitmap_clear_ext_bdev(struct mddev *mddev)
+{
+	struct file *f;
+
+	spin_lock(&mddev->lock);
+	f = mddev->bitmap_info.ext_bdev_file;
+	if (f) {
+		mddev->bitmap_info.ext_bdev_file = NULL;
+		mddev->bitmap_info.space = 0;
+	}
+	spin_unlock(&mddev->lock);
+	if (f)
+		fput(f);
+}
+
 /* this gets called when the md device is ready to unplug its underlying
  * (slave) device queues -- before we let any writes go down, we need to
  * sync the dirty pages of the bitmap file to disk */
@@ -1330,7 +1505,7 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 	unsigned long i;
 	int ret;
 
-	if (!file && !mddev->bitmap_info.offset) {
+	if (!file && !mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev_file) {
 		/* No permanent bitmap - fill with '1s'. */
 		store->filemap = NULL;
 		store->file_pages = 0;
@@ -1354,6 +1529,15 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 		goto err;
 	}
 
+	if (bitmap_ext_bdev(mddev) &&
+	    bdev_nr_bytes(bitmap_ext_bdev(mddev)) < store->bytes) {
+		pr_warn("%s: bitmap device too small %llu < %lu\n",
+			bmname(bitmap),
+			(unsigned long long)bdev_nr_bytes(bitmap_ext_bdev(mddev)),
+			store->bytes);
+		ret = -ENOSPC;
+		goto err;
+	}
 	if (mddev_is_clustered(mddev))
 		node_offset = bitmap->cluster_slot * (DIV_ROUND_UP(store->bytes, PAGE_SIZE));
 
@@ -1446,7 +1630,8 @@ static void bitmap_write_all(struct mddev *mddev)
 	int i;
 	struct bitmap *bitmap = mddev->bitmap;
 
-	if (!bitmap || !bitmap->storage.filemap)
+	if (!bitmap || !bitmap->storage.filemap ||
+	    mddev->bitmap_info.ext_bdev_file)
 		return;
 
 	/* Only one copy, so nothing needed */
@@ -2430,7 +2615,7 @@ static int __bitmap_resize(struct bitmap *bitmap, sector_t blocks,
 
 	chunks = DIV_ROUND_UP_SECTOR_T(blocks, 1 << chunkshift);
 	memset(&store, 0, sizeof(store));
-	if (bitmap->mddev->bitmap_info.offset || bitmap->mddev->bitmap_info.file)
+	if (md_bitmap_has_backing(bitmap->mddev))
 		ret = md_bitmap_storage_alloc(&store, chunks,
 					      !bitmap->mddev->bitmap_info.external,
 					      mddev_is_clustered(bitmap->mddev)
@@ -2614,9 +2799,17 @@ static int bitmap_none_get_stats(void *data, struct md_bitmap_stats *stats)
 static ssize_t
 location_show(struct mddev *mddev, char *page)
 {
+	dev_t bd_dev = 0;
 	ssize_t len;
+
+	spin_lock(&mddev->lock);
+	if (mddev->bitmap_info.ext_bdev_file)
+		bd_dev = file_bdev(mddev->bitmap_info.ext_bdev_file)->bd_dev;
+	spin_unlock(&mddev->lock);
 	if (mddev->bitmap_info.file)
 		len = sprintf(page, "file");
+	else if (bd_dev)
+		len = sprintf(page, "dev:%u:%u", MAJOR(bd_dev), MINOR(bd_dev));
 	else if (mddev->bitmap_info.offset)
 		len = sprintf(page, "%+lld", (long long)mddev->bitmap_info.offset);
 	else
@@ -2643,8 +2836,7 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 		}
 	}
 
-	if (mddev->bitmap || mddev->bitmap_info.file ||
-	    mddev->bitmap_info.offset) {
+	if (mddev->bitmap || md_bitmap_has_backing(mddev)) {
 		/* bitmap already configured.  Only option is to clear it */
 		if (strncmp(buf, "none", 4) != 0) {
 			rv = -EBUSY;
@@ -2662,6 +2854,7 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 			mddev->bitmap_info.file = NULL;
 			fput(f);
 		}
+		md_bitmap_clear_ext_bdev(mddev);
 	} else {
 		/* No bitmap, OK to set a location */
 		long long offset;
@@ -2673,24 +2866,30 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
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
+					rv = kstrtoll(buf + 1, 10, &offset);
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
 			if (!mddev_set_bitmap_ops_nosysfs(mddev))
@@ -2732,12 +2931,14 @@ location_store(struct mddev *mddev, const char *buf, size_t len)
 load_err:
 	md_bitmap_destroy_nosysfs(mddev);
 create_err:
+	md_bitmap_clear_ext_bdev(mddev);
 	mddev->bitmap_info.offset = 0;
 	mddev->bitmap_id = ID_BITMAP_NONE;
 	if (!mddev_set_bitmap_ops_nosysfs(mddev))
 		rv = -ENOENT;
 	goto out;
 bitmap_err:
+	md_bitmap_clear_ext_bdev(mddev);
 	rv = -ENOENT;
 none_err:
 	mddev->bitmap_info.offset = 0;
@@ -2771,6 +2972,11 @@ space_store(struct mddev *mddev, const char *buf, size_t len)
 	if (sectors == 0)
 		return -EINVAL;
 
+	/* an external bitmap device cannot hold more than its capacity */
+	if (mddev->bitmap_info.ext_bdev_file &&
+	    sectors > bdev_nr_sectors(file_bdev(mddev->bitmap_info.ext_bdev_file)))
+		return -EINVAL;
+
 	bitmap = mddev->bitmap;
 	if (bitmap && sectors < (bitmap->storage.bytes + 511) >> 9)
 		return -EFBIG; /* Bitmap is too big for this small space */
@@ -2929,9 +3135,7 @@ static ssize_t metadata_show(struct mddev *mddev, char *page)
 
 static ssize_t metadata_store(struct mddev *mddev, const char *buf, size_t len)
 {
-	if (mddev->bitmap ||
-	    mddev->bitmap_info.file ||
-	    mddev->bitmap_info.offset)
+	if (mddev->bitmap || md_bitmap_has_backing(mddev))
 		return -EBUSY;
 	if (strncmp(buf, "external", 8) == 0)
 		mddev->bitmap_info.external = 1;
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 1c9fcc746ec6..347ba774c2a7 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1156,7 +1156,7 @@ static int llbitmap_check_support(struct mddev *mddev)
 		return -EOPNOTSUPP;
 	}
 
-	if (mddev->bitmap_info.external) {
+	if (mddev->bitmap_info.external || mddev->bitmap_info.ext_bdev_file) {
 		pr_notice("md/llbitmap: %s: doesn't support external metadata\n",
 			  mdname(mddev));
 		return -EOPNOTSUPP;
diff --git a/drivers/md/md.c b/drivers/md/md.c
index afb75f16e72c..ee3757bd03d2 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -826,6 +826,7 @@ EXPORT_SYMBOL_GPL(mddev_init);
 
 void mddev_destroy(struct mddev *mddev)
 {
+	md_bitmap_clear_ext_bdev(mddev);
 	bioset_exit(&mddev->bio_set);
 	bioset_exit(&mddev->sync_set);
 	bioset_exit(&mddev->io_clone_set);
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
+		    !mddev->bitmap_info.file &&
+		    !mddev->bitmap_info.ext_bdev_file) {
 			mddev->bitmap_info.offset =
 				mddev->bitmap_info.default_offset;
 			mddev->bitmap_info.space =
@@ -1684,7 +1688,8 @@ static void super_90_sync(struct mddev *mddev, struct md_rdev *rdev)
 	sb->layout = mddev->layout;
 	sb->chunk_size = mddev->chunk_sectors << 9;
 
-	if (mddev->bitmap && mddev->bitmap_info.file == NULL)
+	if (mddev->bitmap && !mddev->bitmap_info.file &&
+	    !mddev->bitmap_info.ext_bdev_file)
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
+		    !mddev->bitmap_info.file && !mddev->bitmap_info.ext_bdev_file) {
 			mddev->bitmap_info.offset =
 				(__s32)le32_to_cpu(sb->bitmap_offset);
 			/* Metadata doesn't record how much space is available.
@@ -2256,7 +2263,8 @@ static void super_1_sync(struct mddev *mddev, struct md_rdev *rdev)
 	sb->data_offset = cpu_to_le64(rdev->data_offset);
 	sb->data_size = cpu_to_le64(rdev->sectors);
 
-	if (mddev->bitmap && mddev->bitmap_info.file == NULL) {
+	if (mddev->bitmap && !mddev->bitmap_info.file &&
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
 
@@ -2586,6 +2595,12 @@ static int bind_rdev_to_array(struct md_rdev *rdev, struct mddev *mddev)
 	if (rdev_read_only(rdev) && mddev->pers)
 		return -EROFS;
 
+	/* bitmap? */
+	if (mddev->bitmap_info.ext_bdev_file &&
+	    bdev_whole(rdev->bdev) ==
+	    bdev_whole(file_bdev(mddev->bitmap_info.ext_bdev_file)))
+		return -EBUSY;
+
 	/* make sure rdev->sectors exceeds mddev->dev_sectors */
 	if (!test_bit(Journal, &rdev->flags) &&
 	    rdev->sectors &&
@@ -4325,7 +4340,7 @@ bitmap_type_store(struct mddev *mddev, const char *buf, size_t len)
 
 	xa_lock(&md_submodule);
 
-	if (mddev->bitmap_ops) {
+	if (mddev->bitmap_ops || mddev->bitmap_info.ext_bdev_file) {
 		err = -EBUSY;
 		goto out;
 	}
@@ -6079,6 +6094,29 @@ lbs_store(struct mddev *mddev, const char *buf, size_t len)
 static struct md_sysfs_entry md_logical_block_size =
 __ATTR(logical_block_size, 0644, lbs_show, lbs_store);
 
+static ssize_t
+bitmap_dev_store(struct mddev *mddev, const char *buf, size_t len)
+{
+	int err;
+
+	err = mddev_lock(mddev);
+	if (err)
+		return err;
+	if (mddev->pers || md_bitmap_has_backing(mddev))
+		err = -EBUSY;
+	else if (mddev->bitmap_id == ID_LLBITMAP)
+		err = -EOPNOTSUPP;
+	else
+		err = md_bitmap_set_ext_bdev(mddev, buf);
+	if (!err)
+		mddev->bitmap_id = ID_BITMAP;
+	mddev_unlock(mddev);
+	return err ?: len;
+}
+
+static struct md_sysfs_entry md_bitmap_dev =
+__ATTR(bitmap_dev, 0200, null_show, bitmap_dev_store);
+
 static struct attribute *md_default_attrs[] = {
 	&md_level.attr,
 	&md_new_level.attr,
@@ -6101,6 +6139,7 @@ static struct attribute *md_default_attrs[] = {
 	&md_fail_last_dev.attr,
 	&md_serialize_policy.attr,
 	&md_logical_block_size.attr,
+	&md_bitmap_dev.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(md_default);
@@ -6610,6 +6649,11 @@ int md_bitmap_create_nosysfs(struct mddev *mddev)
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
@@ -6889,6 +6933,7 @@ int md_run(struct mddev *mddev)
 	return 0;
 
 bitmap_abort:
+	md_bitmap_clear_ext_bdev(mddev);
 	mddev_detach(mddev);
 	if (mddev->private)
 		pers->free(mddev, mddev->private);
@@ -6912,6 +6957,7 @@ int do_md_run(struct mddev *mddev)
 		err = mddev->bitmap_ops->load(mddev);
 		if (err) {
 			md_bitmap_destroy(mddev);
+			md_bitmap_clear_ext_bdev(mddev);
 			goto out;
 		}
 	}
@@ -7054,6 +7100,7 @@ static void md_clean(struct mddev *mddev)
 	mddev->bitmap_info.daemon_sleep = 0;
 	mddev->bitmap_info.max_write_behind = 0;
 	mddev->bitmap_info.nodes = 0;
+	md_bitmap_clear_ext_bdev(mddev);
 }
 
 static void __md_stop_writes(struct mddev *mddev)
@@ -7423,7 +7470,8 @@ static int get_array_info(struct mddev *mddev, void __user *arg)
 	info.state         = 0;
 	if (mddev->in_sync)
 		info.state = (1<<MD_SB_CLEAN);
-	if (mddev->bitmap && mddev->bitmap_info.offset)
+	if (mddev->bitmap &&
+	    (mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file))
 		info.state |= (1<<MD_SB_BITMAP_PRESENT);
 	if (mddev_is_clustered(mddev))
 		info.state |= (1<<MD_SB_CLUSTERED);
@@ -7842,7 +7890,7 @@ static int set_bitmap_file(struct mddev *mddev, int fd)
 		struct inode *inode;
 		struct file *f;
 
-		if (mddev->bitmap || mddev->bitmap_info.file)
+		if (mddev->bitmap || mddev->bitmap_info.file || mddev->bitmap_info.ext_bdev_file)
 			return -EEXIST; /* cannot add when bitmap is present */
 
 		if (!IS_ENABLED(CONFIG_MD_BITMAP_FILE)) {
@@ -7881,8 +7929,12 @@ static int set_bitmap_file(struct mddev *mddev, int fd)
 		}
 		mddev->bitmap_info.file = f;
 		mddev->bitmap_info.offset = 0; /* file overrides offset */
-	} else if (mddev->bitmap == NULL)
-		return -ENOENT; /* cannot remove what isn't there */
+	} else {
+		if (mddev->bitmap == NULL)
+			return -ENOENT; /* cannot remove what isn't there */
+		if (mddev->bitmap_info.ext_bdev_file)
+			return -EBUSY;
+	}
 	err = 0;
 	if (mddev->pers) {
 		if (fd >= 0) {
@@ -8131,7 +8183,8 @@ static int update_array_info(struct mddev *mddev, mdu_array_info_t *info)
 	int state = 0;
 
 	/* calculate expected state,ignoring low bits */
-	if (mddev->bitmap && mddev->bitmap_info.offset)
+	if (mddev->bitmap &&
+	    (mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file))
 		state |= (1 << MD_SB_BITMAP_PRESENT);
 
 	if (mddev->major_version != info->major_version ||
@@ -8190,6 +8243,10 @@ static int update_array_info(struct mddev *mddev, mdu_array_info_t *info)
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
index ca5675a35f4e..585ab6bd9117 100644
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
@@ -975,6 +976,20 @@ extern void mddev_destroy_serial_pool(struct mddev *mddev,
 struct md_rdev *md_find_rdev_nr_rcu(struct mddev *mddev, int nr);
 struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev);
 
+#if defined(CONFIG_MD_BITMAP)
+int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec);
+void md_bitmap_clear_ext_bdev(struct mddev *mddev);
+#else
+static inline int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void md_bitmap_clear_ext_bdev(struct mddev *mddev)
+{
+}
+#endif
+
 static inline bool is_rdev_broken(struct md_rdev *rdev)
 {
 	return !disk_live(rdev->bdev->bd_disk);
@@ -1044,7 +1059,8 @@ static inline void mddev_unlock_and_resume(struct mddev *mddev)
 
 static inline bool md_bitmap_has_backing(struct mddev *mddev)
 {
-	return mddev->bitmap_info.file || mddev->bitmap_info.offset;
+	return mddev->bitmap_info.file || mddev->bitmap_info.offset ||
+	       mddev->bitmap_info.ext_bdev_file;
 }
 
 struct mdu_array_info_s;
-- 
2.47.3

