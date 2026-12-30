Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626219;
	b=Bxanh7XQ/ogv16Ff102bd8Zg0oaLgckjbvQOP8WoQ+69ptwN1NZCczcHWKttLIarPLCq
	 vriKQy2Jpf0LXUrggsOxvFAgv5iyI+hrwUPT+u/uoY2F6dUaMaGlTaCz4c+frh6zJYYrr
	 Qjdz0x2tSrMGucYHODoyMh4rz55AvScsoSSPmYHw7FXxCRenTNXgCBIFykmAMTT9NN1th
	 VtzSTK95Bqq2EJH74KlZpK17sXr12L4oZl1GjuKgQV1a4Hs1SGMcysgjp6NXeKTuQJ0GO
	 hWA0D94eXMFhhwuOllClfZ55+1Iq0iTDhTMfkD7rRq9e50rkTtYouG5VEyn9cdmHWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DR2mh67HJQtsbkkSYeT+LZMqVqvQcGLlmDkm5e/O7do=;
	b=R+x+WnSdLZ/ICWkR8d1wnu+5noTkF2i8eTLDoisy95k3dlvs7xyhh6zdAaUe7DKYS0y1
	 gF9saXUgKSEwcBhWGVDvqYbAlcScBQbkO5NQ/l/1BkjkJMR9Fhy1rpiyCfKkWkbMxn2pB
	 CEUw+JC2+SR9GO6OECAwQbQzPrlZpYe2QSSjZbBKNGNLxwVmeumpuJ7kYcCCRVH6IYcFa
	 g3pfgxQMoRJwhJwJHXxZ2OlVUdR5aMm+NM/ngqUFrw23aImxtNE2nVsfk1i0UZWXm8Njd
	 sr+16FD63y2GtVgZM1y6BpgTC8aGmK94QvCyYN5gPdGgbZ6fYjVpz1sg+fKfZs7ziLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dFPo/+vM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70C3606A697
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 10:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFPo/+vM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811581F00AF2;
	Wed, 30 Dec 2026 10:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626219;
	bh=DR2mh67HJQtsbkkSYeT+LZMqVqvQcGLlmDkm5e/O7do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFPo/+vM0kNY3YYY1yZfV7tKK3BUgOmt6JYo2XWwBUsROytIgH3pF3WkN0LHtJsdJ
	 W0CYlTyoZBdB0459Tnj+V0xzTjP2ZQmacQ9b+U2J2sX63lqZ4ir5Aa5DmhXkaEvHIC
	 FaF/6FAfywARmToroaKHLetzkRxIQg/kc8H/8tEW09gEguMRXV6oZ9+jZ2uEdVSPQU
	 XEn3umpovHOgZpzlwBnwRBEmrBUQi8XsBfHU8MLDFdNNy6w3U/c+Lf31zC7ysPoOec
	 ajmUxgHE5gIm3z1u8pj9ZKFIkI/eERJLbwV+eK+QZDKuCQoZFEAHOzlSOTMMnuqwbq
	 ELrTfgNRvhKwg==
Message-ID: <sashiko-outbox-292686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/14] md/raid10: use the data IO offset for bad
 block accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261230100044.814590-3-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
 <20261230100044.814590-3-dayou5941@163.com>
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
Date: Wed, 30 Dec 2026 10:23:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md/raid10: stale R10BIO_NewDataOffset and is_new after
  new_offset_store()
- [Medium] md/raid10: r10_bio_is_new() diverges from live
  choose_data_offset()
- [Low] md/raid10: unsynchronized 64-bit accesses to data_offset and
  new_data_offset
--

commit e17159d2289bdb7ade969c1fcc7fc171ca5e6013
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: use the data IO offset for bad block accounting

This commit adds is_badblock_at() and rdev_has_badblock_at() to check
bad blocks against either rdev->data_offset or rdev->new_data_offset,
and records R10BIO_NewDataOffset in raid10_find_phys() so raid10 bad
block checks, updates, and narrow_write_error() use the latched offset
selector.

> diff --git a/drivers/md/md.h b/drivers/md/md.h
> index d31211d2b2104..2da3398c1881f 100644
> --- a/drivers/md/md.h
> +++ b/drivers/md/md.h
> @@ -296,36 +296,49 @@ enum flag_bits {
>  	Nonrot,			/* non-rotational device (SSD) */
>  };
> =20
> -static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t=
 sectors,
