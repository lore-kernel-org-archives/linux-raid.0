Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078487;
	b=zzvs1BCRw0TpnnraIA3AIv+TGGopla0R5QwNDmZjLcoZNnwNgNVbCKxad2cp6ai3hHaj
	 HrVxPiwNlPmQuyDOMm5eW1JPBg86vEgMH6c0jgSoN+wzmkI0w2A+mB+Zs6ZHzwTWG1vuy
	 7907sHcTDOqnkjvqbqlNjCgqXVdfEBEwV4B8SUP2KMI3OgQy7U69mWlb1Ggo/gwsPTRE7
	 UelqELgbkxJoquFVVv5UI0O1o518pfARbjrkaW9CVBxYzqHL6GSr9jQsZCULZkeNM7o+1
	 Bptsq7xyZIrEfuYsZoDYL8HJHQvSwuwEskuobif4WI+H7vXoZ4u+C5vRw/uFc850wBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t0DCDpEOPDmQ3TFL7h+TYK1Vls4YEpGIvFYss+o70SQ=;
	b=AUiC9KjKrrispSbbg+8qAVmViDlZwkd+5gxZigrkfrohMxLiJDwt0pbaHIgTChcC1mXw
	 qQ7Ta8EvhIjkLS7k6Vn/GjmN8BMC7PfI8pu8xBPIXpYoI32VoIILYYL5eV8iNB3Hr4Vkc
	 kwXXrb4+Tznugi0YfsYgSgERGoJwir9M5iXqpFn6NpQiuPUUKil7QmhfgtcTaqvsdX3R7
	 Cf8JSBVjICkI+szl+/Zc4eWlSMyMFjmZ7//B6Hkvnys3Ez19RcqvYrVScKtfBYi/jgtNJ
	 5KUgHnlXMktwXn7QQ58IkwTZSzuTx1hxb7a24XElW5vDWpZ/Y3NwY5ncuW4u5vgBuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOCgnGGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7247B606A31A
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 12:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOCgnGGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C271F00936;
	Sat, 12 Dec 2026 12:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078487;
	bh=t0DCDpEOPDmQ3TFL7h+TYK1Vls4YEpGIvFYss+o70SQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZOCgnGGoDbSBcsUvYMbi0ci+MlrZ+WTGwr9kq0Ge/VL/YXpWpSzpIHWr4XkoNNBCO
	 tHQqeY+G5xmJLAbIxpY1q2yqzK3hRuDiQsm/3FTr/83ZRngGAUOHNgKHRtutpHd8ni
	 Nqle6hMUFspTe80DygsfBUgbrus45hQ91kWaGPArVAJ7JYWZfgtghJPh3YwbOHCumG
	 5ePQPEK1ST/7A+7K0CW65NrQT59BlgQk9oaQzzD2OXduhVu3w69JLA/SY1sG/YJUaF
	 ukSBuKBrLZfVhQeRXtel+LATHzP6Mn5/hzzz7Ei0imggVayzL1Hq/zmeI3Iza6N6+t
	 PgfYw/a7D3OOw==
Message-ID: <sashiko-outbox-265532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] md/raid0: validate device count before
 allocating devlist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Luohan" <ylh440104@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179707771984.2388.17329123971175292872@gmail.com>
References: <179707771984.2388.17329123971175292872@gmail.com>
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
Date: Sat, 12 Dec 2026 12:28:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid0: backport drops upstream author and Signed-off-by
  trailers
- [Low] md/raid0: backport leaves duplicate dead check in
  create_strip_zones()
- [Low] md/raid0: Fixes trailer cites absent commit 078d1d8e688d
--

commit 1cecd44be755e1628f4c9f4151d30da62e504af0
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

[Severity: Low]
Commit 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and
devlist allocations") is not present in this tree, where create_strip_zones=
()
still uses kcalloc() and kzalloc().  It also did not introduce the bug;
allocating conf->devlist before checking cnt !=3D mddev->raid_disks goes ba=
ck
to 1da177e4c3f4 ("Linux-2.6.12-rc2").

> Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>

[Severity: High]
Should this backport preserve the upstream Author and Signed-off-by chain
from cf5963d6781d ("md/raid0: validate device count before allocating
devlist")?

That commit was authored by Chandradhar Kumar and carries Signed-off-by
trailers from Chandradhar Kumar and Yu Kuai.  Stable backports need to keep
the original Author and upstream Signed-off-by chain ahead of the
backporter's Signed-off-by.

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
> +
>  	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
>  				   sizeof(struct strip_zone),
>  				   GFP_KERNEL);

[Severity: Low]
Did this backport miss deleting the original cnt !=3D mddev->raid_disks che=
ck
after the second rdev_for_each() loop in create_strip_zones()?

Upstream commit cf5963d6781d ("md/raid0: validate device count before
allocating devlist") removed that check when moving it here.  Because both
loops walk the same unchanged mddev->disks list, the second check is now
unreachable dead code and contradicts the commit message's statement that
the existing validation was moved.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707771984.2388.1=
7329123971175292872@gmail.com?part=3D1
