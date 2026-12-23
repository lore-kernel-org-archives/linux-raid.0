Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020696;
	b=P+y3PaspmUK8Kwm24Mv5cB5Z7HNwgSk0p8fJnGUcW2IzUneU3ee9DWAU5yD4sEE9SVSb
	 Z9IGmDjh+n0Iz58wzo8rY0GYAlv10R2cxN8wSvwPPlwViBBWFUgdijg4B54zAz2HjkKsd
	 lg3Pv7fkY3ru5uX9+hrH5nMNIKx16AylJi9sBukp2PmO13kJBRrpMzJ/dFNdUIwVHAgdu
	 Bd2vpXCLLt/gPK6UWwLUKa0GOAb/3dZ28HYzBZG5G7tgTrepZEhg5mUKo2ZqRp6c1ZH87
	 S0vxnAIXl3BdfbzNNTbOmUahjIgVUS7IgcSDXGSB5h8GUUeSQfKFL7WAYk8Yu+M+1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ej1WAoqdElfYd590zVpUtN2/i3or9dK3D1Eqp40eNts=;
	b=XXFyo6NxKPL/qUWxKL3bVWsfBFAAjMQTTcRJMo8XaMSKubeDNrQ+TmrvphFxdg2QmmTX
	 w82agm0X0Zr7K86KYZdiZBWGYCqPel36TtJ6XnEceE92/xoFjJxdzeefUI6wVKbYsg7Lj
	 3OD9VOhCMhewI58tx2L9E8kEw+xZCwHSv5SE9MPaxwEVS32OjQNAch5aTpf3bZVSf+dVC
	 khoms6q35HgjzpfIoSOw05yvifK1tjc3yES5TF4Nx0seQW5kSMJTpeOWvGU6pAbDxqY43
	 jTXXH5jiiwpHu7FXQ6P5ClSGGDkxILW4PK6PIyC8oWqmwfpAQvFohzb6/6FC1o0exSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLRZtDju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD50606A31A
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLRZtDju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47861F000D9;
	Wed, 23 Dec 2026 10:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020696;
	bh=ej1WAoqdElfYd590zVpUtN2/i3or9dK3D1Eqp40eNts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cLRZtDjubvlBEY9I/t1t9k90BVMaFkkl7g4GnPlbKC2E9dzQhX/lQPue5cN/L4xXI
	 RkilzU7P8D8UJqnTKqjTJTN4nQPWPleKIA7QJlR69rHX2R13heFSr9MeP2GieGnVLj
	 cKC7mSAx+hWCF8KA+KO6SsAxp3cmoF+UmUjAhxGd6fQigMP2aRksjRPwYl5h/3CedK
	 8C4tS6CNcsNDsJJX7K18cuJEJe7jJl9/ws3EtU3XjwUmPatJuMjOEZfKbbBUbbbF5B
	 jhwwuSiNiIg90PU66vJUGfZNGC1jKaRy6A9AvU3a+aVau9HnrWuC9KSK4wY+cphvPC
	 Zsz/RgAEeBttA==
Message-ID: <sashiko-outbox-285898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] md/raid10: reject discard when reshape is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-5-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-5-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:11:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: raid10_handle_discard() races with end_reshape() on
  chunk_sectors
--

commit 1665018481fb527aeceaee557200b710048b1050
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: reject discard when reshape is frozen

This commit replaces the MD_RECOVERY_RESHAPE checks in
raid10_handle_discard() with conf->reshape_progress !=3D MaxSector so that
discards are still rejected when a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 107fe84ac86b2..5c7dedf7a54dd 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1590,16 +1590,24 @@ static int raid10_handle_discard(struct mddev *md=
dev, struct bio *bio)
>  	unsigned int end_disk_index;
>  	unsigned int remainder;
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	/*
> +	 * Discard is mapped with the new geometry and does not set
> +	 * R10BIO_Previous, so it is unsafe while a reshape is incomplete.
> +	 * Check conf->reshape_progress instead of MD_RECOVERY_RESHAPE,
> +	 * since the latter is cleared once the sync thread is stopped,
> +	 * for example by writing 'frozen' to sync_action, while the
> +	 * reshape is not finished yet.
> +	 */
> +	if (conf->reshape_progress !=3D MaxSector)
>  		return -EAGAIN;
> =20
>  	wait_barrier(conf);
> =20
>  	/*
> -	 * Check reshape again to avoid reshape happens after checking
> -	 * MD_RECOVERY_RESHAPE and before wait_barrier
> +	 * Check reshape again to avoid reshape starting after the first
> +	 * check and before wait_barrier.
>  	 */
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (conf->reshape_progress !=3D MaxSector)
>  		goto out;
> =20
>  	if (geo->near_copies)

[Severity: High]
Can this regression cause raid10_handle_discard() to race with
end_reshape() on mddev->chunk_sectors?

Previously, MD_RECOVERY_RESHAPE stayed set until md_reap_sync_thread()
cleared it after raid10_finish_reshape() updated mddev->chunk_sectors.
Now end_reshape() resets conf->reshape_progress to MaxSector before
sleeping calls such as mddev_update_io_opt() and close_sync().

CPU0                                CPU1
end_reshape()
  conf->reshape_progress =3D MaxSector
                                    raid10_handle_discard()
                                      conf->reshape_progress =3D=3D MaxSect=
or
                                      wait_barrier(conf)
                                      uses geo->chunk_shift (new)
                                      uses mddev->chunk_sectors (old)
                                        <-- wrong offset / underflow
...
md_reap_sync_thread()
  raid10_finish_reshape()
    mddev->chunk_sectors =3D ...
  clear_bit(MD_RECOVERY_RESHAPE, ...)

During a reshape that changes chunk size, raid10_handle_discard() uses
the new geo->chunk_shift for stripe indices and boundary offsets, but
uses the stale mddev->chunk_sectors for dev_start and dev_end on other
disks.

That discards the wrong physical offsets on member disks, and when the
chunk size grows on an odd-disk array, dev_start can exceed dev_end and
underflow dev_end - dev_start passed to md_submit_discard_bio().

Checking both conf->reshape_progress !=3D MaxSector and
test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery), or using
1 << geo->chunk_shift instead of mddev->chunk_sectors, would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D4
