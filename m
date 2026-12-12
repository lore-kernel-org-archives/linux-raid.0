Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=0IXthEh9XrRck/R6YUnVahdiXj/fgfwhw1pK3Lme7qGg8JhWwRPcMq4xq7CKOYIBrFbg
	 /EU7+amuoGwWQQV0gshswQU5pnbNkwUjKHv/y1zEVDH181QgOtJ0XvC/r4YYanQ/4l3YB
	 FXzNzzYQDcirA5nBDoIYOUt7GcDJk457qOG/IWhjg5B/RKX0kXJcSATTaS+vWIecyXRtw
	 JUhk/NwuXlOEfLQD88gTaMgdN2UT1FIjuZx9Qb5btSFj5G6lD0rQi4UJoX3EkFJA1VE95
	 L6ptIamUhlHhnnVTQ4kbXkP33r+SKAtadcaxJO9TKOiYFm4GLmzpiddl40czCyvowpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XpB9Mf0cuLka0Bukal91oTecV9CgMCtLZGRRa/q+j24=;
	b=BAyE90kQgXE0D5jqyi318ieIEECTyI9fIikP2tK3wBUlh8x50prSX9OcISekFfBq2x5Y
	 AY+GYgDASxxJjpDZeTUY5hkK5wNJz3tNNa2DWTRhQUuG+BaCsFDTbX7dsdEQkbE2/28QD
	 TRfvlZkEHc7aguW5/yKp/mImysi4RgjnS+355UFho9PQBZrBd6bFV4SVBKqKbfVty8k7I
	 EIp1e4zRuCDJRoe/mW5KDD97HW6H0bMROnFef0vPDE0Se4cfgbkx6iQrb/p2HioDtwcCG
	 ZQFiu+gGOww27G8IZNWIBwg1YTEJatWSuG7c98fsrGRWxzOmsef2yVxYofYJdg2kZ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE2294TX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6DF606A33E
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE2294TX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1309F1F01562;
	Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081553;
	bh=XpB9Mf0cuLka0Bukal91oTecV9CgMCtLZGRRa/q+j24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jE2294TX3caMFUTW9exIN0ohYd8Mb7v2tFZN5wD9FZghvDfuHs26/D6wpdwu5CwkL
	 4oMrfY0f4/9JoSaasLheBca3eCnNg9A36Z9eyoXSyGcktP7b35pVBX3O6AfXg3k/Iz
	 6zokkOoQ43hWah4bRssVeHJ0iyAl896bZmiZO2hzp3wHxvB3g+km+xzwMswsu/H0j9
	 PrF7lt4haUqI62548ULo/YWzmhmZp1ZqBktnMs+IlYt+E1xEPTf2Vh8FS+PE8on+JU
	 YAE/vTNltyHVWeHHgY0Rol9pEsRMWgIotvL6w1+Xvu3j+bHINgdds3SPtXnFvBTAXT
	 jhNejjz2qgmrg==
Message-ID: <sashiko-outbox-265583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6.12.y] md/raid0: validate device count before
 allocating devlist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Luohan" <ylh440104@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179708094104.2275.2948091088987310039@gmail.com>
References: <179708094104.2275.2948091088987310039@gmail.com>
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
Date: Sat, 12 Dec 2026 13:19:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md/raid0: broken Signed-off-by chain and overwritten upstream
  Author
- [Low] md/raid0: Fixes trailer cites absent self-folded commit
  078d1d8e688d
--

commit 5ff3c5f8db5ae93889ad81774978d1031f96b593
Author: Yang Luohan <ylh440104@gmail.com>

> md/raid0: validate device count before allocating devlist
>
> commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.
> Also folds in prerequisite commit 078d1d8e688d ("md/raid0: use
> kvzalloc/kvfree for strip_zone and devlist allocations"), which is not
> present in 6.12.
>
> create_strip_zones() allocates conf->devlist based on mddev->raid_disks
> before verifying that the number of devices matches raid_disks.
>
> A user with CAP_SYS_ADMIN can set raid_disks to a large value through
> SET_ARRAY_INFO and then start the array.  The size passed to the
> allocator becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *),
> which can require an allocation order above MAX_PAGE_ORDER.
> __alloc_pages_noprof() then warns and returns NULL, and kernels built
> with panic_on_warn=3D1 panic.
>
> Move the existing device count validation before the allocations so that
> such configurations are rejected with -EINVAL, and use the vmalloc
> backed allocators so that large but valid configurations do not trip the
> same warning.
>
> Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and de=
vlist allocations")

[Severity: Low]
Should this Fixes tag cite 078d1d8e688d ("md/raid0: use kvzalloc/kvfree
for strip_zone and devlist allocations") when that commit is absent from
6.12 and folded into this same commit?

That commit also did not introduce the pre-validation allocation warning
described above; it converted the allocations to kvzalloc to avoid it.
Backporting the two commits separately avoids this contradiction, or if
kept as one commit, the Fixes tag should not cite the self-folded commit.

> Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
> Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
> Signed-off-by: Yu Kuai <yukuai3@huawei.com>
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>

[Severity: High]
Does this break the sign-off chain and drop upstream attribution?

Yu Kuai's Signed-off-by was altered to yukuai3@huawei.com.  Upstream
cf5963d6781d ("md/raid0: validate device count before allocating devlist")
uses yukuai@fygo.io and 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for
strip_zone and devlist allocations") uses yukuai@fnnas.com.

The folded conversion from 078d1d8e688d ("md/raid0: use kvzalloc/kvfree
for strip_zone and devlist allocations") omits Signed-off-by: Gregory
Price <gourry@gourry.net>.  The Author header also stays Yang Luohan
<ylh440104@gmail.com> instead of preserving the upstream author.

Backporting the two commits separately would preserve each upstream Author
and unmodified Signed-off-by chain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179708094104.2275.2=
948091088987310039@gmail.com?part=3D1
