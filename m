Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085488;
	b=xGKuDS67/3ciBrHEVr108bJIbmlHvjKlT1nJJa2dHkb86u2UzPz4yTVJ3B1DHdb2sZXk
	 czcBqjsu68AWvkDO3uFPPUfAyIMAij6qg003UGe2i+i6M98qQSg6T3BxXt3Cny/9yzmJz
	 VYqYQAe97GWG9Os4LBJwO7hiFsZcdQUXNZPq6FIwWZu13FgrbonTPLUpi4aDvbSiZeXPU
	 f7cl50VjLNgPsQICOG30zQS3YHi3tXwRVS9kb+FIatFFYQ/0KIkylItLYglh0KN4RS+1L
	 lJB+Jn+3S/kx5jyGONSuOgo/RcJs8uBYOQgarJjhZoiWN67sw+lhzZE3JikyIDGlaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j2zX9QF3so98AjEXMvv2hC9TQybmtZk9TLIvOfGrUtA=;
	b=jpd943gW2UAjSP1KCxxD3EUmIzl4t7+2qdt2Q1XABtIcUm4Lba1YR7F/emUIosytDh3X
	 xcAmm8Jz1Hf5QPu7M87pNH5BxUo9pO2GVUcgQDLOYhRfR+RzBo0jjhNeafUqiO+L80/Rj
	 raUksHzWUnu3MAHa96wMK1PzFl/r0e/fqF65Xp+qNuXcmn5TSkG8j+2R3Yg/DZg1uKQ20
	 z7uogfYaUaUwwCRHrh6+fj8dCTJFQxCmsffuND2VyE4zRYpBjUfHzxaO5vrJUEyVjgdeO
	 uO1eW9oYhj0/Kdy2mAmcY8Q7N1r3HYEa6gJb2Uxb6MWlDJ9VP8At+tqnQ070OIJZb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRsamU2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2418C606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 04:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRsamU2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2611F000D9;
	Thu, 24 Dec 2026 04:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085487;
	bh=j2zX9QF3so98AjEXMvv2hC9TQybmtZk9TLIvOfGrUtA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fRsamU2l8WWs8aOollDdqVTpXkMrdjRgRIflAutJc5uRL6ExZSTtM9nK7v4C4svz0
	 zvDE74h7aVOhiUQoMEZyHpkm6p/Z6Q5IG7bn7UTCqSe8rVxcKHz8Zy5cSZ7uj+59r2
	 Ri8b3xPXNzsRByo4vd+pNR5FRyqiHtYjmRJOC8jLc992cSiOKVeIQBGGb+R4IZQKtN
	 VjXCiAAo0/GaIdZBvT2IBMeTAizWYJLvorqyZGPG+lzmW17QWYokW/iG6ta/BjY0MW
	 HcgfTmdVHDsqlnftLBtx7nftYMOEvdLfuMPd8c6jgXSnktIThAdYGuBGUzVvIvGLNV
	 ViqOnDKM9EahA==
Message-ID: <sashiko-outbox-286850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid1: finish cleanup before completing master bio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
References: <20261224035514.154938-1-26031212468@stu.xidian.edu.cn>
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
Date: Thu, 24 Dec 2026 04:11:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid1: allow_barrier() before call_bio_endio() breaks
  quiesce() barrier
--

commit cd2d9a8c2909940e6e2c1a501410445a4a80c1b6
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

md/raid1: finish cleanup before completing master bio

