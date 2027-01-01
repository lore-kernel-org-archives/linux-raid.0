Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770248;
	b=NtvqlPSH0EaYPn7XFBtue1q7ubyQvb+6qjjHcM1SnLwPyPzeTX/EKqsjcdNpBvSiyFHU
	 U3/057OP6L4h1V+troQJv8cWCa0ZlgqUO4k2VvxiAJD0E92A0JaVttSOOZOmaIlz4uVsR
	 hc6RCoRjbfv/KmNlKg8/fwhLKo9wto1VJfaIgyuWNs7tKdwkE5avC5gcguSgMiBYdA/sK
	 wWgoK+zTptSu0HHmn83svR7j5wheykNs0gn2tFkparyIbSw+8NaWI1yOHPGL0spwZgUr5
	 tY4xgZJ8bVa5QqnmG+Ko3vqGYGtzybnJ50jjSKheXgHAJBxL41an79qONKT+dHuPsbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N7KG3rznSbCcpGMQwpGEpIdMbMa0nWRKo7FJoY8lL1Q=;
	b=H29kpfCG9nkJDdUcvcd5MvbveVqtrqOtdi7zT3ao8/P0A4B1wwhIzrpHeAqIenhmhMQb
	 WjlRckB9Y3S1xHCBs8IMpWZ2REGHKt4OxZnrQ+SH2sjTr3x0zxK3n+vyV7/Si5uptBEo8
	 loC4whBwGTLGbrdJcyeXHcPIMDF+CN65CUO9+xmA+btzcUziLf/Vs0sRu0NsMzfVKa1o1
	 tkYU9WPHlYL51FWqWK2+XP7MKbWbGrWhIcfIK1elrWdc8fv1ZCdZEYGM0eKLOvS8XyJrw
	 CNB5+oL82zaEajaUmiIKzXGlr7JYcVyeJI9/SzsvvsJ2Nvl92V/VklJXMPGyKSpa2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJf4mSVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC12A606A685
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 02:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJf4mSVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9968F1F000D0;
	Fri,  1 Jan 2027 02:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770247;
	bh=N7KG3rznSbCcpGMQwpGEpIdMbMa0nWRKo7FJoY8lL1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aJf4mSVwmsaEVZqhQUOmiGpR+0umV8u3h1g00Q/XNYpIta5x0PINFJbMW1/dvV1IW
	 X3LckgecPh0RN0KvfW9GW8pEoX2BbRwYRDAl4BlzNv7xbFza/IgMF56MU6hxBfysT9
	 dYC2qLuzf4WPBM0vLHqUlxf1XBay0WGW6Mk0LCcFMQH5HzZik5d8BWpGWkmYKB6GvL
	 gUHmP8Dn6Bp4mvUAzxPJ6y7HAM8klb0op4VTsWLGBhA/v+CdD9EFrQsAKUGESLVmtb
	 P6tGM2+unWY0InMV71BQHPeMxYDtOerRcxDwhNktYiHomRiXfZVLm5RGXq1eKTRfH+
	 l5zfNT8SAQFjg==
Message-ID: <sashiko-outbox-294471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/12] md/raid10: reject discard when reshape is
 frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20270101015837.38477-5-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
 <20270101015837.38477-5-dayou5941@163.com>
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
Date: Fri, 01 Jan 2027 02:24:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: one-sided READ_ONCE(conf->reshape_progress) races
  with plain writes
--

commit c70fbbf3b910a35743e6dd42a0bf78143392f822
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: reject discard when reshape is frozen

This commit adds a conf->reshape_progress !=3D MaxSector check alongside
the MD_RECOVERY_RESHAPE checks in raid10_handle_discard() so that
discard requests still fall back to raid10_write_request() when a
reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 62ba8442727af..32e553b470c37 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	unsigned int end_disk_index;
>  	unsigned int remainder;
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
> +	    READ_ONCE(conf->reshape_progress) !=3D MaxSector)
>  		return -EAGAIN;
> =20
>  	wait_barrier(conf);
> @@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	 * Check reshape again to avoid reshape happens after checking
>  	 * MD_RECOVERY_RESHAPE and before wait_barrier
>  	 */
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
> +	    READ_ONCE(conf->reshape_progress) !=3D MaxSector)
>  		goto out;

[Severity: Low]
Can the lockless READ_ONCE(conf->reshape_progress) here race with plain
writes to conf->reshape_progress and trigger KCSAN warnings?

None of the writers to conf->reshape_progress use WRITE_ONCE().  When a
frozen reshape resumes, md_start_sync() skips mddev_suspend() and starts
the sync thread while raid10_handle_discard() is between checking
MD_RECOVERY_RESHAPE and reading conf->reshape_progress:

CPU0                              CPU1
raid10_handle_discard()
  test_bit(MD_RECOVERY_RESHAPE)
  /* clear: reshape is frozen */
                                  md_start_sync()
                                    set_bit(MD_RECOVERY_RESHAPE)
                                    ...
                                    reshape_request()
                                      lower_barrier(conf)
  READ_ONCE(conf->reshape_progress)
                                      conf->reshape_progress +=3D ...
                                      <-- data race

Because reshape_request() uses unlocked compound updates (+=3D / -=3D) after
lower_barrier(conf), KCSAN reports a data race even with default
settings.  On clustered arrays, raid10_update_reshape_pos() and
raid10_start_reshape() also race with both checks without WRITE_ONCE().

Using WRITE_ONCE() on the writers to conf->reshape_progress (including
reshape_request(), end_reshape(), raid10_start_reshape(), and
raid10_update_reshape_pos()) would pair with these READ_ONCE() calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101015837.3847=
7-1-dayou5941@163.com?part=3D4
