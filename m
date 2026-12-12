Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078125;
	b=BQ9Cs1+98OCkKVxqUCcuUtMK+C0SY0NWa/TMgFuLHE2mSEE4wHmxEUyBsuxqQYDZQx+P
	 Jpnf7GMZEo/Fe9cE/d3f0DwTohHDVUDsaHRzwjZ25PthCiLpHfbGneRJBzYP89HYVp9qX
	 Md7G5T6RWKLoO/x6N0TIFfVlR2Tz+Le4eVVCDvcWsuvyIdCiZ4M6ckxU0RMtmup9XTJYd
	 jq2HdlZ2tVUYdZ3R4i11JacbOHMjEPrpCmaUW74cLZgZVp1+fUgADldohp82c/4ds6v3u
	 gmE0AXeH/rP04n8HHn6GJipeTilw8nD2LDZmUYfG5zNOQZoBanmFRW5hnKrm/8QPTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vX80YBaYqYR4GwV65MfXAc2/UroaR56MyrwAW3yYpjQ=;
	b=gB5RFDYx31+WwsXuZBtZig4/7UswD5ZkgTbRLGw+3k6geFj5v+IT4Yu+09XaJIl6FXze
	 TAqYmR1cVGhEjgjZ99SQyhh0N1xyl9NqD/YoPRTnAIP6vbhTVUEqHlsdoXdjbVDWJMY5s
	 4jCj+0ZBpU1pZ97o9vboyhlP34lhIN+gf5KwwYCYTy7WuMmMsH8Ikuv0Ng72Pp0hiXpsQ
	 J4jeupVmHM/+tw1NpOqdL6nERX0vcDnAhSPXthoBQ9y80RhVfEXXwNaCkpr9G7hYkGjxc
	 YypCINthhe/LX2LjUM8esoRmyoEZh5zL+udquX7o4MvVua+PrxSJSFujYBhubQlR5kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTyiMBbY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE94606A31A
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 12:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTyiMBbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0563D1F01565;
	Sat, 12 Dec 2026 12:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078125;
	bh=vX80YBaYqYR4GwV65MfXAc2/UroaR56MyrwAW3yYpjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTyiMBbYriDBy8s6F5nc2vqESTf0AT8HTuOq3f6OAfGBoRL5nAj2SBeDaRQ07Wdv/
	 6n5CVVoCo+DVcfmUIRUcaNv0eRqzUStPEC+H1IJQUrbHbJt7fwEiWSgGjJD0Drkac1
	 5KVbJz4uk5txEZ/Z4rE740RjUyDzvcQRiB762W/IN+VeFNnsMclYD/RNoCH7tCCd1N
	 kHp02zDQ+Bw7aJwUzb0p3k7Vl2DZFB1UOd1UsYTayoSd81F6rZg7k19QqwnmKOeJ2D
	 cKQRTOEBjXcqZ+8HTf0w9fT+DHooGIbsGN2gWmVP0V9cc+u9SR6Q5905swLFMB93TH
	 2ck/TQkTxRKnw==
Message-ID: <sashiko-outbox-265528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] md/raid0: validate device count before
 allocating devlist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Luohan" <ylh440104@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179707758622.2374.10667347180266152145@gmail.com>
References: <179707758622.2374.10667347180266152145@gmail.com>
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
Date: Sat, 12 Dec 2026 12:22:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid0: dropped upstream author and Signed-off-by chain in
  stable backport
- [Medium] md/raid0: missing 078d1d8e688d prerequisite leaves kzalloc()
  > MAX_PAGE_ORDER
- [Low] md/raid0: omitted hunk leaves dead duplicate check in
  create_strip_zones()
--

commit 1db486f50700ef7bfc0bf8fd7c6deee84aecaa13
Author: Yang Luohan <ylh440104@gmail.com>

> md/raid0: validate device count before allocating devlist
>
> commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.
>
> create_strip_zones() allocates conf->devlist based on mddev->raid_disks
> before verifying that the number of devices matches raid_disks.
>
> A user with CAP_SYS_ADMIN can set raid_disks to a large value through
> SET_ARRAY_INFO and then start the array.  The size passed to kzalloc()
> becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *), which can
> require an allocation order above MAX_PAGE_ORDER.  __alloc_pages_noprof()
> then warns and returns NULL, and kernels built with panic_on_warn=3D1 pan=
ic.
>
> Move the existing device count validation before the allocations so that
> such configurations are rejected with -EINVAL.
>
> Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and de=
vlist allocations")
> Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>

[Severity: High]
This stable backport of commit cf5963d6781d ("md/raid0: validate device
count before allocating devlist") replaces the upstream Author and drops
both upstream Signed-off-by trailers.

A backport must preserve the original Author and the upstream Signed-off-by
trailers (Chandradhar Kumar and Yu Kuai), with the backporter's
Signed-off-by appended at the end.  The commit message was also rewritten
without documenting any backport-specific changes.

> diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
> index efff5c4629c19..8f0959634f331 100644
> --- a/drivers/md/raid0.c
> +++ b/drivers/md/raid0.c

[ ... ]

> @@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, s=
truct r0conf **private_conf)
>  	}
> =20
>  	err =3D -ENOMEM;
> +
> +	if (cnt !=3D mddev->raid_disks) {
> +		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
> +			mdname(mddev), cnt, mddev->raid_disks);
> +		err =3D -EINVAL;
> +		goto abort;
> +	}

[Severity: Low]
Was the third hunk of commit cf5963d6781d ("md/raid0: validate device count
before allocating devlist") dropped by mistake?

Upstream removes the original cnt !=3D mddev->raid_disks check after the
second rdev_for_each() loop in create_strip_zones().  Both loops walk the
same mddev->disks list under mddev->reconfig_mutex, so keeping that check
leaves unreachable dead code and contradicts the commit message.

> +
>  	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
>  				   sizeof(struct strip_zone),
>  				   GFP_KERNEL);

[Severity: Medium]
Can conf->devlist still trigger the MAX_PAGE_ORDER warning without
prerequisite commit 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for
strip_zone and devlist allocations")?

That commit is absent from this tree despite the Fixes: tag, so
create_strip_zones() still allocates conf->devlist with contiguous
kzalloc(..., GFP_KERNEL) instead of kvzalloc().

Because super_1_validate() allows up to 1920 disks, a valid array with 725
distinct-sized disks exceeds MAX_PAGE_ORDER on 64-bit x86, hitting
WARN_ON_ONCE_GFP() in __alloc_pages_noprof() and failing with -ENOMEM.
Backporting that commit first avoids this and fixes the broken Fixes: tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707758622.2374.1=
0667347180266152145@gmail.com?part=3D1
