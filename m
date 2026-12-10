Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892165;
	b=mEzKYypK+3O02R6X/7clF6heO2FGjVmFT6mgnaWxVTyHk7UW8g2gNbpDbT/CqVHNldBY
	 JGe1Gg9Qtjkh430uqRr2rDA5pGjRsGnVXSBCqDIQy08YfWIArWzNqRoJoC0b9Lss8z2av
	 lZcineGs7DefjSi5lQPsQxUQpag+KR6aWNTEzd8iMYVP2j7ue1dfVGywQlhYi7nZ13/ym
	 /5ms9Qeri8BYpiSuSHefSDMn6PmESV0LqQT2o9PKWopg0TChv2HyLLQEyIMJ5j6ZgeJnG
	 uPiZlXZCA0RSnpGS8di66Xsm2tOV11SVnSVhnt3mhgmciSp4jPqvm2TaceinebAFo/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PbZ3DazVLA5VjkS/2xUtfgks48tat9G2SaPnBHNhdxw=;
	b=tsrSYvqlUDGx5JSrNk4PoZpaznLgifkwPdi+rrC0WcYULuNzibP/xDn78/9CzY9HLgfv
	 kSX17gvv0tnP5nv7EmBuHcK/DIDZIliiY5c2OKtAfkqwWIkjQwgZ0HPqJzDfJqpjXaUNa
	 e2EsfY6/gFva1lszU/gqj2tAlU+H4F5l6RG1tBPZnWXfU0e4kiQOarGgxzTyiCNHYOkF2
	 K6bI+Cn4Mfly6SnqNYVM6kCKaBbMACJnZg+TR7HgZsdmGOMSyCFHyA4TOp8QJIEweVEGS
	 N21yHd/kfZ6DV2MsP6PzwOhAU4SXCctr8WAaIvgbQh4E1mrtM7O9LSZc0jMYktAwuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="STIIi/FG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDBF606A32D
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 08:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STIIi/FG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45A201F00A04;
	Thu, 10 Dec 2026 08:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892165;
	bh=PbZ3DazVLA5VjkS/2xUtfgks48tat9G2SaPnBHNhdxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STIIi/FGvjG/8RO13FibZ12JPt4dGFPHmMW6S8YnpulrxVtgcVuB4oYCcO0c7Ya4m
	 yqm6T2MhvD2cMRIEGNu/lssLuYUSnd0y6p6oW8uBdPm87R84VTijOj0wXKOrRtYm1v
	 jacbP1p4CXq49H1g86A6Gykkyn/BiVQpqbTzINf4Ec7aRyq1nojaaMpyqg8ee2rY5L
	 ZlxZ7wnGNU9ZvRFyOI3vOMdUcNZTskyA2nqH+JzHUtzk7+jz0lVcOudozMNELtyGBD
	 uozfhdS68QCKIzuTxfkfk0kGJqMgJVbt3RUI2MiHTkqxECHHJv6E4GoslFn1Wb8xg+
	 uZHweog+E7PZg==
Message-ID: <sashiko-outbox-260555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/1] md/bitmap: allow the write-intent bitmap to
 live on a separate block device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoshinori Sato" <yoshinori.sato@nifty.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261210082448.389528-2-yoshinori.sato@nifty.com>
References: <20261210082448.389528-1-yoshinori.sato@nifty.com>
 <20261210082448.389528-2-yoshinori.sato@nifty.com>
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
Date: Thu, 10 Dec 2026 08:42:44 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [Critical] md/bitmap: location_store() clears ext_bdev_file on success
  and -EBUSY
- [High] md/bitmap: external bitmap I/O uses sector 0 instead of
  documented 4KiB offset
- [High] md: link failure with CONFIG_MD_BITMAP=3Dn from unconditional
  ext_bdev calls
- [High] md/bitmap: unlocked location_show() races with fput() of
  ext_bdev_file
- [High] md: bio_alloc() from fs_bio_set in bitmap_ext_io() risks
  reclaim deadlock
