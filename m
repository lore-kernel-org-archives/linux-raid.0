Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013572;
	b=Z00cRVmuvJmfT+ixVU0jdV1PVdst4aOXhifoQBDLZnYthB8WMXrtrQe5sbEK4HdNsFZE
	 V/dnuugzitIUVuSHSsD2t5H62hVWUypLW0o5TNvyJqQCvXkTQoaj/oHB46/4RhWDoBXfY
	 gyCsF38fx8MFcKKpgxwuEFZmPbQq68VBU8Rueu8lX+O7tErFiKQXRUcPayF1rMSmcGtk7
	 pTjhm6tCYEJ1PCANIJlLvw69M6Aw8GEzMhvMAes50YIi9rJjMLlvH663OIlhRMAS2ZWrF
	 OkfqusbQiwOmRLMrDYjJZTLE9kmqVz+94HDOBBk4f7dEA4Y56q11OQE24H5GXjOYQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IUcLT4xv1fgpl3Uaw94uUzb5eQpCd5Xj4bROLke6S30=;
	b=0Nx4HsdYYMZBDRUl7rHiab1N4STJQXtMv25Wcz9Ve/mAc1p9+17AosFA/dM9KJ9A4Rvz
	 Re1oQajITqT/TRUryt8Z/Rv8I4Cv/vjorGClqVNn5QasODs0hLzGW9LQiA+qodJ7eWAUO
	 xM7U0d4X3UTeP/UWuQ4uw4Icdp0a4JTuCnN3AcYlZSzckmGvOx01rzELwe1RDZQkOUHq+
	 IlF8Nv8EK52XzHyWoiUr6JCD1zMWYRmd1anN50MIhl1NdQ+1HKHlNIbq2z9YCaDo15qNv
	 wTupfX55O4q8uMlk5audKvKqWXAOPwOU5hc+onWKhI1HSKUs+QZ4q6Ny+klnK56CArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNrIBcnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AFE606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 18:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNrIBcnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B28D51F01563;
	Fri, 11 Dec 2026 18:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013571;
	bh=IUcLT4xv1fgpl3Uaw94uUzb5eQpCd5Xj4bROLke6S30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNrIBcnQo+I7s50acAyioDeaKxCN6zse9ioP40qXPRKW5QSBElcFW8RobSq7xgePj
	 vNmzbr08Doa2zK2BV3QdsJ2s3RPNnZRuRkETCkooqCvL0YnsrVm9+AHs3ZM9l40F3M
	 DpRLbsUEa1Gtaks1sFSNYV6x9IK1PI+Oc1sWX0o7K/wR0SCQ0H9BLPkTwYdn41wYYb
	 KDeJfK5oaGgipdWvRr9ICGCwX+wXWnYexD9EZ9n/1LpaY3LmyBH+LFiaOi2uCTqq1Z
	 5BSBHe+hC69676y1nD9pn9eiVxu9xLWTwvdUQdUOgx7QEsUx3BOQEo6SaZtOvZHMCl
	 xVd6LZe3/bJJg==
Message-ID: <sashiko-outbox-264288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md/raid10: check r10bio and mirrors sizes against
 KMALLOC_MAX_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Masaharu Noguchi" <nogunix@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com>
References: <20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com>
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
Date: Fri, 11 Dec 2026 18:26:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: undersized conf->mirrors_new mid-reshape in
  raid10_check_reshape()
--

commit da641ef7b353a12ab1cea516a6da868201d041b9
Author: Masaharu Noguchi <nogunix@gmail.com>

md/raid10: check r10bio and mirrors sizes against KMALLOC_MAX_SIZE

This commit switches calc_r10bio_size() to return size_t using
struct_size_t() and rejects r10bio and mirrors allocations exceeding
KMALLOC_MAX_SIZE in setup_conf(), create_r10bio_pool(), alloc_r10bio(),
and raid10_check_reshape().

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..75bb8f7952b91 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -4242,10 +4257,19 @@ static int raid10_check_reshape(struct mddev *mdd=
ev)
>  	kfree(conf->mirrors_new);
>  	conf->mirrors_new =3D NULL;
>  	if (mddev->delta_disks > 0) {
> +		size_t nr_mirrors =3D mddev->raid_disks;
> +
> +		if (mddev->reshape_position =3D=3D MaxSector)
> +			nr_mirrors =3D size_add(nr_mirrors, mddev->delta_disks);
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
Can sizing conf->mirrors_new to mddev->raid_disks when reshape_position !=3D
MaxSector cause a heap slab out-of-bounds access on conf->mirrors?

When a forward reshape starts, md_start_sync() -> md_choose_sync_action()
calls raid10_check_reshape() while reshape_position !=3D MaxSector, leaving
conf->mirrors_new allocated with mddev->raid_disks entries.

If the reshape is paused via sync_action, spares are added, and an unaligned
array_size makes a later raid10_check_reshape() return -EINVAL before
freeing conf->mirrors_new, writing reshape to sync_action still enters
raid10_start_reshape():

drivers/md/md.c:mddev_start_reshape() {
    ...
	if (mddev->reshape_position =3D=3D MaxSector ||
	    mddev->pers->check_reshape =3D=3D NULL ||
	    mddev->pers->check_reshape(mddev)) {
		clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
		ret =3D mddev->pers->start_reshape(mddev);
    ...
}

raid10_start_reshape() installs conf->mirrors_new as conf->mirrors and calls
setup_geo(&conf->geo, mddev, geo_start), setting conf->geo.raid_disks to
mddev->raid_disks + mddev->delta_disks.  calc_degraded() and
raid10_add_disk() then read and write past the end of conf->mirrors[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-md-raid10-=
r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com?part=3D1
