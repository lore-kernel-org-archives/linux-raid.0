Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844605;
	b=Sp1WqGFMDnTcurNNraf0+U5eQaLn/E/8AwBjw/08Ryshv/2fV1WVymf9526bpmlml/YV
	 tltwFoeUlN4BpG0M25N+qq8THZzizdJ7yevqh1YUeCMlJRgK0BoxznnSR36I7ul2cD5l7
	 HsrmA8jYROTQ40muRt2fdb1OrboVZ0fBdveZ/s/tPlfKsXRrjaOsuoDBUErfTZGrWiRK4
	 XhuCdIV4AdTOAKqMhZWiZ7LmMH7elxV7sBsdVZL+bKx5ZA4toY5xrB9UtfkSFnn9VfQUc
	 YAG18k5MJSpn9sBF8UdChAlz/8egIR9WjKrpMSnM0dveHod01sFXK9ZynA3j8lCQAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9GMvtckIady0IuS7sTU/jWYyomMFyGmrVmROqSzJNow=;
	b=BaQA/rjesAStLzyWCT3YW0QW/i/HkdwLW/LHPnugE58OlkWX31kvfXYeIILQoOHNPQQN
	 SPvcNDbmlKBuy7Nwjf5e8lzaqfg6ogJjvgRjgTFmho5nXtORvHmUWGl3kFHy6mDdgHOHh
	 XN2eY/ZrlSKGm08L9lC08QpP59b/oFKke9wxF4qQwatMCLDztMM9ujhTHW1IqUlk1bq9A
	 n00kK5/FEddqLyxShwQjp62v0mblpE1utNDIwtO9rybBlwszqnkGYv2VMWx2XSnu/rAUJ
	 WGVKhYqh6C8DW0FeReBmY65eHm2cmP6LmSIkgt0YsZs1Jp8On6x8AJpxFkXhreumFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sg2hMcAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F855606A31A
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 09:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sg2hMcAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40301F000D9;
	Mon, 21 Dec 2026 09:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844604;
	bh=9GMvtckIady0IuS7sTU/jWYyomMFyGmrVmROqSzJNow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sg2hMcAUTyGHsVXEBbVFT1nrPdvDzo0QL1rmND50Tx2y1q8aNjL/wXMTukUhzAlps
	 qAR/kYBm4CbnM5zErXjwWk5l+V0z6ULSEiTR9ozWpnkfKpRcq2U6GFIV4JpX5VMhuy
	 vxRa9jJCXxKJiEr1CFNe2uJURhgxRYHmZeLGIUfJ7+yFLztzkteads0+ncxHsiTtVD
	 83AIS1EIMXGToJYKEIK3a1/M88nHfOFN9yGa+ehIrTZbAGmCj2lCvOOwAhV8+3CEM8
	 7A4RHE6D2PH8ZgFaOvH/VJ2EHvc5Z99XF37M12xG7gnon5LBBvaA/feViQru/0fnyp
	 TXzO2hm1lAQWg==
Message-ID: <sashiko-outbox-281320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/4] md/bitmap: allow the write-intent bitmap to
 live on a separate block device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoshinori Sato" <yoshinori.sato@nifty.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261221085306.106606-3-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
 <20261221085306.106606-3-yoshinori.sato@nifty.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:16:44 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] md/bitmap: self-deadlock opening device in suspended
  location_store()
- [Medium] md/bitmap: late and incomplete ext_bdev capacity check in
  load/resize paths
- [Medium] md/bitmap: md_bitmap_read_sb() clobbers ext_bdev space when
  sectors_reserved=3D0
- [Medium] md/bitmap: 32-bit signed shift overflow in __bitmap_resize()
  for ext_bdev
- [Medium] md/bitmap: missing sync_blockdev() and invalidate_bdev() for
  external bdev
- [Medium] md/bitmap: UAF in bitmap_ext_write_end() due to
  md_bitmap_free() wait
- [Medium] md/bitmap: unlocked ext_bdev_file dereference in
  space_store()
- [Medium] md/bitmap: unlocked ext_bdev_file publish in
  md_bitmap_set_ext_bdev()
- [Medium] md/bitmap: unnecessary REQ_PREFLUSH in bitmap_ext_write()
  serializes I/O
- [Medium] md/bitmap: write_sb_page() omits optimal_io_size() for
  external bdev
- [Medium] md/bitmap: bitmap_ext_write() shares mddev->pending_writes
  with superblocks
