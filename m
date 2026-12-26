Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798257477;
	b=hfsUiz2He4hxC1qU49d42zmgsNnIjKW5kWr7COoZaujTTl0gyNWQnoPFA4QXRgHWXNbj
	 s2zbuxjmWZTg7oGJzdjpd9MLpuLQafLOnLstjMdNdZ9BEesyET7hVsZMAyMGyS8qlKc5J
	 cIoWOB+cy4cIXjLMc0UocO2zTydrju3fxaDqoOHsr6dkg4+pmw7bGrNOJe8ABknSlDYGk
	 fLPDVL0ODTDp19KYPxFjDYZ13SByBruINNoz7TjxGVHJ2ZqUJnOSYFihmKLT9JjhhIoS2
	 bjZXIZ0tfatAM0/cFsCz3gxL7zXxT32HqHYHbksJE1hfUP5oMiNf5E1S7cXeRyu9yFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798257477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c4eMJLOWMMwFBBZfdztyZmBeWQfY2NBhvZzWi53DEog=;
	b=3DyZ7Y2HakwuvUzVGPMGZg/J5Ux/fz3tbIMgr5PU1059c8YVt1msgBPiBnMHcApCnsZ3
	 2MrnHzG9O7v2j+sdBcGrOJS3LVHbpdAxr1OkzNtnc/TPbtxbZYQa/K7KHp8EsLaBjvpjr
	 KzCylKCu/hrOtgpG3cwIlqu0S4e+/10KnyT/BH+o8r3/URKYHoWedD1ZM6VVOsfLiJXJl
	 XgzxeIFWCGYUR8zAjnt7fE8D40zyaiGWiDPAR/SLOSCxPKfgLinBLHjrL+YEYw0KRvlWT
	 kBmS8yURVkPEkIohlECWD9HfUlLcOWGrPZSDMCn5+5WpQx7EM1O8RbPGFri68aEVscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql8Livkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF30606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 03:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql8Livkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B191F000D9;
	Sat, 26 Dec 2026 03:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798257477;
	bh=c4eMJLOWMMwFBBZfdztyZmBeWQfY2NBhvZzWi53DEog=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ql8LivkpcEhOF9cS90yvoBPvUIOIw6wZTYA3Pl5HZbmLARsfmjRMOCraCHKiPT57Q
	 GZMWwNqBuf8MzT4YwYqj6EzDZqx8q39GsULY6VA17dj6AAcYIBCfWNe/Bzt48kvtZP
	 vWAqYDWyo70ULGs/UFq3p0KT0wFh+5xRuLsWX21n+0HZiIpQ8krVcmnRhVKHiMoZ2U
	 7Tsq4mFbwYmrxMJunyQbJ8voXx6Y6Wu8NzQN6loziSsLKC8KMR4jPqhL/QE9c2I6bE
	 qsaK31C2+qlcwpq7uAacHW0FOF1NHWMaymYB62JzBezLkz6VJz6J6Jj2U4VkFlpOkY
	 TMI7N1warIrVw==
Message-ID: <sashiko-outbox-288639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid10: set the stride of the new geometry when a
 reshape is started
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261226-md-raid10-stride-1@snowrabbit.org>
References: <20261226-md-raid10-stride-1@snowrabbit.org>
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
Date: Sat, 26 Dec 2026 03:57:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: raid10_start_reshape() corrupts stride on far-mode
  arrays
--

commit f5773c6f014a90f4fd4bd92f6339f4978aa14a05
Author: Showta Ishizaki <zakinko@snowrabbit.org>

md/raid10: set the stride of the new geometry when a reshape is started

This commit extracts the reshape stride calculation from setup_conf() into a
new set_reshape_stride() helper and calls it from raid10_start_reshape() to
initialize conf->geo.stride.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..15efaa3cb7553 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -3717,6 +3717,16 @@ static void calc_sectors(struct r10conf *conf, sec=
tor_t size)
>  	}
>  }
> =20
> +/* calc_sectors() does this for an array that is not being reshaped. */
> +static void set_reshape_stride(struct r10conf *conf, struct geom *geo)
> +{
> +	if (geo->far_offset)
> +		geo->stride =3D 1 << geo->chunk_shift;
> +	else
> +		/* far_copies must be 1 */
> +		geo->stride =3D conf->dev_sectors;
> +}
> +
>  enum geo_type {geo_new, geo_old, geo_start};
>  static int setup_geo(struct geom *geo, struct mddev *mddev, enum geo_typ=
e new)
>  {

[ ... ]

> @@ -4390,6 +4396,7 @@ static int raid10_start_reshape(struct mddev *mddev)
>  		conf->mirrors_new =3D NULL;
>  	}
>  	setup_geo(&conf->geo, mddev, geo_start);
> +	set_reshape_stride(conf, &conf->geo);
>  	smp_mb();
>  	if (mddev->reshape_backwards) {
>  		sector_t size =3D raid10_size(mddev, 0, 0);

[Severity: High]
Can this overwrite conf->geo.stride on a far-mode array?

set_reshape_stride() assumes far_copies =3D=3D 1 when !geo->far_offset, but
raid10_start_reshape() does not reject far-mode layouts.  Setting new_offset
and writing reshape to sync_action on an f2 array skips pers->check_reshape=
()
in mddev_start_reshape() because mddev->reshape_position =3D=3D MaxSector.

Overwriting conf->geo.stride from conf->dev_sectors / far_copies to
conf->dev_sectors causes __raid10_find_phys() to map far copies at or past
conf->dev_sectors, resulting in out-of-bounds writes on member devices.
Should raid10_start_reshape() reject far-mode geometries first?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-md-raid10-=
stride-1@snowrabbit.org?part=3D1