This commit reorders raid_end_bio_io() to free the r1bio, release the
barrier, and drop the rdev pending count before calling call_bio_endio().
It also holds an extra active_io reference for write-behind I/Os until
raid_end_bio_io() finishes.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 95f2d78e434ec..c5df1ec8dbdff 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -318,38 +318,54 @@ static void reschedule_retry(struct r1bio *r1_bio)
[ ... ]
> -static void raid_end_bio_io(struct r1bio *r1_bio)
> +static void raid_end_bio_io(struct r1bio *r1_bio, struct md_rdev *rdev)
>  {
> +	struct mddev *mddev =3D r1_bio->mddev;
>  	struct bio *bio =3D r1_bio->master_bio;
> -	struct r1conf *conf =3D r1_bio->mddev->private;
> +	struct r1conf *conf =3D mddev->private;
>  	sector_t sector =3D r1_bio->sector;
> +	bool behind =3D test_bit(R1BIO_BehindIO, &r1_bio->state);
> +	bool uptodate =3D test_bit(R1BIO_Uptodate, &r1_bio->state);
> +	bool returned;
> =20
>  	/* if nobody has done the final endio yet, do it now */
> -	if (!test_and_set_bit(R1BIO_Returned, &r1_bio->state)) {
> +	returned =3D test_and_set_bit(R1BIO_Returned, &r1_bio->state);
> +	if (!returned)
>  		pr_debug("raid1: sync end %s on sectors %llu-%llu\n",
>  			 (bio_data_dir(bio) =3D=3D WRITE) ? "write" : "read",
>  			 (unsigned long long) bio->bi_iter.bi_sector,
>  			 (unsigned long long) bio_end_sector(bio) - 1);
> =20
> -		call_bio_endio(r1_bio);
> -	}
> -
>  	free_r1bio(r1_bio);
>  	/*
>  	 * Wake up any possible resync thread that waits for the device
>  	 * to go idle.  All I/Os, even write-behind writes, are done.
>  	 */
>  	allow_barrier(conf, sector);
> +	if (rdev)
> +		rdev_dec_pending(rdev, mddev);
> +
> +	/*
> +	 * Completing the master bio can drop the last active_io reference
> +	 * and let the stop path free conf.  Do not access conf after this poin=
t.
> +	 */
> +	if (!returned)
> +		call_bio_endio(bio, uptodate);
> +
> +	/*
> +	 * Write-behind completes the master bio before all mirror I/Os are
> +	 * done, so keep mddev active until this r1bio is cleaned up.
> +	 */
> +	if (behind)
> +		percpu_ref_put(&mddev->active_io);
>  }

[Severity: High]
Does moving allow_barrier() ahead of call_bio_endio() break callers of
pers->quiesce(mddev, 1) that do not suspend the array?

Previously, call_bio_endio() ran md_end_clone_io() -> md_bitmap_end()
before allow_barrier() woke freeze_array().  With this change,
raid1_quiesce(mddev, 1) can return while md_bitmap_end() and the
active_io release are still pending:

CPU0                              CPU1
size_store()                      raid_end_bio_io()
  ... -> llbitmap_resize()          allow_barrier(conf, sector)
    raid1_quiesce(mddev, 1)
      freeze_array() returns
    llbitmap_expand_pages()
      kfree(llbitmap->pctl)
                                    call_bio_endio(bio, uptodate)
                                      md_end_clone_io()
                                        llbitmap_end_write()
                                          llbitmap->pctl[idx]
                                            <-- use-after-free

Online resize via size_store() calls pers->quiesce(mddev, 1) without
mddev_suspend(), letting llbitmap_expand_pages() free llbitmap->pctl while
llbitmap_release_barrier() still reads it.  With classic bitmaps, the same
race lets bitmap_end_write() decrement a freshly zeroed counter.

Spare recovery in md_do_sync() also relies on pers->quiesce(mddev, 1)
without mddev_suspend(), so returning early can scan the bitmap before
bitmap_end_write() sets NEEDED_MASK and skip dirty chunks.

Sysfs stops in array_state_store() similarly destroy mddev->bitmap and
active_io after pers->quiesce(mddev, 1) without suspending, exposing
delayed md_end_clone_io() or percpu_ref_put(&mddev->active_io) to a
use-after-free or NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224035514.1549=
38-1-26031212468@stu.xidian.edu.cn?part=3D1