- [High] md: unlocked location_show() and fput() before NULL cause UAF
- [High] md: md_add_new_disk() breaks v0.90 assembly and exclusive bdev
  claiming
- [High] md: leak of ext_bdev_file and dangling bd_holder on inactive
  mddev teardown
- [High] md: missing ext_bdev_file checks across RAID5, bitmap_type, and
  bitmap ioctls
- [Medium] md/bitmap: md_bitmap_set_ext_bdev() lacks MKDEV overflow and
  syntax checks
- [Medium] md/bitmap: md_bitmap_set_ext_bdev() allows self-open deadlock
  and pinning
- [Medium] md/bitmap: fixed PAGE_SIZE I/O and missing size checks for
  external bitmap
- [Medium] md: write_sb_page() ignores wait and serializes PREFLUSH+FUA
  bitmap I/O
- [Medium] md: bitmap_write_all() rewrites external bitmap on every
  spare addition
- [Medium] md: missing mddev_lock() in bitmap_dev_store() causes races
  and leaks
- [Medium] md: ext_bdev_file leaks when unstarted mddev is destroyed
- [Medium] md: missing MKDEV overflow and self-device checks in
  md_bitmap_set_ext_bdev()
- [Medium] md: ext_bdev_file not cleared on md_run() and do_md_run()
  error paths
- [Low] md: dead and inverted ext_bdev_file check in
  md_bitmap_get_id_from_sb()
--

commit ca08fa892596cf93da72748284b90c04ef1eb1db
Author: Yoshinori Sato <yoshinori.sato@nifty.com>

md/bitmap: allow the write-intent bitmap to live on a separate block device

This patch adds support for storing an md write-intent bitmap on a separate
block device, configured either before array start via md/bitmap_dev or at
runtime via dev:MAJ:MIN in md/bitmap/location.  It also adjusts bitmap_load=
()
so dirty bits are preserved across restarts of non-persistent degraded arra=
ys.

> diff --git a/Documentation/admin-guide/md.rst b/Documentation/admin-guide=
/md.rst
> index 003fd34f73bcf..7932d5b261f00 100644
> --- a/Documentation/admin-guide/md.rst
> +++ b/Documentation/admin-guide/md.rst
[ ... ]
> @@ -409,13 +419,25 @@ If bitmap_type is bitmap, then the md device will a=
lso contain:
>       ``dev:MAJ:MIN`` means that the bitmap is stored on a separate
>       block device.  The bitmap superblock is located 4KiB from the
>       start of that device, followed by the bitmap bits; the first 4KiB
>       is not used.

[Severity: High]
Does the implementation actually apply the documented 4KiB (8-sector) base
offset on the external bitmap device?

md_bitmap_set_ext_bdev() sets mddev->bitmap_info.offset to 0 and computes
bitmap_info.space from bdev_nr_sectors(file_bdev(f)) without subtracting 8
sectors.  Both read_sb_page() and write_sb_page() pass sector 0 for page 0
directly to bitmap_ext_io(), so a device formatted at 4KiB fails creation w=
ith
-EINVAL and bitmap writes overwrite the first 4KiB of the device.

