Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512614;
	b=UFLD1Iiq+hMH7V791nvTKCexo/BdQrNOUrQfE+1x1Ruzj0/Mjmm94c3G2hpCgN0JACIe
	 vI6E2iZ1Ml7XAYXf0IFHZML8JA3WKFq2JbyvqFzt6TzHuhJ16SivqS6RZoyQp5p0oIK7R
	 t7ePxA5ajBMV8RzgRHrnykPI6+1e8MyBGBPhkFJc/fCkvHq+/5pEIaBvQevG5uPGVO5TX
	 ba7KBkvlLSi1wMnO8lIr9DGn8YfybqO0VYw8yinhbYts4s9+woKQV69Hlhc9RnUm3fxsy
	 GsxQ5GALOMRq2vdIh6T1za+wmUO1sEe8d7JDkE3Uw/0zjyTbScOwxRYUWWVGgxE5Fag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SGeeTsW1EdEh+0C/dIXQNTRqvOJaGDn+ctFZUomblKI=;
	b=bLUSYrFLrOW2djuE2V+4UtXxi76tphzOL5xOlFc9KAYdgcZh1k2E4r7JsIgJUNAM0ogW
	 Mjh2ilA3TFUEgnIsTAKY16/qcvBXcZdyvLvEIWun9wYhYJ6f3WUu8F9Idk2vXJ6l61xos
	 V4ym6A4BfvjgNNw/l5meDvA89Io9zji8k31O2Q7Dg5+1o82ISKDQsvhnEz9v+XOwpehgy
	 oMHRUwxQAVe1p/AmE+M02V4xmnAYFg2EX29I2WsRufXVCeaUC2/JGS5TOlww1ke0NOYSr
	 mS0fUETsuUbdq3nn+53Q5BKxkMU4LAoVebcWcmIenSoILc2oo9pDOHCLYezt8jebLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx7fPJtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C44606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx7fPJtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A352B1F000D9;
	Tue, 29 Dec 2026 02:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512613;
	bh=SGeeTsW1EdEh+0C/dIXQNTRqvOJaGDn+ctFZUomblKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qx7fPJtliICUCi3UgohuXUco6dhX6Ih3w4kwu6KrNNEkd2sWqf37M+r5b3YE09gfK
	 eOPTjgCfyqVMsn9yjImFALcQS2R2PcaN7R6XEW/c1meFoDMKpACKTUWzZaVSJq4C06
	 /aYNeqEi+inDSkVwQ1bZ/ML/g8IXAnuBLI3xiN7IUcOAtJQmVTW2h20xEgiK0IvRnZ
	 KwqTr56h3L5xw4OxdgdBarwSKAD16ndoW9S3s+lovvDAoM6swzKP+leuw5G8/t9Pqp
	 tS2OC0EfXZ0qSRlJ6AvCb90RpTF3fmyR7XsCAND1c2vIEYEL14T6tKU8MHSOl/eWLo
	 vZxDKLmFW4YTA==
Message-ID: <sashiko-outbox-291114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/14] md/raid10: fix lost write for write IO that
 waits for blocked rdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229021733.3418651-11-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229021733.3418651-11-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:50:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: write retry after wait_blocked_dev() loses tail on
  frozen reshape
--

commit 3345c9ab4d66cd3e9d1f83610cc6e2891a317139
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix lost write for write IO that waits for blocked rdev

This commit makes wait_blocked_dev() return early for non-discard writes
after waiting for a blocked rdev, so raid10_write_request() retries from
the beginning and recalculates the physical layout.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 350197cac7f11..33a5d137b5c1e 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -1334,6 +1338,7 @@ static bool raid10_write_request(struct mddev *mdde=
v, struct bio *bio,
>  	int max_sectors;
>  	bool atomic =3D bio->bi_opf & REQ_ATOMIC;
> =20
> +retry:
>  	if ((mddev_is_clustered(mddev) &&
>  	     mddev->cluster_ops->area_resyncing(mddev, WRITE,
>  						bio->bi_iter.bi_sector,
> @@ -1380,7 +1385,8 @@ static bool raid10_write_request(struct mddev *mdde=
v, struct bio *bio,
>  	r10_bio->read_slot =3D -1; /* make sure repl_bio gets freed */
>  	raid10_find_phys(conf, r10_bio);
> =20
> -	wait_blocked_dev(mddev, r10_bio);
> +	if (wait_blocked_dev(mddev, r10_bio))
> +		goto retry;
> =20
>  	max_sectors =3D r10_bio->sectors;

[Severity: High]
Can this retry still lose the tail of a write bio if a reshape advances
into the middle of the bio and is frozen while waiting?

reshape_request() advances conf->reshape_progress in RESYNC_SECTORS
(64 KiB) increments, so on an array with a larger chunk size (such as the
default 512 KiB), a write bio larger than 64 KiB can end up straddling
conf->reshape_progress after wait_blocked_dev() drops the barrier:

Write (sectors 0..256)             Reshape / sysfs
raid10_write_request()
  wait_blocked_dev()
    allow_barrier(conf)
    md_wait_for_blocked_rdev()
                                   reshape_request()
                                     conf->reshape_progress =3D 128
                                   action_store("frozen")
                                     md_reap_sync_thread()
                                       clear MD_RECOVERY_RESHAPE
  /* rdev unblocks */
  goto retry
  regular_request_wait()           /* skips wait: not reshaping */
  raid10_find_phys()               <-- maps 0..256 to new layout

Because MD_RECOVERY_RESHAPE is clear, regular_request_wait() returns
immediately without waiting, and raid10_find_phys() picks conf->geo and
clears R10BIO_Previous based solely on r10_bio->sector.

The unreshaped tail [128, 256) is then written to new_data_offset while
live data still resides at data_offset.  The write completes without
error, reads return stale data, and resuming the reshape overwrites that
tail with old data.  Splitting the bio at conf->reshape_progress on retry
when it spans a frozen reshape would avoid writing across the boundary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D10
