Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773466;
	b=O2PvLgBOI7LWz4xxwZv/NvwQJ9Y9q92cNb634gYHFpBfeJYYc2dVg3cmRaeHVHVVX3vh
	 Fl/aDJxFyoxN7HJveiHy+ycSzWvmJreHhto9LGj8Z/0cTjRy3+EGquViq1y5vNOs80niT
	 RU1HGYZXwo3G90TPvG+MgpicnW9rQ8+RA98jrb5hhbdcAr/7zkjBdhExK6mAodog8F6BV
	 3c7pHQ2Udb3dQabxOYyxuVc9swmGRPpdm0w0ip9MlJFoqxYJWQIVsCvvRATx9mQD8vNd4
	 c4cSSa5ykaXLm2NoTv7adkR6lx3reRihyjJB2EoC8tvsHeHQRv1ax4AnM0Gv2mim3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8gJaySwsCNpq0dUXlGHpnijDvf++J6n/WQPHezCgink=;
	b=b9riIrQ0XlOS/hAKxzyY6Xk6Hy1z8aNeo4ARjMueL0oJDwMSxHrlc70tcXCUk8ID3gYE
	 fF/X4U1nbKI/xZ6B9J96CslpaXEjCz/2wv0TYGkE3/M1PIneWebez6UYCu65Ud8dOVzmd
	 4PCKvi550BpCZ6BFEJpdgTafa314rXh2cPQVy5LeQH09Z+5VMVNE9p5ZBxpXBIfCc90+5
	 LBhBa63VYFzqex8XZZMec2y39k9UWzewV6TeU9MIR5aamtXKCLUI9KUOBV4cf6FIB3ccG
	 XsLND7sJsqJt2ylR9Sku8uBisqOOV5MaHm9m0U5jC/pZQwSVVS6ap49fc3eBHILibEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiLK1hah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F30606A333
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 13:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiLK1hah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31AD11F000D9;
	Sun, 20 Dec 2026 13:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773466;
	bh=8gJaySwsCNpq0dUXlGHpnijDvf++J6n/WQPHezCgink=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NiLK1hahxNuqVu2E5CzLuShcvj6SXFAie1RZeIZBnhQvRy1981nQc3jSOE1QBsCjQ
	 5x+WZmVUpf2+kA9gpjLH7Hy7myYYBbiEfvAVK3cuvg3pvJ96Sb56Tsmy/8MtKW4PDn
	 y1tpQEjbJSRpd0w6yghTwXhcgX3H3Mw9Ez0Ngq9LtNfzkQ+Qj9YWcNNV7+HeeRt1LA
	 Xq4tCTFhSaEoJNdwNq1xNwSEDkzJH5Xi2Pg+3Pwx85dnKblLrD9Rl2+z2yqUuVGXRS
	 WfE64NVgOCgmpNifm+V2xKyCWaBXpviPkplmYk1E8dQhgag7n/wds1luCH8OAc6lPY
	 2J7XzLKlrU/dg==
Message-ID: <sashiko-outbox-280373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md/md-bitmap: keep dirty bits when starting a
 degraded array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykola Marzhan" <mykola@meshstor.io>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261220100000.612907-1-mykola@meshstor.io>
References: <20261220100000.612907-1-mykola@meshstor.io>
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
Date: Sun, 20 Dec 2026 13:31:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] md/md-bitmap: bitmap_load() drops dirty bits on degraded
  dm-raid arrays
- [High] md/md-bitmap: bitmap_load() drops dirty bits on
  non-persistent/external arrays
- [Medium] md/md-bitmap: !mddev->events check in bitmap_load() breaks
  new 0.90 arrays
- [Low] md/md-bitmap: commit message misstates new-array events and 0.90
  behavior
--

commit b9655cba0e02def3109713771dd832e5c38809be
Author: Mykola Marzhan <mykola@meshstor.io>

md/md-bitmap: keep dirty bits when starting a degraded array

This commit restricts when bitmap_load() clears dirty bits below
resync_offset on a degraded array, limiting it to cases where
mddev->events is 0 or MD_NOT_READY is not set.