As a separate commit-message inaccuracy, the changelog states that
SET_BITMAP_FILE was removed, whereas SET_BITMAP_FILE and set_bitmap_file()
are still present in drivers/md/md.c under CONFIG_MD_BITMAP_FILE.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 8adf6ddca3d60..c7ec19c18c48b 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -344,6 +344,26 @@ static void md_bitmap_checkfree(struct bitmap_counts=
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
> +static int bitmap_ext_io(struct block_device *bdev, sector_t sector,
> +			 struct page *page, blk_opf_t op)
> +{
> +	struct bio *bio;
> +	int ret;
> +
> +	bio =3D bio_alloc(bdev, 1, op | REQ_SYNC, GFP_NOIO);
> +	bio->bi_iter.bi_sector =3D sector;
> +	__bio_add_page(bio, page, PAGE_SIZE, 0);
> +	ret =3D submit_bio_wait(bio);
> +	bio_put(bio);
> +	return ret;
> +}

[Severity: High]
Can bio_alloc() here deadlock under memory pressure?

bio_alloc() allocates from the global fs_bio_set.  When upper-layer filesys=
tem
writeback on the md array depletes fs_bio_set and waits for md writes to
complete, __bitmap_unplug() -> write_sb_page() -> bitmap_ext_io() will block
in bio_alloc() waiting for the same mempool.  Allocating from &mddev->sync_=
set
(as md_write_metadata() does) or using a stack-allocated struct bio with
bio_init() (as sync_page_io() does) avoids this reclaim deadlock.

[Severity: Medium]
Can the fixed PAGE_SIZE transfer in bitmap_ext_io() read or write past the =
end
of the external bitmap device?

bitmap_ext_io() ignores the size argument passed to read_sb_page() and the
trimmed last-page size used by __write_sb_page().  On kernels with 16KiB or
64KiB PAGE_SIZE, or on partitions whose size is not a multiple of PAGE_SIZE,
the bio extends past bdev_nr_sectors(bdev) and fails with -EIO.

In addition, md_bitmap_init_from_disk() only checks storage capacity against
store->bytes when file is non-NULL, md_bitmap_read_sb() overwrites the
device-derived bitmap_info.space with 0 if sb->sectors_reserved is 0 (or wi=
th
an unchecked sectors_reserved if space is 0), and assigning bdev_nr_sectors=
()
to unsigned long bitmap_info.space truncates devices larger than 2 TiB on
32-bit platforms.

[ ... ]

> @@ -486,7 +510,16 @@ static void write_sb_page(struct bitmap *bitmap, uns=
igned long pg_index,
>  			  struct page *page, bool wait)
>  {
>  	struct mddev *mddev =3D bitmap->mddev;
> -
> +	struct block_device *bdev =3D bitmap_ext_bdev(mddev);
> +
> +	if (bdev) {
> +		int err =3D bitmap_ext_io(bdev,
> +				mddev->bitmap_info.offset + pg_index * (PAGE_SIZE / SECTOR_SIZE),
> +				page, REQ_OP_WRITE | REQ_PREFLUSH | REQ_FUA);
> +		if (err)
> +			set_bit(BITMAP_WRITE_ERROR, &bitmap->flags);
> +		return;
> +	}

[Severity: Medium]
Should write_sb_page() respect the wait parameter instead of serializing ev=
ery
page write with submit_bio_wait()?

__bitmap_unplug() on the RAID write hot path and bitmap_daemon_work() (while
holding mddev->bitmap_info.mutex) call filemap_write_page() with wait=3Dfal=
se
expecting asynchronous submission followed by a single wait.  Running a
synchronous REQ_PREFLUSH | REQ_FUA round-trip per page forces queue-depth-1
cache flushes for every dirty bitmap page and stalls the md management thre=
ad.

[ ... ]

> @@ -1227,6 +1261,35 @@ static int md_bitmap_file_test_bit(struct bitmap *=
bitmap, sector_t block)
>  	return set;
>  }
> =20
> +int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec)
> +{
> +	unsigned int maj, min;
> +	struct file *f;
> +
> +	if (sscanf(spec, "%u:%u", &maj, &min) !=3D 2)
> +		return -EINVAL;

[Severity: Medium]
Can out-of-range major/minor values silently open the wrong block device he=
re?

Unlike new_dev_store(), md_bitmap_set_ext_bdev() does not verify that
MAJOR(dev) =3D=3D maj && MINOR(dev) =3D=3D min (returning -EOVERFLOW on mis=
match) and
does not reject trailing non-newline characters after MAJ:MIN.  A minor val=
ue
exceeding MINORMASK overflows into the major bits of MKDEV(maj, min) and
exclusively claims an unintended device.

> +	f =3D bdev_file_open_by_dev(MKDEV(maj, min),
> +			BLK_OPEN_READ | BLK_OPEN_WRITE, mddev, NULL);
> +	if (IS_ERR(f))
> +		return PTR_ERR(f);

[Severity: Medium]
Can specifying the md device's own MAJ:MIN (or one of its partitions) cause=
 a
deadlock when called from location_store()?

location_store() suspends the array and acquires mddev->reconfig_mutex befo=
re
calling md_bitmap_set_ext_bdev() and md_bitmap_create_nosysfs():

location_store()
  mddev_suspend_and_lock(mddev)
  md_bitmap_set_ext_bdev() -> bdev_file_open_by_dev() -> md_open()
  md_bitmap_create_nosysfs() -> md_bitmap_read_sb()
    read_sb_page() -> bitmap_ext_io() -> submit_bio_wait()
      md_submit_bio() -> md_handle_request()
        wait_event(mddev->sb_wait, !is_suspended(mddev, bio))  <-- deadlocks

Because the same thread holds mddev->suspended and mddev->reconfig_mutex, t=
he
task blocks permanently.

[Severity: Medium]
Does opening mddev->unit itself also leave the array impossible to stop?

When md_bitmap_set_ext_bdev() opens mddev->unit without rejecting self-opens
or validating MKDEV(maj, min) overflow, md_open() increments mddev->openers
and mddev->active.  mddev_set_closing_and_sync_blockdev() then permanently
rejects stopping the array with -EBUSY because openers > opener_num.

> +	mddev->bitmap_info.ext_bdev_file =3D f;
> +	mddev->bitmap_info.offset =3D 0;
> +	mddev->bitmap_info.space =3D round_down(
> +		bdev_nr_sectors(file_bdev(f)) - mddev->bitmap_info.offset,
> +		PAGE_SIZE >> SECTOR_SHIFT);
> +	return 0;
> +}
> +
> +void md_bitmap_clear_ext_bdev(struct mddev *mddev)
> +{
> +	if (!mddev->bitmap_info.ext_bdev_file)
> +		return;
> +	fput(mddev->bitmap_info.ext_bdev_file);
> +	mddev->bitmap_info.ext_bdev_file =3D NULL;
> +	mddev->bitmap_info.space =3D 0;
> +}

