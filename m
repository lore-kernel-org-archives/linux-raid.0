Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936565;
	b=H28I5xraj0QAMI6kA19aMRb0Lv7WtRuFe5jOoTWHv/DfjU7wbvpKrndyp7WoWqnsgTke
	 1VNyFr70S2QLvePuqq8/VtEXgJTJPQOzHjKI0oD58mepcMFjWTw70GeSWvpiF47JaUfrG
	 wRyjKExpuAlY6S/59RWLfCBATBg4YUUbCoaBSzWE3phyyE1b7AtfTS6AQybYw8TqHacDQ
	 1eI88C4EtvM2AxI5yDfglm6BM5i/sBStlvmkFcjAgy7JHHDZSpOqlYxqx6qFGFs6w5kZY
	 xIEbBkl9Dxi+/NWtOplLF2IIMstcbQi0RimediuSvOIVvUI3dl5SlVzCu5VCpmPZPmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936565;
	h=DMARC-Filter:DKIM-Signature:From:Content-Type:User-Agent:In-Reply-To:
	 Date:References:Received:X-Original-From:Subject:Message-Id:
	 Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding:Reply-To:To:
	 Cc;
	bh=txTAP+EH3ujtErOZhJMTSr2378wdXF5k7yrAl2NqN/Q=;
	b=GNcx3I++gsqjSowzt1Eg6m3ivHHqJt/a2FRwaFh4lQ+aNynmkj5OSQ9kkzVvpUn9eF8O
	 JdJCXH6FQQPguoC2ZYnIiId0EiilP/5bZss7trnUJIvHNw/iko4VaIatb0lWXT+y+O8hV
	 Rp5BGHj41QpTScskr0OIwbtEXms5c1DqbVHqb18nEineVs8GutJ+Y9gI/+YNxsi044IMA
	 UZH8qIPxLdlfLxaVriOoFTkOSUyGgCTt2koa+Ne/HaBuaNv77Jp2f0nHPbThBWeuKoZb8
	 d8dJtXrCAZ5DXB/Ka+GFyEI+YPckLWt8qLc0eM9rRQIYFky61xPcDMQC0dUb2pqXNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gGDzKbUX;
	arc=none smtp.remote-ip=209.127.231.60
Received: from va-2-60.ptr.blmpb.com (va-2-60.ptr.blmpb.com [209.127.231.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03861606A326
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 07:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03861606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=gGDzKbUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795936560;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=txTAP+EH3ujtErOZhJMTSr2378wdXF5k7yrAl2NqN/Q=;
 b=gGDzKbUX2K8NqvHYrCEYUrLkNGYNTBgF6/b6VGTgDcYSHVX3wj2+ka9iK8T5iMvJ6cWoMx
 h3qWdTnDfvVnax5A5dgsQh9qIZGxqZ+tSqPFCXHojmBu/B7fzuuo9B+H2pR4xn/E9ZWfSs
 9mfcfdr4xEAyhtCzXAWz/hXnWlkicdY2Z/YrHM1Lu4tkxFmXarb1HiAr3q7BTFYNTpXOqp
 I+7lHNZRrXuOddHm4nNdclsIH3MFAIrWokQdUQRzGusJoBJ4uvOVk5UbquSWRX4pxSlC5+
 UH3eNiw0mn6/K4eAeoPEoN4e2/WpzY/6sOTd/UyULnBGlVlhzpsNImBpQZ4s2w==
From: "yu kuai" <yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261120111757.4705-2-nenkov2004@gmail.com>
Date: Sun, 29 Nov 2026 15:15:54 +0800
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com> <20261120111757.4705-2-nenkov2004@gmail.com>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 07:15:58 +0000
X-Original-From: yu kuai <yukuai@fygo.io>
Subject: Re: [PATCH v2 1/2] dm raid: Clear MD_RECOVERY_WAIT on reshape setup failure
Message-Id: <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0bd12f+993fa9+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
To: <nenkov2004@gmail.com>, <linux-raid@vger.kernel.org>, <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: <dm-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<magiclinan@didiglobal.com>, <xiao@kernel.org>, <neil@brown.name>, 
	<agk@redhat.com>, <snitzer@kernel.org>, <mpatocka@redhat.com>, 
	<bmarzins@redhat.com>, 
	<syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com>

=E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:

> From: Hristos Nenkov <nenkov2004@gmail.com>
>
> rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
> from running before the table reload. If setup, check_reshape() or
> start_reshape() fails, raid_preresume() logs the error and continues
> without a reshape. There is no reshape-related table reload to wait for.
>
> Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
> reshape setup succeeds.
>
> Suggested-by: Yu Kuai <yukuai@fygo.io>
> Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fygo=
.io
> Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>

With following tag:
Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")

Reviewed-by: Yu Kuai <yukuai@fygo.io>

> ---
>   drivers/md/dm-raid.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index ac019a0f5..e132951f3 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c
> @@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)
>  =20
>   	r =3D rs_setup_reshape(rs);
>   	if (r)
> -		return r;
> +		goto clear_recovery_wait;
>  =20
>   	/*
>   	 * Check any reshape constraints enforced by the personalility
> @@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
>   	r =3D pers->check_reshape(mddev);
>   	if (r) {
>   		rs->ti->error =3D "pers->check_reshape() failed";
> -		return r;
> +		goto clear_recovery_wait;
>   	}
>  =20
>   	/*
> @@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
>   		r =3D pers->start_reshape(mddev);
>   		if (r) {
>   			rs->ti->error =3D "pers->start_reshape() failed";
> -			return r;
> +			goto clear_recovery_wait;
>   		}
>   	}
>  =20
> @@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
>   	rs_update_sbs(rs);
>  =20
>   	return 0;
> +
> +clear_recovery_wait:
> +	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
> +	return r;
>   }
>  =20
>   static int raid_preresume(struct dm_target *ti)

--=20
Thanks,
Kuai
