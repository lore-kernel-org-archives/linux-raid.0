Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770242;
	b=EvSxJwKuq/gzmjLzgNQOCoB33aDdn7Fb6yyBZd2CSjlZcv8RiZD1zaKKY2W173WOCzCN
	 FSHOJOmZeOFmL9g5y8usahkqUMmA7K2Emr+K6oreNiDo+W8tQlKBgaGDeAlwDVjww4yWf
	 vB83kta9BTnPGOrzBccVnbnF2Klwk4OtRFg9CJKbR+JERl42MBJmd04He4nBrPBrC9Up+
	 sBFG1mV9elStiUiB56AFka63GAlLhLuNuBy0zoxG9S0hP8u9ps3co1HvSUTQ4DbsthKI3
	 S2AVKjMvPBXlT/Ov1G8gxXi2aT92TcD3FThf+LiyxT8swIgO7zDNSxgThXrjxd0SM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gvllu99wPxFzUEJKfVXV0hOaTd8FivkBdqeR107U2d4=;
	b=EFCgqBdJhBxpNfym/kWTAtO2jBWaJKndzfP/WQEkSUqdFbGfSuJE8sv9jzdLqwHEbGfe
	 aBTCK+/UJehiA9Qa2r3iGP4XXY0MZd7WJ5hwmk1Qh4Z/YHRURWBA644qb14TvNl5Ogx0o
	 UsmhGVnzCAaRuC1Qjmzff5MAL9BbW4Bj2snnurE9dsrFh8NG+tM0N8u+eVZwm5OKEjKwH
	 62/TlqGQ+7wVXtow/IeNlim3RvZjwwKrJP8wrmg16JFSo76gw/1tz5MFm7lFz4u+wjpFs
	 YtlfosAi3Q6S6il07XmPXeQQumWLEoueptsjBZGeuTYUKiQgQ/hXxDsbl7CWgXrgRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIT70LhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880A3606A31F
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 02:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIT70LhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B051F000C4;
	Fri,  1 Jan 2027 02:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770242;
	bh=Gvllu99wPxFzUEJKfVXV0hOaTd8FivkBdqeR107U2d4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XIT70LhL0sKZCYyWojSwHeRDQotETwXPxiSLPzOlU570AvKJIywWEm+JDY61V06es
	 3tSVdBMdAJ8JCZ6jR8cj+SLwzskCgKmGuK2KVv7id5RGMM4zMlq2+OKTmNps1d8Qul
	 nXgaRMdL3BeEnOhWtARu55qc1GnZMKCaLt3Bh3IYpxLuayo4Uj6b/a4D3zgUcqiMhi
	 J0wdEAuw+lov7CvBWuJBilxMgb5qa89xbADIX/mL+GRn2iDQQmByA0Xe78OL0AgXvv
	 Zck57+NHUsEGjwMJB2Xn2mUQcSUZRTyxFATKpRHRDivEYXXBP09UNWVnbTbv+VoIZm
	 y0ZRalMkOZHew==
Message-ID: <sashiko-outbox-294470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/12] md/raid10: fix wrong data offset for frozen
 reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20270101015837.38477-6-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
 <20270101015837.38477-6-dayou5941@163.com>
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
Date: Fri, 01 Jan 2027 02:24:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: missing smp_rmb() in choose_data_offset() and
  plain reshape_progress stores
--

commit 9e74bafb010a67b5a40b1c8d158dfe1b499947dd
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for frozen reshape

This commit updates choose_data_offset() to also check conf->reshape_progre=
ss
against MaxSector, so that I/O to already-moved blocks continues to use
new_data_offset when a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 32e553b470c37..b3f9f7472c168 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1067,7 +1067,10 @@ static void unfreeze_array(struct r10conf *conf)
>  static sector_t choose_data_offset(struct r10bio *r10_bio,
>  				   struct md_rdev *rdev)
>  {
> -	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
> +	struct r10conf *conf =3D rdev->mddev->private;
> +
> +	if ((!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) &&
> +	     READ_ONCE(conf->reshape_progress) =3D=3D MaxSector) ||
>  	    test_bit(R10BIO_Previous, &r10_bio->state))
>  		return rdev->data_offset;
>  	else

[Severity: Medium]
Does choose_data_offset() need an smp_rmb() before reading rdev->data_offse=
t?

At reshape completion, end_reshape() updates rdev->data_offset via
md_finish_reshape(), issues smp_wmb(), and sets conf->reshape_progress to
MaxSector without suspending I/O; md_reap_sync_thread() then clears
MD_RECOVERY_RESHAPE.

Both test_bit() and READ_ONCE(conf->reshape_progress) are relaxed loads, and
an if-branch does not prevent load-load reordering by the compiler or on
weakly ordered CPUs:

CPU0 (normal I/O)                 CPU1 (reshape completion)
choose_data_offset()
  [reordered] rdev->data_offset
                                  end_reshape()
                                    md_finish_reshape()
                                      rdev->data_offset =3D new_data_offset
                                    smp_wmb()
                                    conf->reshape_progress =3D MaxSector
                                  md_reap_sync_thread()
                                    clear_bit(MD_RECOVERY_RESHAPE, ...)
  !test_bit(MD_RECOVERY_RESHAPE)
  READ_ONCE(reshape_progress)
  return stale data_offset  <-- wrong physical sector

Adding an smp_rmb() after reading conf->reshape_progress (matching
use_new_offset() in drivers/md/raid5.c) would pair with end_reshape()'s
smp_wmb() and prevent directing I/O to the stale pre-reshape offset.

Also, writers to conf->reshape_progress such as end_reshape() and
raid10_update_reshape_pos() still use plain stores, leaving a KCSAN data ra=
ce
with this READ_ONCE() unless they are updated to WRITE_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101015837.3847=
7-1-dayou5941@163.com?part=3D5