[Severity: High]
Can calling fput() before clearing ext_bdev_file to NULL without mddev->lock
cause a use-after-free in location_show()?

md_attr_show() calls location_show() without holding reconfig_mutex or
mddev->lock, and location_store()'s "none" branch repeats the same
fput()-before-NULL sequence:

CPU0                              CPU1
location_show()
  if (ext_bdev_file)
                                  md_bitmap_clear_ext_bdev()
                                    fput(ext_bdev_file)
                                    ext_bdev_file =3D NULL
  file_bdev(ext_bdev_file)  <-- NULL deref or use-after-free

Clearing ext_bdev_file under spin_lock(&mddev->lock) and calling fput() only
after unlocking (matching bitmap_info.file in do_md_stop() and
get_bitmap_file()) would avoid this race.

[ ... ]

> @@ -1330,7 +1393,7 @@ static int md_bitmap_init_from_disk(struct bitmap *=
bitmap, sector_t start)
>  	unsigned long i;
>  	int ret;
> =20
> -	if (!file && !mddev->bitmap_info.offset) {
> +	if (!file && !mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev=
_file) {

[Severity: Medium]
Should bitmap_write_all() also return early when ext_bdev_file is set?

md_start_sync() calls bitmap_write_all() whenever a spare is added so inter=
nal
bitmaps are copied to the new member.  bitmap_write_all() skips single-copy
file bitmaps via if (bitmap->storage.file) return;, but was not updated for
ext_bdev_file, causing a redundant rewrite of every external bitmap page on
each spare addition.

[ ... ]

> @@ -2617,7 +2681,11 @@ location_show(struct mddev *mddev, char *page)
>  	ssize_t len;
>  	if (mddev->bitmap_info.file)
>  		len =3D sprintf(page, "file");
> -	else if (mddev->bitmap_info.offset)
> +	else if (mddev->bitmap_info.ext_bdev_file) {
> +		struct block_device *bd =3D file_bdev(mddev->bitmap_info.ext_bdev_file=
);
> +
> +		len =3D sprintf(page, "dev:%u:%u", MAJOR(bd->bd_dev), MINOR(bd->bd_dev=
));
> +	} else if (mddev->bitmap_info.offset)

[Severity: High]
Can an unprivileged reader of md/bitmap/location trigger a NULL pointer
dereference or use-after-free here?

bitmap_location is world-readable (S_IRUGO), and location_show() reads
mddev->bitmap_info.ext_bdev_file twice without READ_ONCE() or mddev->lock.
If an administrator concurrently detaches the bitmap or stops the array,
file_bdev() can dereference either NULL or a freed struct file.

[ ... ]

> @@ -2721,6 +2801,7 @@ location_store(struct mddev *mddev, const char *buf=
, size_t len)
>  	}
>  	rv =3D 0;
>  out:
> +	md_bitmap_clear_ext_bdev(mddev);
>  	memalloc_noio_restore(noio_flags);
>  	mddev_unlock_and_resume(mddev);
>  	if (rv)

[Severity: Critical]
Does calling md_bitmap_clear_ext_bdev() at the shared out: label immediately
tear down the external bitmap on success and on -EBUSY exits?

After attaching a new external bitmap via dev:MAJ:MIN, rv =3D 0 falls strai=
ght
through to out:, which calls fput(ext_bdev_file) and sets ext_bdev_file to
NULL while mddev->bitmap remains live with bitmap_info.offset =3D=3D 0.  On=
 the
next bitmap write, write_sb_page() sees bitmap_ext_bdev(mddev) =3D=3D NULL =
and
falls through to __write_sb_page() at rdev->sb_start + 0, silently overwrit=
ing
the RAID superblock on every active member disk.

The -EBUSY exits earlier in location_store() (during recovery/sync or when a
bitmap is already configured) also jump to out:, releasing ext_bdev_file out
from under an active array and racing with bitmap_daemon_work() (which runs=
 in
mddev->thread without reconfig_mutex) for a use-after-free.
md_bitmap_clear_ext_bdev() should only run on the error-unwind labels after
md_bitmap_set_ext_bdev() succeeded and in the "none" branch.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a8028..f2e7ec618f4d8 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -1360,7 +1360,8 @@ struct super_type  {
>   */
>  int md_check_no_bitmap(struct mddev *mddev)
>  {
> -	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset)
> +	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset &&
> +	    !mddev->bitmap_info.ext_bdev_file)
>  		return 0;

[Severity: High]
Were all places checking bitmap_info.file or bitmap_info.offset updated for
ext_bdev_file?

Several mutual-exclusion and lifecycle checks still omit ext_bdev_file:

- drivers/md/raid5-ppl.c:ppl_init_log() only checks file || offset, allowing
  RAID5 PPL and an external bitmap to run simultaneously.
- drivers/md/raid5.c:raid5_run() only checks offset || file, letting RAID5
  journal initialization and replay run before md_bitmap_create() aborts.
- drivers/md/md.c:set_bitmap_file() omits ext_bdev_file on add, and its fd =
< 0
  path destroys mddev->bitmap while leaving ext_bdev_file open and orphaned.
- drivers/md/md.c:bitmap_type_store() and
  drivers/md/md-llbitmap.c:llbitmap_check_support() allow switching
  bitmap_type to llbitmap after bitmap_dev is set on an unstarted array, so
  llbitmap runs against rdev->sb_start + 0 on member disks.
- drivers/md/md-bitmap.c:metadata_store() allows mutating
  bitmap_info.external while ext_bdev_file is configured.
- drivers/md/md-bitmap.c:md_bitmap_init_from_disk() only validates backing
  capacity for file and not for ext_bdev_file.

[ ... ]

> @@ -6079,6 +6088,25 @@ lbs_store(struct mddev *mddev, const char *buf, si=
ze_t len)
>  static struct md_sysfs_entry md_logical_block_size =3D
>  __ATTR(logical_block_size, 0644, lbs_show, lbs_store);
> =20
> +static ssize_t
> +bitmap_dev_store(struct mddev *mddev, const char *buf, size_t len)
> +{
> +	int err;
> +
> +	if (mddev->pers)
> +		return -EBUSY;
> +	if (mddev->bitmap_info.ext_bdev_file ||
> +	    mddev->bitmap_info.file || mddev->bitmap_info.offset)
> +		return -EBUSY;
> +	err =3D md_bitmap_set_ext_bdev(mddev, buf);
> +	if (err)
> +		return err;
> +	mddev->bitmap_id =3D ID_BITMAP;
> +	return len;
> +}

[Severity: Medium]
Should bitmap_dev_store() acquire mddev_lock(mddev)?

md_attr_store() invokes entry->store() with no mddev lock held.  Two
concurrent writes to bitmap_dev can both pass the ext_bdev_file check and c=
all
bdev_file_open_by_dev(), leaking the first struct file and permanently hold=
ing
the exclusive block device claim, or race with md_run() and md_clean().

[Severity: Medium]
Does ext_bdev_file leak if an unstarted mddev configured via bitmap_dev is
destroyed without calling do_md_stop()?

When an unstarted mddev with no raid_disks, disks, ctime, or hold_active dr=
ops
its last reference in __mddev_put(), it is torn down via mddev_delayed_dele=
te()
-> mddev_free() -> mddev_destroy(), bypassing md_clean().  Because neither
mddev_free() nor mddev_destroy() calls md_bitmap_clear_ext_bdev(), the file
handle and exclusive block device claim are leaked until reboot.

[ ... ]

> @@ -6524,7 +6553,7 @@ static enum md_submodule_id md_bitmap_get_id_from_s=
b(struct mddev *mddev)
>  	sector_t sector;
>  	u32 version;
> =20
> -	if (!mddev->bitmap_info.offset)
> +	if (!mddev->bitmap_info.offset && !mddev->bitmap_info.ext_bdev_file)
>  		return ID_BITMAP_NONE;

[Severity: Low]
Is the added !mddev->bitmap_info.ext_bdev_file condition in
md_bitmap_get_id_from_sb() dead and inverted?

Its sole caller md_bitmap_create_nosysfs() returns early whenever
ext_bdev_file is non-NULL, so this branch is unreachable today.  If another
caller ever invoked it with ext_bdev_file set, the function body only reads
from member rdevs at bitmap_info.offset (0) rather than the external bitmap
device.

[ ... ]

> @@ -6818,11 +6852,17 @@ int md_run(struct mddev *mddev)
>  		err =3D -EINVAL;
>  	}
>  	if (err =3D=3D 0 && pers->sync_request &&
> -	    (mddev->bitmap_info.file || mddev->bitmap_info.offset)) {
> +	    (mddev->bitmap_info.file || mddev->bitmap_info.offset ||
> +	     mddev->bitmap_info.ext_bdev_file)) {
>  		err =3D md_bitmap_create(mddev);
> -		if (err)
> +		if (err)  {
>  			pr_warn("%s: failed to create bitmap (%d)\n",
>  				mdname(mddev), err);
> +			if (mddev->bitmap_info.ext_bdev_file) {
> +				md_bitmap_clear_ext_bdev(mddev);
> +				mddev->bitmap_info.offset =3D 0;
> +			}
> +		}
>  	}

