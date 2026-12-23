Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021625;
	b=0Himw7L/5054Kv+BT/c4adhIJUZZ+0hq1oeMPHrSle56AFi49HrjEmvsM7bg6xAXjvT5
	 Vz2E98URRqrWcS71cu6umY8j5PVgeJXFxt0tHJW566SWRmpwKwoDsrRkUojF/LnVjyDEH
	 sSi81zvg2B0veLT/Rr/RUCHFhmW/CRX5WAlWb2L5oFTZiK6+aY2U1WL33ggqbIx+cWM0x
	 HnOVx2wnL448I8b8VmtfN5vp+tA/mWCEdjDSSvG0BcAK/f+kFwH9xlaFTFIYq+eBmUfAC
	 xTEg3w7rqD0MVwrZtFEwT6yj8QyECoAo0gVQPx/RpocHno3nYQB5YOAgZoDcjTUVkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BT0f3O3Iya8tFLMDXHMffg4cy7b54bt73Qjsj1KtwYM=;
	b=RpYKp0YvMNdZniDIKGye0AQ2HzxwehyBJONMGfyuqYeqgQqHRFJgUBgrL4OJJqytXhgU
	 M15lbJrbZE8a73BmkyE9aqElBzrtk5zExBsTE/SeUkwq/gei76d6wzArmpNQR/wyr6pfV
	 v06zFF9ZZPai5yWENC77CfHTP0KkBHIdS23ZCiCgLOvkK/QgNen4yOvdvFkXS8nj9NQt2
	 q4rrm16vYvPexVhAA7zidVXPJenz7ye83ruHLOYwYfX/x9HJMKx6szLeXdPunx66eskhZ
	 AbIlV8Yzj45GqrhQ8mjlIeg8luFQ/oKJJAN4lXRJV1v+Xe//0e/VTQ32YEmml0lBlbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mker/zux";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029E2606A31A
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mker/zux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F951F000D9;
	Wed, 23 Dec 2026 10:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021624;
	bh=BT0f3O3Iya8tFLMDXHMffg4cy7b54bt73Qjsj1KtwYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mker/zuxBvke9yYVDrLXA3Ue1h0W7qcvdHdgeg2lGBqLAzOId+rqFhk4pNOZG4xoD
	 C1dADZE5Tahd+OpPF0JcovRKQ8vlfTKHeJMejswTigFVIXaF/bGD+Io9cvlTEYw/p5
	 h1F4OlcEIjF/6GSH5pilK3cmRYknEiUaG7Q9Ss+09sgS+35tOCBlgxNdgLtsR2J7gC
	 Iba0hJSGhE5LIqjbjenx0ermuHzzsZCOE/B1Adupg3YfJprn74BAxifp190o/HFKE/
	 vtqkquBw3DGOC4euJslPjEn65rgCpGOppGCe4Md/btc0Wmora048EEVqHUK+3Wp1+t
	 3O6PHzYr6GojA==
Message-ID: <sashiko-outbox-285920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] md/raid10: fix lost write for write IO that
 waits for blocked rdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-10-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-10-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:27:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid10: unsplit bio straddling paused reshape loses writes
  on retry
- [Medium] md/raid10: redundant superblock writes on
  raid10_write_request() retry
- [Low] md/raid10: redundant wait_barrier()/allow_barrier() round-trip
  on blocked retry
--

commit 87b90ba24e9a5d045b430a3b8b611f5654c6410a
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix lost write for write IO that waits for blocked rdev

This commit changes wait_blocked_dev() to return true for write requests
after waiting on a blocked rdev, and updates raid10_write_request() to
release the barrier and retry from the beginning so the layout and
cluster resync range are re-evaluated.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 2e7637c32f5bc..322cd79ddde15 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -1327,8 +1333,19 @@ static void wait_blocked_dev(struct mddev *mddev, =
struct r10bio *r10_bio)
>  			__func__, blocked_rdev->raid_disk);
>  		md_wait_for_blocked_rdev(blocked_rdev, mddev);
>  		wait_barrier(conf);
> +		waited =3D true;
> +		/*
> +		 * The layout of the bio can be changed by a reshape while
> +		 * waiting, go back to the caller to recalculate the layout,
> +		 * instead of retrying with a stale layout. Discards don't
> +		 * have a layout, and the caller doesn't recalculate it.
> +		 */
> +		if (r10_bio->sectors)
> +			return true;
>  		goto retry_wait;
>  	}
> +
> +	return waited;
>  }

