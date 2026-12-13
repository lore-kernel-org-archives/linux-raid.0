Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191394;
	b=I9l3DgM/MqvF+qrbHsYGI5a8z5Db9dCgJ8UpHA20q0JSL8FqgamtA5JCgOvXrDXsXRCL
	 9b9r8XhB805fdEnS71J0lBKi/sZju1nMMwzjm7R4Cdyzrj0OuVWU8T6RxzxWamIJXJb94
	 l6/FEckR3HC2n1oXSeeUHbwfJgD78Nu6UGnwc20lE6qrdYpxteFFHlJEU4EEaOOKdVuI3
	 S598UqIvoDWwZJNok5FTzBORLjtoSmN5MS/LVupUhSGMe3fOEjVxLWJb3LokGVjzppStW
	 ob2DtCWZ6GDEJ4BuEnSQyC52Nkqmt6lIHdcG7ew403OyWMoB2AZV6DtRuCv/obRvImg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uaSpNML+9yFSRqFRvhWf7OxEKta9etCtbRMmah0pXw8=;
	b=0uPVrLOkGiEcZO4BKWj3hZHYIbLUa6lYH43Gm4UmxHGXGsiyprjvLIoKLb0BBeN8JBtO
	 j+l4k3YN6AfVrZKzT6UpxGvFh3gidQAydOjPpC/eKXB5VFe/QuPQLcwvY3OLaCbwOS+44
	 5HskEYK8E3r2Unykx3aImMrq2i+VXUwn0C1uNWS8PN+pwT+keme2OL3dIa2Y5JJt8ABbN
	 u6H60S8Eg+bjZ5Pt/pWLLvbHMcR7fpgeGGLQSlxruyU+ALqH3Py9nw1PcXalUlgrZXafE
	 Hqlzv9IOQdEW/3zYpuA8R3n8zDEdkI2CWk4Zk0gGtNdFWCUxqVKrZkIMrVMh79vGi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWumRhKg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3486C606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 19:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWumRhKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913C11F01562;
	Sun, 13 Dec 2026 19:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191393;
	bh=uaSpNML+9yFSRqFRvhWf7OxEKta9etCtbRMmah0pXw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWumRhKgMoaTQ8hhcuem5vj/n8PEbU2LgVeZar9RWtEv/JCcgJIKRMu0sy6clpkiF
	 w0dpbh0I5VhXtXgfvwWEHfsSxgXk9CewkILo5ulTYSjP0qi5J9DJ5mE4hajgWjKLAh
	 Iw56qpCDSNljfJr7XZ0sdK5r/vp6sKzXlWMUjGNE6mREsv2oNUQvxajDSZ5ywckGPJ
	 MLUV0AvfDL7YIhVnLN/rvlp4NDChYpi5UWcBoZDdQOFR4eK+rVI1i6fXHmL55sVEcD
	 A2GZsyhkh0lh2ST/PPVER3sPlmhApUL1zlkXz1B9ti6bhtC35NwreFhRGO9yIPVlkV
	 5yDFQALwKrs9g==
Message-ID: <sashiko-outbox-267204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-bitmap: merge the bitmap copies of all members on
 load
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykola Marzhan" <mykola@meshstor.io>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261213193139.515148-1-mykola@meshstor.io>
References: <20261213193139.515148-1-mykola@meshstor.io>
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
Date: Sun, 13 Dec 2026 19:49:53 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] md/md-bitmap: GFP_KERNEL allocation in read_sb_page() risks
  reclaim deadlock
- [Medium] md/md-bitmap: merged bitmap pages beyond page 0 not persisted
  to disk
- [Medium] md/md-bitmap: read_sb_page() silently ignores sync_page_io()
  read failures
- [Medium] md/md-bitmap: unconditional serial read amplification in
  read_sb_page()
- [Low] md/md-bitmap: missing Fixes trailer for read_sb_page() bug fix
- [Low] md/md-bitmap: per-page scratch page alloc/free churn in
  read_sb_page()
--

commit 00304fbf9526cd24f45757fd50c61d3b0e592e09
Author: Mykola Marzhan <mykola@meshstor.io>

> md/md-bitmap: merge the bitmap copies of all members on load
>
> If a member fails and the system crashes or loses power before the
> superblocks record the failure, a raid1 or raid10 array with an
> internal bitmap can be assembled again with all members In_sync
> although their data differs.
>
> Each member has a copy of the bitmap, and read_sb_page() loads it from
> the first In_sync member. After a member fails, new writes wait until
> the superblocks record the failure, but a write that is already past
> that wait goes on. If its bitmap page is written after the member
> failed, its bit and its data reach only the other members. After the
> restart, if the bitmap is loaded from the failed member, the chunk is
> not resynced, and reads return old or new data depending on the member.
>
> OR the bits of all In_sync members that can be read, so a chunk is
> clean only if all of these copies say so. This can only add chunks to
> the resync. The resync then makes the members identical, with either
> the old or the new data, as after any unclean shutdown.
>
> Signed-off-by: Mykola Marzhan <mykola@meshstor.io>