[Severity: Medium]
Can later startup failures leave ext_bdev_file pinned after md_bitmap_destr=
oy()
runs?

If md_run() fails allocating mddev->serial_info_pool and jumps to
bitmap_abort, or if mddev->bitmap_ops->load() fails in do_md_run(),
md_bitmap_destroy() tears down the bitmap and removes bitmap/location witho=
ut
calling md_bitmap_clear_ext_bdev().  ext_bdev_file remains exclusively open
and bitmap_dev rejects rewrites with -EBUSY until the array is stopped.

[ ... ]

> @@ -7056,6 +7096,8 @@ static void md_clean(struct mddev *mddev)
>  	mddev->bitmap_info.daemon_sleep =3D 0;
>  	mddev->bitmap_info.max_write_behind =3D 0;
>  	mddev->bitmap_info.nodes =3D 0;
> +	if (mddev->bitmap_info.ext_bdev_file)
> +		md_bitmap_clear_ext_bdev(mddev);
>  }

[Severity: High]
Can releasing ext_bdev_file only in md_clean() leave a dangling bdev->bd_ho=
lder
pointer to freed struct mddev memory?

md_bitmap_set_ext_bdev() opens the bitmap device with holder =3D mddev, but=
 both
__mddev_put() (which does not check ext_bdev_file before queuing del_work) =
and
md_exit() on module unload destroy inactive mddevs via mddev_free() without
calling md_clean().  That kfrees struct mddev while ext_bdev_file is leaked
and bdev->bd_holder still points to the freed slab object.

