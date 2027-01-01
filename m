Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770870;
	b=yrhrNI7Cw73cx6mkdHgV7yxYS23ugPDZUhEY29EASMkW1NHSSZQecZ40r0KBX5KbMo30
	 pl67JwEx8A+3d/Mys0EJ3N8Uf44eVpIM22wnUDHIXxI948c9sZ78fEdTxGaKmVysOCSts
	 c9a/qi1y97q7O8s0GyvHeCzUCzMWx6z2oSFDQAL2zLHelvUCETB/pw4XsA5Ioq6OEyATB
	 Vd0CRF2ekfVwjL52AJ9pola6qMKeLybOL3KztbXWU7seOUP8pR/jytgZNdVXVeq9lMy2N
	 dHvBT3qgCszIae41pfvwG9IGnEdVIehHrhAAZ07s00uzB0INlN9ThiS67mglTNme1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JxxGmiy7PiVstZvse9d492+a4wmlsHE9578xRJjJ2R4=;
	b=4ouKFOJVuqtAZLm8wAPVSMJXkrNcokBEi2MKr45fV2LgNb03ClRpvk2U5MhiL57kxriU
	 qZexbnl8RrxTvzWeNep/6jYr4dv4jRN7Q0MlT4wzJ4PaoyJ04jqU0G/YbuPx/kSlCwyBF
	 C4IgwZLxsVSbiXIflV+yd6sMBswBikeu0NGuFcbb025SED2aGBBonYVler3lGdpnLiraV
	 WJmX5PIDqIddNcvIxuhK16nA/C/aafDrwK2cxiqqmH7tb98Xci0VukrRgisgnzpaPLx4T
	 cUL0fkETgALf6pCMasI+C/9EhQtzHBS/RL3mhcPWSrmPy00ZoxdZuJsfxHQNzBn82pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSqru3Zd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D126D606A31F
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 02:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSqru3Zd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375C31F000C4;
	Fri,  1 Jan 2027 02:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770870;
	bh=JxxGmiy7PiVstZvse9d492+a4wmlsHE9578xRJjJ2R4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSqru3Zd5jI4kEghyc45cmRLR26O6n0+PJD1TvGM546jkk2wn7adYMw2KWIjLR7C3
	 TW4HgA/6/A8vRT/U39/J9lx8aWYJJQC0fE1uaDWF7Ty84F7UbESaedMdpXp/Vql7P0
	 hyYTDRIdcrozfXnrwwGHlkeCwf2DqcckkbXehBlM742v2wfaCFU9aOdjfYycYXe3Nq
	 hWWfIp9c1p4+wLWfP9EqRUG5kboqO+9L8A9G2g/q8YSkmoLOmY59YLlpdJPm72A8AC
	 GMDlrygFEMJv6gUbOM/teOEU4HEsoIxGQ4Hm6jp7bF10wOkagpa/QXpMgZU2NU3J10
	 JAscDmm1eRYTw==
Message-ID: <sashiko-outbox-294477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/12] md/raid10: fix lost write for write IO that
 waits for blocked rdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20270101015837.38477-11-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
 <20270101015837.38477-11-dayou5941@163.com>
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
Date: Fri, 01 Jan 2027 02:34:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: retry in raid10_write_request() loses writes on
  frozen mid-bio reshape
--

commit 6f3e978049e0c06a0f21bbe0444f3683d03c7087
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix lost write for write IO that waits for blocked rdev

This patch changes wait_blocked_dev() to return true for non-discard
requests after waiting on a blocked rdev, and adds a retry label in
raid10_write_request() so writes re-check cluster resync and recalculate
their layout after the wait.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 45affad2b9364..7ef6dbcadfdca 100644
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
Can jumping to retry: inside raid10_write_request() still lose writes if a
reshape advances into the middle of the bio and is then paused?

The retry target sits after raid10_make_request(), so a bio that ends up
straddling conf->reshape_progress is never split.  Because
reshape_request() advances conf->reshape_progress in 128-sector increments,
a larger single-chunk write can be caught mid-bio while waiting:

CPU0 (write [0, 256))             CPU1 (reshape / sysfs pause)
raid10_make_request()
  (reshape_progress =3D=3D 0)
  raid10_write_request()
    wait_blocked_dev()
      allow_barrier(conf)
      md_wait_for_blocked_rdev()
                                  reshape_request()
                                    reshape_progress =3D 128
                                  md_reap_sync_thread()
                                    clear_bit(MD_RECOVERY_RESHAPE, ...)
    goto retry
    regular_request_wait()
    raid10_find_phys()            <-- maps all [0, 256) to new layout

Once md_reap_sync_thread() clears MD_RECOVERY_RESHAPE,
regular_request_wait() does not wait and raid10_find_phys() picks the
layout from r10bio->sector alone.  The unreshaped tail [128, 256) is
written to new_data_offset, losing that part of the write.

If llbitmap is active and mddev->reshape_position was checkpointed at that
boundary, md_account_bio() -> llbitmap_map_previous() also triggers
WARN_ON_ONCE().

Splitting a straddling bio at conf->reshape_progress on retry (or
returning to raid10_make_request() to re-split) would avoid writing across
the reshape boundary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101015837.3847=
7-1-dayou5941@163.com?part=3D10