> The events_cleared check was added for a new or out-of-date bitmap,
> whose bits are all set. It is right only for a new bitmap, whose bits
> say nothing about a missing device. So use it only if the array is new
> (events is 0), or if the bitmap is added to a running array
> (MD_NOT_READY is not set).

[Severity: Low]
Is this description accurate for all metadata types and callers?  New 0.90
metadata arrays start with events equal to 1 (as noted below the tear-off
line, which will be dropped when applied), dm-raid initializes new arrays
with events 1 and never sets MD_NOT_READY, and non-persistent or
external-metadata arrays keep events at 0 permanently.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4ba934de186cc..12ae746412729 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -2237,10 +2237,15 @@ static int bitmap_load(struct mddev *mddev)
>  	}
>  	bitmap_close_sync(mddev);
> =20
> -	if (mddev->degraded =3D=3D 0
> -	    || bitmap->events_cleared =3D=3D mddev->events)
> -		/* no need to keep dirty bits to optimise a
> -		 * re-add of a missing device */
> +	/*
> +	 * Dirty bits tell where a missing device is out of date, keep them
> +	 * for its re-add. Except if the bitmap is new: the array is new, or
> +	 * the bitmap is being added to a running array (not MD_NOT_READY).
> +	 * Then all bits are set and tell nothing.
> +	 */
> +	if (mddev->degraded =3D=3D 0 ||
> +	    (bitmap->events_cleared =3D=3D mddev->events &&
> +	     (!mddev->events || !test_bit(MD_NOT_READY, &mddev->flags))))
>  		start =3D mddev->resync_offset;
> =20
>  	mutex_lock(&mddev->bitmap_info.mutex);

[Severity: High]
Does checking MD_NOT_READY still drop dirty bits on degraded dm-raid arrays?

MD_NOT_READY is only set in do_md_run().  dm-raid starts the array via
raid_ctr() -> md_run() and loads the bitmap in raid_preresume() ->
__load_dirty_region_bitmap() -> bitmap_ops->load(), so MD_NOT_READY is never
set on rs->md.flags.

After power loss during writes, a degraded dm-raid raid1 or raid10 array
still sets start to MaxSector and drops all dirty bits.  When the missing
leg returns via attempt_restore_of_faulty_devices() or super_validate(),
incremental recovery skips those regions and leaves mirrors out of sync.

Recording explicit new-bitmap or startup state rather than testing
MD_NOT_READY would cover all bitmap_ops->load() callers.

[Severity: High]
Can !mddev->events also drop dirty bits on non-persistent and
external-metadata arrays?

When mddev->persistent is 0 (including external-metadata arrays set up by
metadata_store()), md_update_sb() returns early before incrementing
mddev->events, so mddev->events and bitmap->events_cleared stay 0
permanently.

After power loss during writes, restarting such a degraded raid1 or raid10
array satisfies !mddev->events even with MD_NOT_READY set and drops all
dirty bits.  Re-adding the missing device via md_add_new_disk() or
slot_store() preserves saved_raid_disk and leaves the mirrors divergent.

[Severity: Medium]
As reported by yu kuai on v1 [1], does requiring !mddev->events while
MD_NOT_READY is set regress newly created 0.90 metadata arrays?

When userspace creates a 0.90 array with a bitmap, super_90_validate() loads
mddev->events as 1 and md_bitmap_read_sb() sets bitmap->events_cleared to 1
while do_md_run() holds MD_NOT_READY set.  The new condition is false, so
start stays 0 and md_bitmap_init_from_disk() sets NEEDED_MASK on every chun=
k.

Because bitmap_daemon_work() cannot clear counters with NEEDED_MASK set,
those bits remain permanently stuck even after the array becomes healthy,
such as after shrinking a degraded raid1 via raid1_reshape() or on unvisited
healthy-mirror chunks after raid10_sync_request() recovery.

On multi-redundant degraded arrays, re-adding a transiently lost disk also
falls back to a full rebuild instead of incremental bitmap recovery.

[1] https://lore.kernel.org/r/e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220100000.6129=
07-1-mykola@meshstor.io?part=3D1
