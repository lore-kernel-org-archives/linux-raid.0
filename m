Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011620;
	b=1LxaoHFQIT/lT2ZjXL0Qyhyq7vu27kiKG7tS61uQzE0C1eKm++VnNaAl6aEWh7YF0OXt
	 Hr/6m4VOUrOgke3xWFXKSQoo5u9eSndxAY9YareO2ickrbiHPZw8zwy83+z2ij+VbQx98
	 QSuKTW25HUtvI1W8pLfgpBc5QvFqPyrkwNotrMdkofVZqoDDFm2rIJPTjM5fF8DQ+oORJ
	 xh0XDb+74p38s+biNSpMuJ1rFEkSN5/ra8x49ardaMds2C9TVm32QeS3De/rV3oTPrTut
	 tClkISoXBmPZPHInKK7/VVg77wa4hrIVdgmFukYm2kSX7nZMS0gRnmPzUNJvfOostqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GzuAGpe73asc7s+X4XwZCzR4SvZ1cP1vED6EUzV3X48=;
	b=DyCMOI9nQm3vlDDxr1ACqffc7bIe2hlMaem5QN6vQdMWQAD5Vta567CPJVbozSEDp7md
	 SNSHZ0bx9r8xePvhDp0fDb3Jvz011qmSPUWA16LlDUUWRp+xiR2o7Soni8UpCYHFXvqRT
	 aj239rGA+vg8Bl63y53SF9g2do5K5XM2mH19WP1++5ASdJVjs1Mf+NnsJeCRMzKa16W8j
	 tLFeT9+Osx2Uw5WtN1CNGpu/dMGWqysWwIeX1xCifb0KXRa+76M85iCqJu4Y5sbF80jNG
	 oLB0iCpMrwmH8OsrhnvGtDszD+yrqNGiag4sZns96Ec/hv452rN195tkJ3fzLa0pokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/1NTO9n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB13606A68B
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 17:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/1NTO9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 610401F01565;
	Fri, 11 Dec 2026 17:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011619;
	bh=GzuAGpe73asc7s+X4XwZCzR4SvZ1cP1vED6EUzV3X48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/1NTO9n9t0y8K6u7qHu/NHSSsy9nImIOx9bvulGE4+GfOaLiZP02CQJ4XjuzbBZK
	 yKftCzwRU2iePxggFznUPMn9mXlxojpL8YTsVARuoOs83P1DzvFkSE8dBNSNZi4ga1
	 kNoxh3xNElRmJKG4f73VYsrpPg86fdr9zOKHDpUxUl0tuZq4GVKMmAJJsySgTa1ErE
	 Pcccg/9l/JZ0qjdW5Xdb6DWd0wz/igsRggtWhMGzuJSNqw5W54M4ZTcj3DjRvXjyrh
	 lBqDvjA67vngc/qXcfP0qKgg3dfU/YgUFkbHWDeB6WHPFo7/x5EVnUoem7YPmwHGhw
	 ddqV0Wb/zvlzw==
Message-ID: <sashiko-outbox-264179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid10: check r10bio and mirrors sizes against
 KMALLOC_MAX_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Masaharu Noguchi" <nogunix@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com>
References: <20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com>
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
Date: Fri, 11 Dec 2026 17:53:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: raid10_check_reshape() double-counts delta_disks
  mid-reshape
--

commit 457f1b3414c598b50173dd77ab9ad8e70be27882
Author: Masaharu Noguchi <nogunix@gmail.com>

md/raid10: check r10bio and mirrors sizes against KMALLOC_MAX_SIZE

This commit switches calc_r10bio_size() to size_t with struct_size_t()
and rejects r10bio and mirrors allocations exceeding KMALLOC_MAX_SIZE in
create_r10bio_pool(), alloc_r10bio(), setup_conf(), and
raid10_check_reshape().

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..7add5595fc661 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -4242,10 +4257,17 @@ static int raid10_check_reshape(struct mddev *mdd=
ev)
>  	kfree(conf->mirrors_new);
>  	conf->mirrors_new =3D NULL;
>  	if (mddev->delta_disks > 0) {
> +		size_t nr_mirrors =3D size_add(mddev->raid_disks,
> +					     mddev->delta_disks);
> +
> +		if (calc_r10bio_size(nr_mirrors) > KMALLOC_MAX_SIZE ||
> +		    array_size(sizeof(struct raid10_info), nr_mirrors) >
> +		    KMALLOC_MAX_SIZE)
> +			return -ENOMEM;
> +
>  		/* allocate new 'mirrors' list */
> -		conf->mirrors_new =3D
> -			kzalloc_objs(struct raid10_info,
> -				     mddev->raid_disks + mddev->delta_disks);
> +		conf->mirrors_new =3D kzalloc_objs(struct raid10_info,
> +						 nr_mirrors);
>  		if (!conf->mirrors_new)
>  			return -ENOMEM;
>  	}

[Severity: Medium]
Can nr_mirrors double-count mddev->delta_disks when raid10_check_reshape()
is called mid-reshape?

After raid10_start_reshape() commits a growing reshape, it sets
mddev->raid_disks to conf->geo.raid_disks and moves
mddev->reshape_position away from MaxSector, while mddev->delta_disks
stays positive until reshape finishes.

When md_choose_sync_action() later calls raid10_check_reshape(),
nr_mirrors adds mddev->delta_disks a second time.  If that doubled count
pushes calc_r10bio_size(nr_mirrors) over KMALLOC_MAX_SIZE, the new check
returns -ENOMEM on a valid reshape and stalls the reshape thread.

Should delta_disks only be added when mddev->reshape_position =3D=3D
MaxSector?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-md-raid10-=
r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com?part=3D1