[ ... ]

> @@ -7533,13 +7576,15 @@ int md_add_new_disk(struct mddev *mddev, struct m=
du_disk_info_s *info)
>  	if (!mddev->raid_disks) {
>  		int err;
>  		/* expecting a device which has a superblock */
> -		rdev =3D md_import_device(dev, mddev->major_version, mddev->minor_vers=
ion);
> +		rdev =3D md_import_device(dev,
> +					mddev->persistent ? mddev->major_version : -2,
> +					mddev->persistent ? mddev->minor_version : -1);
>  		if (IS_ERR(rdev)) {
>  			pr_warn("md: md_import_device returned %ld\n",
>  				PTR_ERR(rdev));
>  			return PTR_ERR(rdev);
>  		}
> -		if (!list_empty(&mddev->disks)) {
> +		if (!list_empty(&mddev->disks) && mddev->persistent) {

[Severity: High]
Does this regression break v0.90 assembly and exclusive block-device claimi=
ng
in md_add_new_disk()?

md_ioctl() permits ADD_NEW_DISK before SET_ARRAY_INFO on a fresh mddev where
mddev->persistent is still 0; passing -2 and skipping the UUID check preven=
ts
v0.90 superblocks from being loaded and validated during assembly.  Worse,
md_import_device() treats super_format =3D=3D -2 as a shared &claim_rdev ho=
lder
(intended only for external metadata containers), allowing a member disk of=
 a
non-persistent array to be added to multiple arrays simultaneously.  This
change is also not mentioned in the commit message.

> diff --git a/drivers/md/md.h b/drivers/md/md.h
> index 6440da2921050..b82b30b3b8f97 100644
> --- a/drivers/md/md.h
> +++ b/drivers/md/md.h
> @@ -975,6 +976,9 @@ extern void mddev_destroy_serial_pool(struct mddev *m=
ddev,
>  struct md_rdev *md_find_rdev_nr_rcu(struct mddev *mddev, int nr);
>  struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev);
> =20
> +extern int md_bitmap_set_ext_bdev(struct mddev *mddev, const char *spec);
> +extern void md_bitmap_clear_ext_bdev(struct mddev *mddev);

[Severity: High]
Does this break linking md-mod when CONFIG_MD_BITMAP=3Dn?

md-bitmap.o is only built when CONFIG_MD_BITMAP is enabled, whereas md.c
unconditionally calls md_bitmap_set_ext_bdev() in bitmap_dev_store() and
md_bitmap_clear_ext_bdev() in md_run() and md_clean().  Adding
#ifdef CONFIG_MD_BITMAP stubs (returning -EOPNOTSUPP or -EINVAL from
md_bitmap_set_ext_bdev()) would fix the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210082448.3895=
28-1-yoshinori.sato@nifty.com?part=3D1
