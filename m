Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893854;
	b=zSRgIwxuYxPcHIg5Wtq+nFkd1/QMeF3IfIsnF48Ovofcf0vfvLQtdgWlL7UJYMJ4gWHS
	 VQxl8XQr+cUQwa0C7G36b3Lg21RfQ7Ma68L541ewgUlgWXL6XdwD3FFChkJVceRDbQDBT
	 fcZ4Si4tCejiALRx2JsijTt4z3sjDnups/LRi1BDkARshGRpWBe1/Q8mfCoErU6jxB4EK
	 61HxwqkQHvSt6fngaW0FgcT97bMC5SLU+nuLwSLgwyteSHzeE2tYSWAUEYmSh3KVqmfmG
	 fZp6BitbuEf8DikHCsRDF+fLVpgiQh9VHmoS3b02B+ypRTwRrim/x1JuRVa55jQ3f1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8ISeo6SgOCcRZgVsnZlPIZT0z3gLzrdXfd3lle50QtI=;
	b=Bxwe2OVi7gwyKQfI9I2fEgfsnlF+r+vC/nu0V4vofNlAliCketAwoYRohsjpko1fYAJ4
	 wyZsf6BjXdncf6hYgBrfrEbksUKOIyO1174BVJHsa2PxN9kWdTY31z5ZoVR5TCLZqiJMJ
	 G7q+M/q8NLXtG2hteEfBNgYUGSen95Bv1cr43SE9BAvkEMmMWhOvBmCoQ3sEAJseiB+oL
	 QwuEAumhzFb5qY0q62fYEhnN60wYZvBontR1hvjJQ8lrX4UVOx0L7Xsvoybu/flbUMGcz
	 wrfBS2oObfhyI+ItHntGKxp11ZqW/FNS8xWMGzLu2MVSDLfEm1HGs1S8k4JKHj5j9eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGZBreO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17D1606A327
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGZBreO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C259E1F0092B;
	Thu, 10 Dec 2026 09:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893854;
	bh=8ISeo6SgOCcRZgVsnZlPIZT0z3gLzrdXfd3lle50QtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hGZBreO6uFmZXOWp4tB1XZW+4NYdTxdroUGyPl7rRhfJjQC9XiCyxd7LVzsD+Nn9E
	 QP1Er7ZnaeXIfHKv2u7cfCjqcqySTZolGIxQDXY73gvuP4D16zeMck/kIOq92Fdp1F
	 XM2BDOWnCokbJv7CR19v/CTS7r3Xhr1HuUu8kVJkkP0Ln1xaYXeEBMaNyLtdlTKGmx
	 MrZvpL0VeDJm88qb2aK9bn57z2jKVQZFNMcpHgun0kA5ksZ6JtID1r+QqPPk6ZMI5f
	 g/2Q87gw6VYZOFPfrN3pWCoYfiFEpdBEThwYofpV8nceU2dzXDFKkLY/OeEe/SMZqJ
	 VsD0AO37ENpaA==
Message-ID: <sashiko-outbox-260633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid1: limit no-write-target skips to one llbitmap
 range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-5-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-5-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:10:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] md/raid1: O(chunks) barrier drain loop on no-write-target
  llbitmap scans
- [Low] md/raid1: missing Fixes trailer for llbitmap interaction bug fix
--

commit 2c056cd76d784b2c2f6d155f0195032c140d3c2f
Author: Yu Kuai <yukuai@fygo.io>

> md/raid1: limit no-write-target skips to one llbitmap range
>
> A RAID1 array can have an in-sync read target without a write target,
> for example when it is configured with one device. raid1_sync_request()
> probes the bitmap at sector_nr, but the no-write-target path then returns
> every sector up to max_sector. This advances md_do_sync() past bitmap
> ranges that were never started.
>
> With llbitmap, the probe starts one NeedSync chunk. Returning the full
> remaining range jumps md_do_sync() to the end, where close_sync finds
> more NeedSync chunks and schedules another resync. A one-device array
> with 16,352 dirty chunks consequently starts and completes resync 16,352
> times after crash recovery.
>
> For llbitmap, use the sync_blocks extent established by the existing
> bitmap probe as the no-I/O skip length instead of deriving it from
> max_sector. Shorten the range only for an earlier bad-block boundary.
> Keep the existing full remaining-range skip for legacy or disabled
> bitmaps and arrays without a bitmap. This lets one md_do_sync()
> invocation process every llbitmap chunk in a single pass.
>
> Signed-off-by: Yu Kuai <yukuai@fygo.io>

[Severity: Low]
This fixes a bug in how raid1_sync_request() interacts with llbitmap.
Should this include:

  Fixes: 5ab829f1971d ("md/md-llbitmap: introduce new lockless bitmap")

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 894efb50c6d58..aaddaa460718b 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c

[ ... ]

> @@ -2913,16 +2914,24 @@ static sector_t raid1_sync_request(struct mddev *=
mddev, sector_t sector_nr,
>  		write_targets +=3D read_targets-1;
> =20
>  	if (write_targets =3D=3D 0 || read_targets =3D=3D 0) {
> -		/* There is nowhere to write, so all non-sync
> -		 * drives must be failed - so we are finished
> +		sector_t blocks =3D max_sector - sector_nr;
> +
> +		/*
> +		 * There is no valid read/write target pair, either because
> +		 * non-sync drives failed or the array has only one data disk.
> +		 * No I/O is needed.
>  		 */
> -		sector_t rv;
> -		if (min_bad > 0)
> -			max_sector =3D sector_nr + min_bad;
> -		rv =3D max_sector - sector_nr;
> +		if (md_bitmap_enabled(mddev, false) &&
> +		    mddev->bitmap_id =3D=3D ID_LLBITMAP) {
> +			blocks =3D sync_blocks;
> +			if (min_bad > 0 && min_bad < blocks)
> +				blocks =3D min_bad;
> +		} else if (min_bad > 0) {
> +			blocks =3D min_bad;
> +		}
>  		*skipped =3D 1;
>  		put_buf(r1_bio);
> -		return rv;
> +		return blocks;
>  	}

[Severity: Medium]
Can unconditionally clamping the skip to sync_blocks turn no-I/O scans into
an O(chunks) barrier-drain loop on degraded arrays or during check/repair?

On a degraded RAID1 array, llbitmap_skip_sync_blocks() returns 0 for written
chunks even though llbitmap_state_machine() never restarts resync when
mddev->degraded is set.  The same happens during a check/repair scrub
(MD_RECOVERY_REQUESTED) on clean chunks.

Because raid1_sync_request() checks write_targets =3D=3D 0 only after
schedule_timeout_uninterruptible(1), cond_end_sync(), and raise_barrier(),
returning one chunk at a time drains the 64 MiB barrier bucket and can sleep
a jiffy on every 64 KiB chunk under concurrent I/O while doing no sync I/O.

Could the per-chunk skip be limited to non-degraded resyncs without
MD_RECOVERY_REQUESTED, or the no-write-target path handled before
raise_barrier()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-5-yukuai@kernel.org?part=3D1