> -			      sector_t *first_bad, sector_t *bad_sectors)
> +static inline int is_badblock_at(struct md_rdev *rdev, sector_t s,
> +				 sector_t sectors, int is_new,
> +				 sector_t *first_bad, sector_t *bad_sectors)
>  {
>  	if (unlikely(rdev->badblocks.count)) {
> -		sector_t data_offset =3D READ_ONCE(rdev->data_offset);
> -		int rv;
> -
> -		rv =3D badblocks_check(&rdev->badblocks, data_offset + s,
> -				    sectors,
> -				    first_bad, bad_sectors);
> +		sector_t offset =3D is_new ? READ_ONCE(rdev->new_data_offset)
> +				 : READ_ONCE(rdev->data_offset);

[Severity: Low]
Can these lockless reads of rdev->new_data_offset and rdev->data_offset
race with concurrent updates in new_offset_store() and
md_finish_reshape()?

md_finish_reshape() updates rdev->data_offset with a plain store under
conf->device_lock without draining active IOs, and new_offset_store()
updates rdev->new_data_offset with a plain store under
mddev->reconfig_mutex without suspending the array.  is_badblock_at()
uses READ_ONCE() without matching WRITE_ONCE() on the writers, while
r10_sync_page_io(), narrow_write_error(), rdev_set_badblocks(), and
rdev_clear_badblocks() use plain reads.

This triggers KCSAN data-race reports, and on 32-bit kernels where
sector_t is a 64-bit type, an unsynchronized update crossing a 32-bit
word boundary can tear the offset read.

[ ... ]

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 5b6207e3c43d3..9380e60b85845 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -664,6 +666,18 @@ static void raid10_find_phys(struct r10conf *conf, s=
truct r10bio *r10bio)
>  	} else
>  		clear_bit(R10BIO_Previous, &r10bio->state);
> =20
> +	/*
> +	 * Record which data offset the IO uses, so that the same offset
> +	 * is used for the bad blocks when the IO completes, even if the
> +	 * reshape state changes in between.
> +	 */
> +	if (!test_bit(R10BIO_Previous, &r10bio->state) &&
> +	    (conf->reshape_progress !=3D MaxSector ||
> +	     test_bit(MD_RECOVERY_RESHAPE, &conf->mddev->recovery)))
> +		set_bit(R10BIO_NewDataOffset, &r10bio->state);
> +	else
> +		clear_bit(R10BIO_NewDataOffset, &r10bio->state);
> +
>  	__raid10_find_phys(geo, r10bio);
>  }

[Severity: Medium]
Can latching R10BIO_NewDataOffset as a boolean instead of the numeric
offset cause narrow_write_error() and bad-block updates to target a
different rdev->new_data_offset after reshape completes?

At the end of a reshape, end_reshape() copies rdev->new_data_offset into
rdev->data_offset without draining in-flight or retry-queued IOs, and
md_reap_sync_thread() clears MD_RECOVERY_RUNNING and MD_RECOVERY_RESHAPE
without suspending the array.  Once MD_RECOVERY_RUNNING is clear,
new_offset_store() can overwrite rdev->new_data_offset via sysfs:

CPU0                              CPU1
raid10_find_phys()
  set R10BIO_NewDataOffset
...
                                  end_reshape()
                                    md_finish_reshape()
                                      rdev->data_offset =3D 4096
                                  md_reap_sync_thread()
                                    clear MD_RECOVERY_RUNNING
                                  new_offset_store()
                                    rdev->new_data_offset =3D 6144
narrow_write_error()
  r10_bio_is_new() -> 1
  write at wsector + 6144         <-- writes to wrong offset

Because narrow_write_error() now uses r10_bio_is_new() instead of
choose_data_offset(), the retry write silently overwrites unrelated
sectors at the new offset and records bad blocks there; similarly,
raid10_end_write_request(), handle_write_completed(), and
fix_read_error() check, clear, or set bad blocks at the overwritten
new_data_offset.

A similar race happens in r10_sync_page_io(), which collapses its
data_offset argument into is_new before sleeping in sync_page_io_at()
and then passes is_new to rdev_set_badblocks(); during a frozen reshape,
new_offset_store() can change rdev->new_data_offset before
rdev_set_badblocks() re-reads it.

Storing the resolved sector_t offset (or passing it directly into the
bad-block helpers) would keep each IO and its bad-block accounting bound
to the same physical offset.

[ ... ]

> @@ -2627,9 +2661,10 @@ static void fix_read_error(struct r10conf *conf, s=
truct mddev *mddev, struct r10
>  			if (rdev &&
>  			    test_bit(In_sync, &rdev->flags) &&
>  			    !test_bit(Faulty, &rdev->flags) &&
> -			    rdev_has_badblock(rdev,
> -					      r10_bio->devs[sl].addr + sect,
> -					      s) =3D=3D 0) {
> +			    rdev_has_badblock_at(rdev,
> +						 r10_bio->devs[sl].addr + sect,
> +						 s,
> +						 r10_bio_is_new(r10_bio)) =3D=3D 0) {
>  				atomic_inc(&rdev->nr_pending);
>  				success =3D sync_page_io_at(rdev,
>  							  r10_bio->devs[sl].addr +

[Severity: Medium]
Can r10_bio_is_new() diverge from choose_data_offset() on the same
r10_bio when the reshape state changes mid-IO?

raid10_find_phys() latches R10BIO_NewDataOffset once, and bad-block
checks, bad-block updates, and narrow_write_error() read that latched
bit.  However, choose_data_offset() still checks live
MD_RECOVERY_RESHAPE and conf->reshape_progress, and fix_read_error(),
raid10_read_request(), and raid10_write_one_disk() still call
choose_data_offset().

On a clustered RAID10 array, process_metadata_update() calls
md_reload_sb() -> check_sb_changes() -> raid10_start_reshape() without
suspending the array while normal IOs or retries are in flight:

CPU0                              CPU1
raid10_find_phys()
  clear R10BIO_NewDataOffset
...
                                  check_sb_changes()
                                    raid10_start_reshape()
                                      set MD_RECOVERY_RESHAPE
fix_read_error()
  rdev_has_badblock_at(..., 0)    <-- checks data_offset
  sync_page_io_at(...,
    choose_data_offset())         <-- reads new_data_offset

In the same way, raid10_read_request() and raid10_write_one_disk() can
submit data IO to rdev->new_data_offset while read_balance(),
raid10_write_request(), and write completion check or update bad blocks
at rdev->data_offset, causing known bad blocks to be missed or recorded
at the wrong offset.  Using the same latched offset in
choose_data_offset() would keep data IO and bad-block accounting
consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095643.8016=
55-1-dayou5941@163.com?part=3D13