[Severity: Low]
Does wait_blocked_dev() need to call wait_barrier(conf) before returning
true when r10_bio->sectors is non-zero?

raid10_write_request() immediately drops the barrier with
allow_barrier(conf) and jumps to retry, where regular_request_wait()
acquires it again.  Under an active reshape or resync, this extra
wait_barrier() sleeps and bumps conf->nr_waiting, stalling raise_barrier().

Returning true before wait_barrier(conf) for non-discard writes and
dropping allow_barrier(conf) in the retry branch avoids the round-trip.

[ ... ]

> @@ -1340,6 +1357,7 @@ static bool raid10_write_request(struct mddev *mdde=
v, struct bio *bio,
>  	int max_sectors;
>  	bool atomic =3D bio->bi_opf & REQ_ATOMIC;
> =20
> +retry:
>  	if ((mddev_is_clustered(mddev) &&
>  	     mddev->cluster_ops->area_resyncing(mddev, WRITE,
>  						bio->bi_iter.bi_sector,

[Severity: Medium]
Can jumping to retry trigger redundant synchronous superblock writes on
every iteration when a reshape is frozen?

When a reshape is frozen at a non-chunk-aligned offset (reshape_request()
steps by at most RESYNC_SECTORS, 128 sectors), MD_RECOVERY_RESHAPE is
cleared, so a write bio straddling conf->reshape_progress is neither split
nor held by regular_request_wait().

The reshape checkpoint below retry checks conf->reshape_progress !=3D
MaxSector without checking conf->reshape_safe !=3D conf->reshape_progress.
For a straddling bio, the range check stays true even after
conf->reshape_safe equals conf->reshape_progress.

Each retry from wait_blocked_dev() (such as every 5-second timeout in
md_wait_for_blocked_rdev() while Blocked remains set) then triggers
another synchronous superblock write and stalls on mddev->sb_wait.

[ ... ]

> @@ -1393,7 +1411,18 @@ static bool raid10_write_request(struct mddev *mdd=
ev, struct bio *bio,
>  	r10_bio->read_slot =3D -1; /* make sure repl_bio gets freed */
>  	raid10_find_phys(conf, r10_bio);
> =20
> -	wait_blocked_dev(mddev, r10_bio);
> +	if (wait_blocked_dev(mddev, r10_bio)) {
> +		/*
> +		 * The barrier was released while waiting for the blocked
> +		 * rdev, reshape can pass this bio, and another node of the
> +		 * cluster might start resyncing the range of this bio.
> +		 * Retry from the beginning, so that the layout is
> +		 * calculated again, and the resyncing range is checked
> +		 * again.
> +		 */
> +		allow_barrier(conf);
> +		goto retry;
> +	}
> =20
>  	max_sectors =3D r10_bio->sectors;

[Severity: High]
Will retrying inside raid10_write_request() still lose writes if a
concurrent reshape pauses partway through the bio?

Suppose a 512-sector write bio [0, 512) on a 512 KiB chunk array enters
raid10_make_request() with conf->reshape_progress at 0, so it is not split,
and sleeps in wait_blocked_dev().  While waiting, reshape advances to 128
and is paused, clearing MD_RECOVERY_RESHAPE.

On wakeup, goto retry skips bio splitting in raid10_make_request(), and
regular_request_wait() does not wait because MD_RECOVERY_RESHAPE is clear.
raid10_find_phys() then picks the layout solely from r10bio->sector,
clearing R10BIO_Previous and writing all of [0, 512) to new_data_offset.

Sectors [128, 512) are still live at data_offset, so reads while paused
return stale data and resuming reshape overwrites [128, 512) at
new_data_offset with stale data from data_offset, silently losing the
writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D9