- [Medium] md: get_array_info() reports MD_SB_BITMAP_PRESENT for
  external bitmap device
- [Medium] md: race between bitmap_type_store() and bitmap_dev_store()
  on bitmap_id
- [Low] md/bitmap: space_store() allows > U32_MAX sectors on ext_bdev,
  truncating sb
- [Low] md/bitmap: missing bd_link_disk_holder() for external bitmap
  block device
- [Low] md/bitmap: md_bitmap_set_ext_bdev() accepts zoned block devices
--

commit 2d0fb882a4e5f5f2b539bc147e645544f50a8b02
Author: Yoshinori Sato <yoshinori.sato@nifty.com>

md/bitmap: allow the write-intent bitmap to live on a separate block device

This commit adds support for storing an md write-intent bitmap on a dedicat=
ed
block device, configured via "dev:MAJ:MIN" in md/bitmap/location or "MAJ:MI=
N"
in a new md/bitmap_dev sysfs attribute.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 8adf6ddca3d60..4a63edc76be3c 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -344,6 +344,57 @@ static void md_bitmap_checkfree(struct bitmap_counts=
 *bitmap, unsigned long page
> =20
>  /* IO operations when bitmap is stored near all superblocks */
> =20
> +static inline struct block_device *bitmap_ext_bdev(struct mddev *mddev)
> +{
> +	return mddev->bitmap_info.ext_bdev_file ?
> +		file_bdev(mddev->bitmap_info.ext_bdev_file) : NULL;
> +}
> +
> +static int bitmap_ext_read(struct block_device *bdev, sector_t sector,
> +			   struct page *page, int size)
> +{
> +	struct bio_vec bvec;
> +	struct bio bio;
> +	int ret;
> +
> +	bio_init(&bio, bdev, &bvec, 1, REQ_OP_READ | REQ_SYNC);
> +	bio.bi_iter.bi_sector =3D sector;
> +	__bio_add_page(&bio, page,
> +		       roundup(size, bdev_logical_block_size(bdev)), 0);
> +	ret =3D submit_bio_wait(&bio);
> +	bio_uninit(&bio);
> +	return ret;
> +}
> +
> +static void bitmap_ext_write_end(struct bio *bio)
> +{
> +	struct bitmap *bitmap =3D bio->bi_private;
> +	struct mddev *mddev =3D bitmap->mddev;
> +
> +	if (bio->bi_status)
> +		set_bit(BITMAP_WRITE_ERROR, &bitmap->flags);
> +	bio_put(bio);
> +	if (atomic_dec_and_test(&mddev->pending_writes))
> +		wake_up(&mddev->sb_wait);
> +}

[Severity: Medium]
Can bitmap_ext_write_end() hit a use-after-free on struct bitmap if the
bitmap is removed while an asynchronous write is in flight?

bitmap_ext_write() accounts in-flight bios on mddev->pending_writes rather
than bitmap->pending_writes, while md_bitmap_free() only waits on
bitmap->pending_writes before unmapping the bitmap pages and freeing bitmap.

CPU0                              CPU1
bitmap_daemon_work()
  filemap_write_page(..., false)
    bitmap_ext_write()
      atomic_inc(&mddev->pending_writes)
      submit_bio(bio)
                                  location_store("none")
                                    mddev_suspend_and_lock()
                                    md_bitmap_destroy_nosysfs()
                                      md_bitmap_free()
                                        wait(bitmap->pending_writes =3D=3D =
0)
                                        md_bitmap_file_unmap()
                                        kfree(bitmap)
bitmap_ext_write_end()
  bitmap->mddev;  <-- use-after-free

The freed storage pages are also still under DMA, and location_store() calls
md_bitmap_clear_ext_bdev() right after md_bitmap_destroy_nosysfs().  Tracki=
ng
external bitmap bios on bitmap->pending_writes and bitmap->write_wait avoids
this.

> +
> +static void bitmap_ext_write(struct bitmap *bitmap, sector_t sector,
> +			     struct page *page, unsigned int len)
> +{
> +	struct mddev *mddev =3D bitmap->mddev;
> +	struct bio *bio;
> +
> +	bio =3D bio_alloc_bioset(bitmap_ext_bdev(mddev), 1,
> +			       REQ_OP_WRITE | REQ_SYNC | REQ_PREFLUSH | REQ_FUA,
> +			       GFP_NOIO, &mddev->sync_set);

[Severity: Medium]
Is REQ_PREFLUSH needed on writes to a dedicated external bitmap device?

Because the external device cannot share a disk with any member rdev and
every write already uses REQ_FUA, there are no prior array data writes on
that device to flush.  Setting REQ_PREFLUSH forces every bio through the
serialized blk-flush state machine on write-cache devices instead of taking
the direct FUA fast path, and the bio also omits REQ_META.

[ ... ]

> @@ -486,7 +552,21 @@ static void write_sb_page(struct bitmap *bitmap, uns=
igned long pg_index,
>  			  struct page *page, bool wait)
>  {
>  	struct mddev *mddev =3D bitmap->mddev;
> +	struct block_device *bdev =3D bitmap_ext_bdev(mddev);
> =20
> +	if (bdev) {
> +		unsigned int last =3D bitmap_last_page_size(&bitmap->storage, pg_index=
);
> +		unsigned int len =3D last ?
> +			roundup(last, bdev_logical_block_size(bdev)) : PAGE_SIZE;

[Severity: Medium]
Should the external bitmap path also use optimal_io_size() for the last pag=
e,
as __write_sb_page() does?

Rounding only to bdev_logical_block_size(bdev) causes sub-4K last-page writ=
es
on 512B-LBA NVMe and 512e devices with 4K physical/optimal I/O sizes,
triggering device-side read-modify-write latency penalties as seen in commit
8745faa95611 ("md: Use optimal I/O size for last bitmap page").

> +
> +		do {
> +			bitmap_ext_write(bitmap,
> +					 mddev->bitmap_info.offset +
> +					 pg_index * (PAGE_SIZE / SECTOR_SIZE),
> +					 page, len);
> +		} while (wait && md_super_wait(mddev) < 0);
> +		return;
> +	}

[Severity: Medium]
Does sharing mddev->pending_writes and md_super_wait() with member superblo=
ck
updates couple external bitmap I/O to member disks and risk stealing
MD_SB_NEED_REWRITE?

Hot-path __bitmap_unplug() writes to a fast external bitmap device stall
behind slow member superblock flushes in md_update_sb(), and ongoing extern=
al
bitmap writes delay md_update_sb() while it holds reconfig_mutex.  In
addition, md_super_wait() atomically clears MD_SB_NEED_REWRITE, so a
concurrent bitmap wait can consume a failfast superblock retry meant for
md_update_sb() and spuriously rewrite the external bitmap page.

[ ... ]

> @@ -826,7 +906,8 @@ static int md_bitmap_read_sb(struct bitmap *bitmap)
>  	struct page *sb_page;
>  	loff_t offset =3D 0;
> =20
> -	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset) {
> +	if (!bitmap->storage.file && !bitmap->mddev->bitmap_info.offset &&
> +	    !bitmap->mddev->bitmap_info.ext_bdev_file) {
>  		chunksize =3D 128 * 1024 * 1024;

[Severity: Medium]
Does md_bitmap_read_sb() overwrite the external device's bitmap_info.space
with 0 when sb->sectors_reserved is 0?

drivers/md/md-bitmap.c:md_bitmap_read_sb() {
    ...
		if (bitmap->mddev->bitmap_info.space =3D=3D 0 ||
			bitmap->mddev->bitmap_info.space > sectors_reserved)
			bitmap->mddev->bitmap_info.space =3D sectors_reserved;
    ...
}

External bitmap superblocks normally have sectors_reserved =3D=3D 0, which
satisfies space > sectors_reserved and clobbers the capacity set by
md_bitmap_set_ext_bdev().  As a result, md/bitmap/space reports 0 and later
online growth in __bitmap_resize() hits the space =3D=3D 0 fallback and dou=
bles
chunksize instead of using the device's space.

[ ... ]

> @@ -1227,6 +1308,100 @@ static int md_bitmap_file_test_bit(struct bitmap =
*bitmap, sector_t block)
>  	return set;
>  }
> =20
> +int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec)
> +{
> +	struct block_device *bd;
> +	struct md_rdev *rdev;
> +	unsigned int maj, min;
> +	sector_t bdev_sector;
> +	const char *colon;
> +	char major_str[16];
> +	size_t major_len;
> +	struct file *f;
> +	dev_t dev;
> +	int err;
> +
> +	colon =3D strchr(spec, ':');
> +	if (!colon)
> +		return -EINVAL;
> +
> +	major_len =3D colon - spec;
> +	if (major_len =3D=3D 0 || major_len >=3D sizeof(major_str))
> +		return -EINVAL;
> +
> +	memcpy(major_str, spec, major_len);
> +	major_str[major_len] =3D '\0';
> +
> +	err =3D kstrtouint(major_str, 10, &maj);
> +	if (err)
> +		return err;
> +
> +	err =3D kstrtouint(colon + 1, 10, &min);
> +	if (err)
> +		return err;
> +
> +	dev =3D MKDEV(maj, min);
> +	if (maj !=3D MAJOR(dev) || min !=3D MINOR(dev))
> +		return -EOVERFLOW;
> +
> +	f =3D bdev_file_open_by_dev(dev, BLK_OPEN_READ | BLK_OPEN_WRITE, mddev,=
 NULL);
> +	if (IS_ERR(f))
> +		return PTR_ERR(f);
> +	bd =3D file_bdev(f);

[Severity: Low]
Should md_bitmap_set_ext_bdev() call bd_link_disk_holder(bd, mddev->gendisk)
(with a paired bd_unlink_disk_holder() before del_gendisk()) to match
bind_rdev_to_array()?

Without the holder/slave sysfs links, userspace tools such as lsblk, lvm, a=
nd
systemd cannot see the dependency on the exclusively claimed bitmap device =
or
order teardown of stacked volumes after stopping the array.

[Severity: Medium]
Should md_bitmap_set_ext_bdev() flush and invalidate the block device page
cache with sync_blockdev() and invalidate_bdev() (and invalidate on release
in md_bitmap_clear_ext_bdev())?

bitmap_ext_read() and bitmap_ext_write() submit raw bios that bypass
bd->bd_mapping, and bdev_release() only calls sync_blockdev() when bd_opene=
rs
is 1.  If userspace initializes the bitmap device with buffered writes while
udev or blkid holds the device open, raw reads can see stale data, and
buffered readers such as mdadm --examine-bitmap can read stale cached pages
after raw bitmap writes.

> +	/*
> +	 * Placing a bitmap on the following devices is prohibited:
> +	 * - The device itself or any partitions within it.
> +	 * - Other md devices.
> +	 */
> +	if (bd->bd_disk =3D=3D mddev->gendisk || bd->bd_disk->fops =3D=3D &md_f=
ops) {
> +		err =3D -EINVAL;
> +		goto fail;
> +	}
> +	if (bdev_read_only(bd)) {
> +		err =3D -EROFS;
> +		goto fail;
> +	}
> +	if (bdev_logical_block_size(bd) > PAGE_SIZE) {
> +		err =3D -EINVAL;
> +		goto fail;
> +	}

[Severity: Low]
Should md_bitmap_set_ext_bdev() also reject zoned block devices with
bdev_is_zoned(bd)?

bitmap_ext_write() performs random in-place overwrites at sector 0 and
arbitrary bitmap page offsets, which fail with I/O errors on sequential
zones.

> +	rdev_for_each(rdev, mddev) {
> +		if (bdev_whole(rdev->bdev) =3D=3D bdev_whole(bd)) {
> +			err =3D -EBUSY;
> +			goto fail;
> +		}
> +	}
> +
> +	bdev_sector =3D round_down(bdev_nr_sectors(file_bdev(f)),
> +				 PAGE_SIZE >> SECTOR_SHIFT);
> +	if (!bdev_sector) {
> +		err =3D -ENOSPC;
> +		goto fail;
> +	}
> +	mddev->bitmap_info.ext_bdev_file =3D f;
> +	mddev->bitmap_info.offset =3D 0;
> +	mddev->bitmap_info.space =3D min_t(sector_t, bdev_sector, U32_MAX);

[Severity: Medium]
Should assigning ext_bdev_file, offset, and space be protected by
spin_lock(&mddev->lock)?

location_show() runs without reconfig_mutex and relies on mddev->lock to re=
ad
and dereference file_bdev(mddev->bitmap_info.ext_bdev_file)->bd_dev, so an
unlocked publish here creates a data race without release-acquire ordering.

[ ... ]

> @@ -1354,6 +1529,15 @@ static int md_bitmap_init_from_disk(struct bitmap =
*bitmap, sector_t start)
>  		goto err;
>  	}
> =20
> +	if (bitmap_ext_bdev(mddev) &&
> +	    bdev_nr_bytes(bitmap_ext_bdev(mddev)) < store->bytes) {
> +		pr_warn("%s: bitmap device too small %llu < %lu\n",
> +			bmname(bitmap),
> +			(unsigned long long)bdev_nr_bytes(bitmap_ext_bdev(mddev)),
> +			store->bytes);
> +		ret =3D -ENOSPC;
> +		goto err;
> +	}

[Severity: Medium]
Is checking the external device capacity here in md_bitmap_init_from_disk()
too late, and does it miss online resizes and clustered slot offsets?

When starting an array with an undersized external bitmap device, do_md_run=
()
calls bitmap_ops->load() only after md_run() has already set mddev->pers; on
-ENOSPC, do_md_run() destroys the bitmap and jumps to out without unwinding
md_run(), leaving the array half-started with zero capacity until stopped.
Moving the check into __bitmap_resize() would catch this during creation,
also guard online array resizes against writing past EOF, and allow
accounting for node_offset in clustered arrays.

[ ... ]

> @@ -2430,7 +2615,7 @@ static int __bitmap_resize(struct bitmap *bitmap, s=
ector_t blocks,
> =20
>  	chunks =3D DIV_ROUND_UP_SECTOR_T(blocks, 1 << chunkshift);
>  	memset(&store, 0, sizeof(store));
> -	if (bitmap->mddev->bitmap_info.offset || bitmap->mddev->bitmap_info.fil=
e)
> +	if (md_bitmap_has_backing(bitmap->mddev))
>  		ret =3D md_bitmap_storage_alloc(&store, chunks,

[Severity: Medium]
Can space << 9 in __bitmap_resize() overflow a 32-bit signed long on 32-bit
kernels when an external bitmap device is 2 GiB or larger?

drivers/md/md-bitmap.c:__bitmap_resize() {
    ...
		long bytes;
		long space =3D bitmap->mddev->bitmap_info.space;
    ...
		} while (bytes > (space << 9) && (chunkshift + BITMAP_BLOCK_SHIFT) <
			(BITS_PER_BYTE * sizeof(((bitmap_super_t *)0)->chunksize) - 1));
    ...
}

md_bitmap_set_ext_bdev() initializes bitmap_info.space up to U32_MAX sector=
s.
On 32-bit architectures, any space >=3D 0x400000 sectors (2 GiB) overflows
space << 9 to a negative or wrapped value, inflating chunkshift to the 2 GiB
ceiling during online resize.  Comparing against (u64)space << 9 avoids the
overflow.

[ ... ]

> @@ -2673,24 +2866,30 @@ location_store(struct mddev *mddev, const char *b=
uf, size_t len)
>  			rv =3D -EINVAL;
>  			goto out;
>  		} else {
> -			if (buf[0] =3D=3D '+')
> -				rv =3D kstrtoll(buf+1, 10, &offset);
> -			else
> -				rv =3D kstrtoll(buf, 10, &offset);
> -			if (rv)
> -				goto out;
> -			if (offset =3D=3D 0) {
> -				rv =3D -EINVAL;
> -				goto out;
> -			}
> -			if (mddev->bitmap_info.external =3D=3D 0 &&
> -			    mddev->major_version =3D=3D 0 &&
> -			    offset !=3D mddev->bitmap_info.default_offset) {
> -				rv =3D -EINVAL;
> -				goto out;
> -			}
> +			if (strncmp(buf, "dev:", 4) =3D=3D 0) {
> +				rv =3D md_bitmap_set_ext_bdev(mddev, buf + 4);
> +				if (rv)
> +					goto out;

[Severity: High]
Can writing the array's own major:minor to md/bitmap/location cause a
permanent self-deadlock while mddev is suspended?

location_store() calls mddev_suspend_and_lock(mddev) before calling
md_bitmap_set_ext_bdev(), which opens the target device via
bdev_file_open_by_dev() before checking bd->bd_disk =3D=3D mddev->gendisk. =
 After
do_md_run() sets mddev->changed =3D 1, opening mddev itself follows:

  location_store() -> mddev_suspend_and_lock() -> md_bitmap_set_ext_bdev()
    -> bdev_file_open_by_dev() -> blkdev_get_whole() -> bdev_disk_changed()
    -> md_handle_request() -> wait_event(mddev->sb_wait, !is_suspended(...))

Because the calling task owns the suspend count and reconfig_mutex, it hangs
uninterruptibly forever and permanently wedges the array.

[ ... ]

> @@ -2771,6 +2972,11 @@ space_store(struct mddev *mddev, const char *buf, =
size_t len)
>  	if (sectors =3D=3D 0)
>  		return -EINVAL;
> =20
> +	/* an external bitmap device cannot hold more than its capacity */
> +	if (mddev->bitmap_info.ext_bdev_file &&
> +	    sectors > bdev_nr_sectors(file_bdev(mddev->bitmap_info.ext_bdev_fil=
e)))
> +		return -EINVAL;

[Severity: Medium]
Can space_store() hit a NULL pointer dereference or use-after-free on
ext_bdev_file?

md_attr_store() invokes space_store() without holding mddev->lock or
reconfig_mutex, while md_bitmap_clear_ext_bdev() clears ext_bdev_file under
mddev->lock and calls fput().

CPU0                              CPU1
space_store()
  if (mddev->bitmap_info.ext_bdev_file)
                                  md_bitmap_clear_ext_bdev()
                                    spin_lock(&mddev->lock)
                                    f =3D ext_bdev_file
                                    ext_bdev_file =3D NULL
                                    spin_unlock(&mddev->lock)
                                    fput(f)
  file_bdev(ext_bdev_file)  <-- NULL deref or use-after-free

The unlocked assignment to mddev->bitmap_info.space also races with
md_bitmap_set_ext_bdev() and md_bitmap_clear_ext_bdev().

[Severity: Low]
Should space_store() also reject values above U32_MAX when ext_bdev_file is
set, matching md_bitmap_set_ext_bdev()?

On 64-bit kernels with an external bitmap device larger than 2 TiB, accepti=
ng
sectors > U32_MAX lets bitmap_update_sb() silently truncate bitmap_info.spa=
ce
to 32 bits when storing it into the __le32 sb->sectors_reserved field.

[ ... ]

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index afb75f16e72cf..ee3757bd03d2d 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -4325,7 +4340,7 @@ bitmap_type_store(struct mddev *mddev, const char *=
buf, size_t len)
> =20
>  	xa_lock(&md_submodule);
> =20
> -	if (mddev->bitmap_ops) {
> +	if (mddev->bitmap_ops || mddev->bitmap_info.ext_bdev_file) {
>  		err =3D -EBUSY;
>  		goto out;
>  	}

[Severity: Medium]
Does bitmap_type_store() race with bitmap_dev_store() on mddev->bitmap_id
and ext_bdev_file because their locksets do not overlap?

bitmap_type_store() holds only xa_lock(&md_submodule), while
bitmap_dev_store() holds only mddev->reconfig_mutex and sleeps inside
bdev_file_open_by_dev().

CPU0                              CPU1
bitmap_dev_store()
  mddev_lock(mddev)
  if (bitmap_id =3D=3D ID_LLBITMAP)
  md_bitmap_set_ext_bdev()
    bdev_file_open_by_dev() ...
                                  bitmap_type_store("llbitmap")
                                    xa_lock(&md_submodule)
                                    if (bitmap_ops || ext_bdev_file)
    ext_bdev_file =3D f
  bitmap_id =3D ID_BITMAP
                                    bitmap_id =3D ID_LLBITMAP  <-- inconsis=
tent
                                    xa_unlock(&md_submodule)

This can leave ext_bdev_file set alongside ID_LLBITMAP or ID_BITMAP_NONE,
causing subsequent array startup to fail with -EOPNOTSUPP or -EINVAL.

[ ... ]

> @@ -7423,7 +7470,8 @@ static int get_array_info(struct mddev *mddev, void=
 __user *arg)
>  	info.state         =3D 0;
>  	if (mddev->in_sync)
>  		info.state =3D (1<<MD_SB_CLEAN);
> -	if (mddev->bitmap && mddev->bitmap_info.offset)
> +	if (mddev->bitmap &&
> +	    (mddev->bitmap_info.offset || mddev->bitmap_info.ext_bdev_file))
>  		info.state |=3D (1<<MD_SB_BITMAP_PRESENT);

[Severity: Medium]
Should get_array_info() and update_array_info() leave MD_SB_BITMAP_PRESENT
clear for ext_bdev_file, matching bitmap_info.file and the on-disk
superblocks?

The UAPI defines MD_SB_BITMAP_PRESENT for internal bitmaps stored near the
member superblocks, and super_90_sync() and super_1_sync() already omit it
for ext_bdev_file.  Reporting it here while get_bitmap_file() returns empty
makes existing userspace tools treat the array as having an internal bitmap
and fail with -EBUSY if they try to clear MD_SB_BITMAP_PRESENT via
SET_ARRAY_INFO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221085306.1066=
06-1-yoshinori.sato@nifty.com?part=3D2
