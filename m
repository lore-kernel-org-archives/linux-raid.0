Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512951;
	b=RhRuVpJU6pFvka2wExd2UOUEqKiUzwSLi9UStW/VbAYXH2FwMOiOHl4gglphOnDNsirH
	 i2YLquyW65xlQ/ukzN1DW4u5yF91jNRYTXOV6cuwQHeQc9vE+CGxBIugRmDcElCOVujSZ
	 hcvUI10V114eJZUxfa27NHgHo2ENciWjzgnikZC2LzImBnkukFwx93xhwROmeXf969Tqu
	 +JnDqDgi0LNKBvsWkLpDRMOI7+PE1lqaZe0ypMYYCI0him5m4yOau+j0SzpNauvzgRxn7
	 /gFnzjy+axMv3cIyCHOBMeA3cdkLXLD6R48oRqpwk7wAuAzzzfA4DTzLlRaGxaYXadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mMbdgIvKQr9pHHkoxLGZcK4BYwWGNQJRUTR5amszsPQ=;
	b=OlK3f81aTL2Qk7H+6gbmXJnfI0mGD6MSmfUwU72L53hyj9eXnrMuGdvlvgUe0abFwCBy
	 2GSmTMs+432sRGGrOpkQEJq9+K53yU5Cj/84G9FHQ9UczbGGg0uNaHtADnLnH8H6QUS8N
	 Exy6ul+qOgCk6nrRGHF7RfRWiyO6RGNhwit6oZChnCMdzC0OtMCNP6unCDcJ5jflCR7o0
	 SV8wPhXuQnA32EOQeQ7tq3MfYVYfvS7NAAnbQXwGU+kF8sK6yFAbNR006FTQEG63/KQsk
	 iAK3Xx7IzmQbaeuNv/+fAz4iis4YOQcs2ThNRci00LnY9FXrP/+XAQ+TNmCcu32quBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcLlel40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4BA606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcLlel40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC97A1F000D9;
	Tue, 29 Dec 2026 02:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512951;
	bh=mMbdgIvKQr9pHHkoxLGZcK4BYwWGNQJRUTR5amszsPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcLlel40szcsfZJal76nHfrj/dyXmneAI7g9BHA1ka2kx7G2+EQterjHJBdf6VV4z
	 R7UOpGddx3Uk4voGViPZe7USjA7qlKwZ70hN7A4mvdlZ906ATcBkL3Rni1C4B/QPgd
	 0tcgwaC6q5f7hC9bvyqmQfbBs7NrF/r0WUZNagHH5TrQRg9wNdfGueggMvDLsOiI7N
	 jz3mXYZ6QGvbx/vx9Zma09yGgMP3zWnjRe4cE5YZnXhrHa3/nddk5Wb1WiKuRHYstT
	 yhtylMv5WpmY/Dtop8DDB5AzN1r6XD6WuhmEOtwtzEbao00GhUVw3aZumfvAyBnrnz
	 xgJTRZ1IzWKDw==
Message-ID: <sashiko-outbox-291118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/14] md/raid10: use the data IO offset for bad
 block accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229022432.3438712-3-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229022432.3438712-3-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:55:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md/raid10: TOCTOU race re-reading new_data_offset in badblock
  helpers
- [Medium] md/raid10: r10_badblocks_is_new() races with clustered
  reshape start
- [Low] md/raid10: unlocked 64-bit reads of data_offset in
  r10_badblocks_is_new()
--

commit 5211642de0280ac138db834cbb2a02e30e3271ed
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: use the data IO offset for bad block accounting

