Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020997;
	b=tDjDVWCJS69Z0poIeTSSKL5TvbO9+8LMbhGfeLIRza7+ajKo6uKxpfKm3Hmlnif66L02
	 oVgulolOulH1GyC5CRCuNV2cRHNuFaQklmUkJzcgDh+JHXT9BIFbD5sNX2srs0qhUT3jn
	 wXjXBGuy+589qOC/hGgYniQm34eXb6d1e/su1kYfc2LTG4e9Vn+msYyNE77q5MLPK2cTE
	 fa674ouNX5Y39xSembE+VuSdjLHAgF3QvCm22h8gCWZ2Kw/4HPJ3JUpyYLPCeS34gvUVr
	 Bzo75UDbhqjdtvKTBolfN/zg4vBMYjwtVI9EtQmggqbLvuw6Z7THfemsTw3V6wNW9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u4L4v3hWjGYsN6hVK4b4ha2f/9J2pCuSqIc82t+n9n4=;
	b=f+n95CsoR45Z0f94PkznbSZTEYMoDYi/eiUERJ4nLSjF8/8FrJsPxV3pSR+cwS5CHUl3
	 qrEBW4l5SfVK6KLlBEwg4/jWzfoya/4ZhYlu8eiFU0802fSDuEvubM62HnaWtexClCrTN
	 cyJGeXxfm1fhwJ2NEnLFTIbO2L8ulQthldh2awqvNZXwhcokN3UPwqv3JIfu5c8lL/Arb
	 /o/2bEOljCfzd3nWinAaxjOnXKm/tj5F7MyCpYI6dosxYsFgy4gZAaSI+Jo2yeICZpvof
	 WgTrBEjTdd667OBIZAMtYMz8K4aHelF7w07dgcJfpGXuLNVo70ZmN9hI6yFLzPyfLHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOSrbgxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B99E606A31A
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOSrbgxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737481F000D9;
	Wed, 23 Dec 2026 10:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020996;
	bh=u4L4v3hWjGYsN6hVK4b4ha2f/9J2pCuSqIc82t+n9n4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOSrbgxM14UGqFqgoGUX+DrQIaWufzxQi/Q/FH1UEmq6nBStZwzzsZmp2HBb61FR2
	 2R5xzU6wXWNXcRIIaH5ct7vpyqow8521yZch/ZoOfdzXImY9l1RgjGeBpS73kN8kSW
	 Ei4OzLa92QdbrKlTZK3Y09YC80zqtOLc9aXoQf7mEDcpdKNLHkF6bUttBO+tJAl0pD
	 878H8rEr2RmO9EVmw1m4sD+VdQ1CtC2/hLD67AuSEWlspEJsbFpfCseF2CtBEC9UXq
	 amlW0QbK55e/FzLPtyXpWgB/0tjVtxXLt2gS0wJzeRSGdp91197B39Hkzx9h0FKJBT
	 GfGpqp+1YVSUQ==
Message-ID: <sashiko-outbox-285906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] md/raid10: fix wrong data offset for read error
 with reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-7-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-7-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:16:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md: dead and hazardous reshape_position check retained in
  sync_page_io()
- [Medium] md/raid10: missing read barrier and tearing in
  choose_data_offset()
- [Medium] md: sync_page_io() loads data_offset before checking
  reshape_position
--

commit 4b44300bedb8d2e22ad14c7544ad96da61eb1601
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for read error with reshape

This commit adds sync_page_io_at() so callers can pass an explicit data
offset, and converts raid10 read-error paths to use it instead of
sync_page_io().

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 070a28c4bff4b..dd9c1fe421284 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
[ ... ]
> + * Same as sync_page_io(), except that the data offset is provided by the
> + * caller. This must be used if @sector is not an array sector, because
> + * sync_page_io() chooses the data offset by comparing @sector with
> + * mddev->reshape_position, which is an array sector.
> + */

[Severity: Medium]
Does any remaining caller of sync_page_io() still rely on the
mddev->reshape_position check?

With raid10 converted to sync_page_io_at(), all metadata_op=3Dtrue callers
use rdev->sb_start and raid1 does not support reshape.  The remaining
metadata_op=3Dfalse callers in raid5-ppl.c and raid5-cache.c pass non-array
sectors (such as rdev->ppl.sector - rdev->data_offset in
ppl_write_empty_header()).

