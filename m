Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328770;
	b=OHZWSfCVP5+rm+A+xgtr4DuCy2aYFz58rL+xEgD4u55VRULA58tEjejcng5O1QyNdOND
	 U9UfK6h8L9tX5C+1far0h/MvWFey5oxaIMFWk85xJRaMa/2ChsP9LpSwIJTmTdgM0xqkQ
	 P/WzqOGAelk3yJtKG6tPHEU1SIQxEnN7yZlD6p99PXc7+YZ27n3Jz3H4D5nDdMsY9+epN
	 BX8l7fKMLh6VRNiI674OvLIiSffPA5KvDQjCC1uHc/mKRtgihF8hTwi9XE2B/giP1yKcz
	 ZaxS6XGoYQJHD7oG4Qq7+VdWkYFidKOu6d5hzipZGTB411w5p9I72UFDi8Z5aVhmIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3aWNPzRuUCElAeERA6dPXTB8MWt+03tJ3/mF9MMAFq0=;
	b=Dxk8UCPkbN3B7PzpCyPyJ3BD+HzM8RCFRrIYCTl4PN9NwC/77ck+b+i8J+9xTuTuALXw
	 0NnUZeBko76RmgjSYPur36tqjlk1EJB8C0+WKOXs2l5OyzZbfEa5wyDH5tPRcD2rFxfjg
	 g7mV1w4bBWW5nhF3azWjGWG7AgvjzHnE1KQTuREzbNw2jrqGC2TMv6ewYCqxfmUGqKHdI
	 qNeQWIUg9m2D4Hq41qjlI8Sh67UDSZUgGPDE4wBrpz8IMME+iHI/45Z3abcAPGEkCEKIz
	 Of8os2Y8KjxakwPYxjD3197lyWiqEIvC1p/Pu4R97QyLFrjRbo9xwuA5L4F44VPRl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibm2rSa0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D739606A33C;
	Tue, 15 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibm2rSa0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585701F00936;
	Tue, 15 Dec 2026 09:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328769;
	bh=3aWNPzRuUCElAeERA6dPXTB8MWt+03tJ3/mF9MMAFq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ibm2rSa0UREp2x6Mutg+X6/vncoPs6UrDo3PUqzP/3MkOAoi49gUlBkr2qRFq+NEB
	 0xKGvDZhXIwDMgDuL974oDsPVe4i5zzbupA6/XupS8Yiw/J247VQJ/As6YWYrXqZVE
	 hnKb+idrpeO41yhWJ2rR4DiaD4A6et6R0Vg9Nhh8XOQ5L6sT6hUFOiUUNft0JeEGyK
	 1Gxbb2vt4fZCbUZ0HE4ZOpY9nt/JqcZsgO4zy2LxptaA0CjoRDtzSqEpzuC1n49X6B
	 ATcPjyNN3YZG9DomTR7s5NiC8k6B41IauPyddihP6Yl0R1N4mmVSix0BOJQAbIqX+b
	 /i49KNSEwiRFg==
Message-ID: <sashiko-outbox-270341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 10/17] md/dm-raid: don't call
 md_reap_sync_thread() directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 09:59:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dm-raid: frozen and idle messages fall through in
  raid_message()
--

commit 91aec469aa5bdd35e64c5493b5af381139ba97d7
Author: Yu Kuai <yukuai3@huawei.com>

md/dm-raid: don't call md_reap_sync_thread() directly

This commit updates raid_message() to stop the sync thread via
md_frozen_sync_thread() and md_idle_sync_thread() under mddev_lock()
instead of calling md_reap_sync_thread() directly.

Link: https://lore.kernel.org/r/20240305072306.2562024-7-yukuai1@huaweiclou=
d.com

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index f228b46791380..6b383308bf4ce 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c

[ ... ]

> @@ -3727,17 +3728,24 @@ static int raid_message(struct dm_target *ti, uns=
igned int argc, char **argv,
>  	if (test_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags))
>  		return -EBUSY;
> =20
> -	if (!strcasecmp(argv[0], "frozen"))
> -		set_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> -	else
> -		clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> +	if (!strcasecmp(argv[0], "frozen")) {
> +		ret =3D mddev_lock(mddev);
> +		if (ret)
> +			return ret;
> =20
> -	if (!strcasecmp(argv[0], "idle") || !strcasecmp(argv[0], "frozen")) {
> -		if (mddev->sync_thread) {
> -			set_bit(MD_RECOVERY_INTR, &mddev->recovery);
> -			md_reap_sync_thread(mddev);
> -		}
> -	} else if (decipher_sync_action(mddev, mddev->recovery) !=3D st_idle)
> +		md_frozen_sync_thread(mddev);
> +		mddev_unlock(mddev);
> +	} else if (!strcasecmp(argv[0], "idle")) {
> +		ret =3D mddev_lock(mddev);
> +		if (ret)
> +			return ret;
> +
> +		md_idle_sync_thread(mddev);
> +		mddev_unlock(mddev);
> +	}
> +
> +	clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
> +	if (decipher_sync_action(mddev, mddev->recovery) !=3D st_idle)
>  		return -EBUSY;
>  	else if (!strcasecmp(argv[0], "resync"))
>  		; /* MD_RECOVERY_NEEDED set below */

[Severity: High]
Do the "frozen" and "idle" branches fall through into
clear_bit(MD_RECOVERY_FROZEN, ...) and the remaining action checks?

Neither branch returns or chains into an else block.  For "frozen",
fallthrough clears MD_RECOVERY_FROZEN right after md_frozen_sync_thread()
set it, undoing the freeze.  Both "frozen" and "idle" then return -EBUSY
or -EINVAL instead of succeeding.

This backport series appears to be missing the upstream follow-up fix for
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D10