[Severity: Low]
This looks like a bug fix for single-member bitmap loading in
read_sb_page().  Should this include:

  Fixes: a654b9d8f851 ("[PATCH] md: allow md intent bitmap to be stored nea=
r the superblock.")

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4ba934de186cc..76301a4a8a508 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -344,14 +344,34 @@ static void md_bitmap_checkfree(struct bitmap_count=
s *bitmap, unsigned long page

[ ... ]

> +	if (merge) {
> +		tmp =3D alloc_page(GFP_KERNEL);
> +		if (!tmp)
> +			return -ENOMEM;
> +	}

[Severity: High]
Can alloc_page(GFP_KERNEL) deadlock in memory reclaim when the device is
suspended?

During dm-raid resume, do_resume() -> dm_resume() -> __dm_resume() ->
dm_table_resume_targets() -> raid_preresume() ->
__load_dirty_region_bitmap() -> md_bitmap_init_from_disk() calls
read_sb_page() while DMF_BLOCK_IO_FOR_SUSPEND is still set and without
memalloc_noio_save().  Under memory pressure, GFP_KERNEL direct reclaim can
submit writeback or swap I/O back to the suspended dm-raid device and block
resume indefinitely.

Using GFP_NOIO here, as md_bitmap_checkpage() and llbitmap_read_page() do,
avoids reentering the suspended device.

[Severity: Low]
Does allocating and freeing tmp on every read_sb_page() call add avoidable
allocator churn across multi-page bitmaps?

md_bitmap_init_from_disk() calls read_sb_page() once per page in
store->file_pages, so this allocates and frees a scratch page on every
iteration even on a degraded single-member array where tmp is never used.
Allocating a single scratch page outside the loop in
md_bitmap_init_from_disk() (or lazily on the second readable rdev) would
avoid the repeated allocations and extra -ENOMEM failure points.

>  	rdev_for_each(rdev, mddev) {
>  		u32 iosize =3D roundup(size, bdev_logical_block_size(rdev->bdev));
> @@ -361,10 +381,20 @@ static int read_sb_page(struct mddev *mddev, loff_t=
 offset,
>  		    test_bit(Bitmap_sync, &rdev->flags))
>  			continue;
> =20
> -		if (sync_page_io(rdev, sector, iosize, page, REQ_OP_READ, true))
> +		if (!sync_page_io(rdev, sector, iosize, dst, REQ_OP_READ, true))
> +			continue;
> +		if (!merge)
>  			return 0;
> +
> +		if (dst =3D=3D tmp)
> +			bitmap_or(bits, bits, page_address(tmp) + skip, nbits);
> +		dst =3D tmp;
> +		ret =3D 0;
>  	}

[Severity: Medium]
Should a failed sync_page_io() on an In_sync rdev really be skipped silently
when merge is true?

If rdev 0 holds the stale clean copy and rdev 1 (which received the write)
suffers a read error on its bitmap sector during load, read_sb_page()
returns 0 with only rdev 0's clean bits while leaving rdev 1 In_sync, so
the mirror divergence still persists.  Unlike llbitmap_read_page(), this
neither faults the unreadable member via md_error() nor marks the page's
bitmap bytes dirty (0xff) to force resync of the affected chunks.

[ ... ]

> @@ -1370,8 +1400,11 @@ static int md_bitmap_init_from_disk(struct bitmap =
*bitmap, sector_t start)
>  		if (file)
>  			ret =3D read_file_page(file, i, bitmap, count, page);
>  		else
> +			/* the bitmap superblock is not part of the bits */
>  			ret =3D read_sb_page(mddev, 0, page, i + node_offset,
> -					   count);
> +					   count, true,
> +					   i =3D=3D 0 && !mddev->bitmap_info.external ?
> +					   sizeof(bitmap_super_t) : 0);
>  		if (ret)
>  			goto err;
>  	}

[Severity: Medium]
Are merged bitmap pages beyond page 0 persisted back to disk when outofdate
is false?

read_sb_page() merges the bits into store->filemap[i] in memory, and
md_bitmap_set_memory_bits() sets the in-memory counter to 2 | NEEDED_MASK
without setting BITMAP_PAGE_DIRTY or BITMAP_PAGE_NEEDWRITE.  Afterward,
bitmap_load() only calls bitmap_update_sb(), which writes store->sb_page
(page 0) and leaves pages i >=3D 1 unwritten on the stale member.

If the surviving member with the dirty bit fails before resync reaches a
chunk on page i >=3D 1, the stale member's on-disk page still has that bit
clear.  After a restart and bitmap-based re-add, raid1_sync_request() skips
the chunk and returns both members to In_sync with divergent data.
Persisting modified merged pages via filemap_write_page() would keep all
members' on-disk bitmaps consistent.

[Severity: Medium]
Is passing merge=3Dtrue unconditionally and reading each rdev serially
acceptable for large arrays and suspended I/O paths?

read_sb_page() now issues blocking sync_page_io() calls one page and one
rdev at a time across every In_sync member, even on raid4/5/6 arrays (which
the commit message notes are unaffected) and when outofdate (BITMAP_STALE)
is set and the code right below overwrites all merged bytes with 0xff.

In location_store(), this runs under mddev_suspend_and_lock(mddev),
directly extending live array I/O stalls, and clustered MD multiplies the
serial reads across all cluster slots in gather_all_resync_info() and
gather_bitmaps().  Skipping the merge when outofdate is true or on
unaffected RAID levels, and issuing multi-rdev reads concurrently rather
than serially, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213193139.5151=
48-1-mykola@meshstor.io?part=3D1