Because raid5_change_consistency_policy() allows enabling PPL while a
RAID5 reshape is in progress, sync_page_io() can compare that non-array
sector against mddev->reshape_position and select rdev->new_data_offset,
reading or writing PPL metadata at the wrong disk sector.  Removing the
unused reshape_position check from sync_page_io() (or converting the
raid5-ppl.c and raid5-cache.c callers to sync_page_io_at()) would avoid
this mismatch.

[ ... ]

> +int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
> +		 struct page *page, blk_opf_t opf, bool metadata_op)
> +{
> +	sector_t data_offset =3D rdev->data_offset;
> +
> +	if (metadata_op)
> +		data_offset =3D rdev->sb_start;
> +	else if (rdev->mddev->reshape_position !=3D MaxSector &&
> +		 (rdev->mddev->reshape_backwards =3D=3D
> +		  (sector >=3D rdev->mddev->reshape_position)))
> +		data_offset =3D rdev->new_data_offset;
> +
> +	return __sync_page_io(rdev, sector, size, page, opf, metadata_op,
> +			      data_offset);
> +}

[Severity: Medium]
Can loading rdev->data_offset before checking mddev->reshape_position
cause sync_page_io() to use a stale data offset?

Previously, sync_page_io() checked mddev->reshape_position before reading
rdev->data_offset.  When raid5's end_reshape() finishes a reshape in
md_do_sync(), it updates rdev->data_offset in md_finish_reshape(), issues
smp_wmb(), and then sets mddev->reshape_position to MaxSector:

CPU0 (ADD_NEW_DISK)                 CPU1 (md_do_sync)
r5l_recovery_replay_one_stripe()
  sync_page_io(..., false)
    data_offset =3D rdev->data_offset
                                    end_reshape()
                                      md_finish_reshape()
                                        rdev->data_offset =3D new_data_offs=
et
                                      smp_wmb()
                                      mddev->reshape_position =3D MaxSector
    reshape_position =3D=3D MaxSector
    __sync_page_io(..., data_offset)
      <-- writes to stale data_offset

Hot-adding a journal device via ADD_NEW_DISK runs md_add_new_disk() ->
raid5_add_disk() -> r5l_start() without stopping md_do_sync() or holding
conf->device_lock, so replayed stripe writes can land at the old offset.
Loading rdev->data_offset in an else branch after checking
reshape_position (with READ_ONCE() and smp_rmb()) would preserve the load
order.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 88f94ba52c2e1..17d8694b2669e 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
[ ... ]
> @@ -2640,12 +2644,13 @@ static void fix_read_error(struct r10conf *conf, =
struct mddev *mddev, struct r10
>  					      r10_bio->devs[sl].addr + sect,
>  					      s) =3D=3D 0) {
>  				atomic_inc(&rdev->nr_pending);
> -				success =3D sync_page_io(rdev,
> -						       r10_bio->devs[sl].addr +
> -						       sect,
> -						       s<<9,
> -						       conf->tmppage,
> -						       REQ_OP_READ, false);
> +				success =3D sync_page_io_at(rdev,
> +							  r10_bio->devs[sl].addr +
> +							  sect,
> +							  s<<9,
> +							  conf->tmppage,
> +							  REQ_OP_READ,
> +							  choose_data_offset(r10_bio, rdev));
>  				rdev_dec_pending(rdev, mddev);
>  				if (success)
>  					break;

[Severity: Medium]
Can choose_data_offset() return a stale or torn rdev->data_offset when
racing with end_reshape()?

handle_read_error() calls freeze_array(conf, 1) around fix_read_error(),
which does not block end_reshape() in the sync thread.
choose_data_offset() reads conf->reshape_progress and rdev->data_offset
without conf->device_lock, READ_ONCE(), or an smp_rmb() paired with
end_reshape()'s smp_wmb():

CPU0 (fix_read_error)               CPU1 (md_do_sync)
choose_data_offset()
  [speculatively loads old
   rdev->data_offset]
                                    end_reshape()
                                      md_finish_reshape()
                                        rdev->data_offset =3D new_data_offs=
et
                                      smp_wmb()
                                      conf->reshape_progress =3D MaxSector
  conf->reshape_progress =3D=3D MaxSector
  return old rdev->data_offset      <-- reads stale data, overwrites copies

On weakly-ordered architectures (or if the compiler hoists both loads),
fix_read_error() can read stale data from the old offset for an
already-reshaped block and write it over live copies.  In addition,
sector_t is 64 bits, so unlocked reads racing with plain 64-bit stores in
end_reshape() can tear on 32-bit architectures.

Calling raise_barrier() / lower_barrier() around the metadata switch in
end_reshape() (or synchronizing with a lock or seqlock) would serialize
this with fix_read_error() and normal I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D6