This commit adds is_new-aware bad block check helpers in md.h and updates
raid10 to pass whether the I/O uses new_data_offset when checking, setting,
or clearing bad blocks.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 33a5d137b5c1e..1787641c706f2 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -539,8 +542,9 @@ static void raid10_end_write_request(struct bio *bio)
>  			set_bit(R10BIO_Uptodate, &r10_bio->state);
> =20
>  		/* Maybe we can clear some bad blocks. */
> -		if (rdev_has_badblock(rdev, r10_bio->devs[slot].addr,
> -				      r10_bio->sectors) &&
> +		if (rdev_has_badblock_at(rdev, r10_bio->devs[slot].addr,
> +					 r10_bio->sectors,
> +					 r10_badblocks_is_new(r10_bio, rdev)) &&
>  		    !ignore_error) {
>  			bio_put(bio);
>  			if (repl)

[Severity: Medium]
Can r10_badblocks_is_new() return the wrong offset here when a clustered
reshape starts concurrently?

On a clustered raid10 array, normal writes outside the resync window are
submitted to rdev->data_offset with R10BIO_Previous clear while
conf->reshape_progress is still MaxSector.  While such a write is in flight,
a METADATA_UPDATED message runs process_metadata_update() -> md_reload_sb()
-> check_sb_changes() under reconfig_mutex without suspending or quiescing
normal I/O, calling raid10_start_reshape():

CPU0 (normal write)                 CPU1 (recv_daemon)
-------------------                 ------------------
raid10_write_request()
  raid10_find_phys()
    clear R10BIO_Previous
  choose_data_offset() -> data_offset
  raid10_write_one_disk()
                                    process_metadata_update()
                                      md_reload_sb()
                                        check_sb_changes()
                                          raid10_start_reshape()
                                            reshape_progress !=3D MaxSector
                                            set MD_RECOVERY_RESHAPE
raid10_end_write_request()
  r10_badblocks_is_new() -> 1       <-- checks new_data_offset

Because r10_badblocks_is_new() re-evaluates choose_data_offset() against
live reshape state, completion checks and handle_write_completed() can clear
a real bad block at new_data_offset that was never written while leaving a
bad block at data_offset uncleared.

[ ... ]

> @@ -1077,6 +1082,11 @@ static sector_t choose_data_offset(struct r10bio *=
r10_bio,
>  		return rdev->new_data_offset;
>  }
> =20
> +static int r10_badblocks_is_new(struct r10bio *r10_bio, struct md_rdev *=
rdev)
> +{
> +	return choose_data_offset(r10_bio, rdev) !=3D rdev->data_offset;
> +}
> +
>  static void raid10_unplug(struct blk_plug_cb *cb, bool from_schedule)
>  {
>  	struct raid1_plug_cb *plug =3D container_of(cb, struct raid1_plug_cb, c=
b);

[Severity: Low]
Does reading rdev->data_offset without synchronization here race with
md_finish_reshape()?

r10_badblocks_is_new() is called on every normal read and write completion
even when rdev->badblocks.count is zero, while end_reshape() ->
md_finish_reshape() updates rdev->data_offset =3D rdev->new_data_offset und=
er
conf->device_lock without raise_barrier() or WRITE_ONCE().  Similarly,
is_badblock_at() hoists the unlocked read of rdev->new_data_offset or
rdev->data_offset above the rdev->badblocks.count check, racing with
new_offset_store() and md_finish_reshape().

This triggers a KCSAN data race when a reshape finishes under active I/O,
and on 32-bit architectures where sector_t is still 64 bits, a concurrent
store crossing a 2 TiB boundary can tear the load and pass a corrupted
offset to the badblock helpers.

[ ... ]

> @@ -2567,7 +2585,9 @@ static int r10_sync_page_io(struct md_rdev *rdev, s=
ector_t sector,
>  			    int sectors, struct page *page, enum req_op op,
>  			    sector_t data_offset)
>  {
> -	if (rdev_has_badblock(rdev, sector, sectors) &&
> +	int is_new =3D data_offset !=3D rdev->data_offset;
> +
> +	if (rdev_has_badblock_at(rdev, sector, sectors, is_new) &&
>  	    (op =3D=3D REQ_OP_READ || test_bit(WriteErrorSeen, &rdev->flags)))
>  		return -1;
>  	if (sync_page_io_at(rdev, sector, sectors << 9, page, op,
> @@ -2578,7 +2598,7 @@ static int r10_sync_page_io(struct md_rdev *rdev, s=
ector_t sector,
>  		rdev_record_write_error(rdev);
>  	}
>  	/* need to record an error - either for the block or the device */
> -	rdev_set_badblocks(rdev, sector, sectors, 0);
> +	rdev_set_badblocks(rdev, sector, sectors, is_new);
>  	return 0;
>  }

[Severity: Medium]
Can rdev_set_badblocks() record the bad block at the wrong offset if
rdev->new_data_offset changes while sync_page_io_at() sleeps?

During a frozen reshape, MD_RECOVERY_RUNNING is clear, and new_offset_store=
()
only checks MD_RECOVERY_RUNNING without calling mddev_suspend() before
overwriting rdev->new_data_offset:

CPU0 (fix_read_error)               CPU1 (sysfs new_offset)
---------------------               -----------------------
r10_sync_page_io(..., data_offset)
  is_new =3D data_offset !=3D rdev->data_offset
  sync_page_io_at(..., data_offset)
    [sleeps on I/O]
                                    new_offset_store()
                                      rdev->new_data_offset =3D new_offset
    [I/O fails]
  rdev_set_badblocks(..., is_new)
    s +=3D rdev->new_data_offset      <-- wrong offset

The same race exists between r10_badblocks_is_new() and is_badblock_at()
across end_reshape() -> md_reap_sync_thread() -> new_offset_store(), where
bad blocks can be missed, recorded, or cleared at an unrelated physical
sector.  Passing the resolved sector_t data_offset directly to the badblock
helpers instead of is_new would avoid re-reading rdev->new_data_offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D13
