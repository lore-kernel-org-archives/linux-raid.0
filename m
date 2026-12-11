Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959054;
	b=O4Npor7HFmBRrsiuxFj0XO7xkyhP2dhnDi5xiFw5kkw7IxlzVrGu58HmxSTamlLtWvjx
	 R3lxSfguyA/sO/DhuHMK+E70piVnhMbeOgXpdu8p6wvFGmGESOwi9y9tzaE/k/hExODPd
	 3pqL7oGpz/mmL6y1RI2JtNi/rlb0ukHwSh9eG6N8QSS/khX6sk9NMRwvVik3ZjL4bfMgw
	 V24sUFhd9dff7uM1kGP8/jahbNuJSzd03ZsYW66arSkGTKWaMWQy2K0WNAX8tnOmFuK3V
	 rs274ipKJM4vbOsgBZQjZMbjmRyM68Hr2Gm1wyG0RrLx7Vs2/a1iw7xZdJD14MthGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959054;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:Mime-Version:Content-Type:To:
	 From:Date:User-Agent:Reply-To:References:In-Reply-To:Message-Id:
	 Content-Transfer-Encoding:X-Original-From:Received:X-Lms-Return-Path;
	bh=jc6l/Xqa71pBJPrMGivw+pAcWovuBnPJ/5etZy0zDys=;
	b=gT3oQ+A6PLj8idrEx+RSQHnFPLLPNpwZXmTQHPeuPdKnOQ5xZ92GvADd4wO96prHru0m
	 CxGY1zXjYV+NSPuUo9GbaLFwk3mutQLNj5EdaNkEX/ZM1Rn6m5m5212A66tySUO9gVqPl
	 JEjfbdKYzad2pSFDbVnTV4/PzV7/HuCbg68W2KG7xTp3zzRvZFTSDao9Lw8KE2inZq7Nb
	 KorFjRqLz9j2h8it/HT+NfYFnvsqCj1cnffrFO1H89goXGbs07oEY+rWstPNx0qUlusnG
	 4zcJXcj7f/srwsY8BhpSSg4jjBtTzJyRWIFcrzCzDEuCcpH1gZRcuhwm0Dayz0f+zWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=AApxyXl5;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE70606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 03:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=AApxyXl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796959042; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jc6l/Xqa71pBJPrMGivw+pAcWovuBnPJ/5etZy0zDys=;
 b=AApxyXl5AgbT5UmA/EaAGbQN1BiRrudkhE/NC9ekgD7y0un7T8NdQuMMJTnxn8SLMEpB6t
 XuTxz/UBfdKZejpuBXB9dwfFEagHIeAfISjaZ4cAV3YEaxTMdcC24gaqycLR4oiCPT17xV
 b0l9OtpDyL3MCTJtYgMMiB2ccUsThWe/gsq49NhvlX234/yliijzEpEv3DafmQaqHUXFy4
 pOS+KTXHiU7KxFfxKFpsAsKntaBs/DSy8xkCxKy1lM1hcNkfGrW8HNppeWIwgn8G75urjZ
 fx66AUAliC9JZysGgjTAIJz3FSsXZUOERORmv+XcoUDlnXLaAUWLHnWf1WYaiQ==
Cc: <stable@vger.kernel.org>
Subject: Re: [PATCH] md/raid1: keep write-intent bitmap dirty until write-behind, copy completes
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Nigel Croxon" <ncroxon@redhat.com>, <song@kernel.org>, 
	<yukuai@kernel.org>, <linux-raid@vger.kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
Date: Fri, 11 Dec 2026 11:17:17 +0800
User-Agent: Mozilla Thunderbird
Reply-To: yukuai@fygo.io
References: <3b82697c-06de-4854-a2be-0832435f7e83@redhat.com>
In-Reply-To: <3b82697c-06de-4854-a2be-0832435f7e83@redhat.com>
Message-Id: <1bd0451a-4611-4636-9e54-6c95d5fc224e@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Original-From: yu kuai <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 03:17:21 +0000
X-Lms-Return-Path: <lba+26b1b6b42+868e7d+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/1 21:08, Nigel Croxon =E5=86=99=E9=81=93:
> When a write-intent bitmap is used together with --write-behind on a
> --write-mostly member, the on-disk bitmap dirty bit (and Events Cleared)
> can be cleared before the deferred write to the write-mostly member has
> actually reached the disk. If a crash or I/O error happens in that=20
> window,
> a later bitmap-based resync (e.g. --re-add) skips chunks that were never
> written to the write-mostly device, silently corrupting data while the
> array reports itself clean and in sync.
>
> Commit cd5fc653381811 ("md/md-bitmap: move bitmap_{start, end}write to md
> upper layer") moved the bitmap chunk start/end accounting into the md=20
> upper
> layer: md_clone_bio() starts it and md_end_clone_io() ends it when the
> master bio completes. For write-behind, raid1_end_write_request() ends=20
> the
> master bio early via call_bio_endio() as soon as the non-write-mostly
> mirrors are done (behind_remaining >=3D remaining - 1), while the
> write-mostly bio is still in flight. That early completion runs
> md_end_clone_io() -> md_bitmap_end() and clears the chunk too soon.=20
> Before
> that commit, raid1 ended the bitmap chunk in close_write(), which runs=20
> only
> once r1_bio->remaining =3D=3D 0, i.e. after every member including the
> write-behind copy has completed.
>
> Restore that ordering for the write-behind case. Add
> md_io_clone->no_bitmap_end so a personality can tell the md upper=20
> layer not
> to end the bitmap chunk in md_end_clone_io(). raid1 sets it when arming
> behind I/O and ends the chunk itself in close_write(), using
> r1_bio->sector/sectors (raid1 has no ->bitmap_sector hook and
> md_account_bio() runs after the request is split, so they match the=20
> clone's
> offset/sectors).
>
> Fixes: cd5fc653381811 ("md/md-bitmap: move bitmap_{start, end}write to=20
> md upper layer")
>
> Reported-by: Yuki Inoguchi <yuinoguc@redhat.com>
> Signed-off-by: Nigel Croxon <ncroxon@redhat.com>
> ---
> =C2=A0drivers/md/md.c=C2=A0 =C2=A0 |=C2=A0 3 ++-
> =C2=A0drivers/md/md.h=C2=A0 =C2=A0 |=C2=A0 6 ++++++
> =C2=A0drivers/md/raid1.c | 31 ++++++++++++++++++++++++++++---
> =C2=A03 files changed, 36 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a802..61ecb21c2781 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -9495,7 +9495,7 @@ static void md_end_clone_io(struct bio *bio)
> =C2=A0 =C2=A0 =C2=A0struct completion *reshape_completion =3D bio->bi_pri=
vate;
>
> =C2=A0 =C2=A0 =C2=A0if (bio_data_dir(orig_bio) =3D=3D WRITE && md_io_clon=
e->sectors &&
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 md_bitmap_enabled(mddev, false))
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 !md_io_clone->no_bitmap_end && md_bitmap_ena=
bled(mddev, false))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0md_bitmap_end(mddev, md_io_clone);
>
> =C2=A0 =C2=A0 =C2=A0if (bio->bi_status && !orig_bio->bi_status)
> @@ -9523,6 +9523,7 @@ static void md_clone_bio(struct mddev *mddev,=20
> struct bio **bio)
> =C2=A0 =C2=A0 =C2=A0md_io_clone->orig_bio =3D *bio;
> =C2=A0 =C2=A0 =C2=A0md_io_clone->mddev =3D mddev;
> =C2=A0 =C2=A0 =C2=A0md_io_clone->sectors =3D 0;
> +=C2=A0 =C2=A0 md_io_clone->no_bitmap_end =3D false;
> =C2=A0 =C2=A0 =C2=A0if (blk_queue_io_stat(bdev->bd_disk->queue))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0md_io_clone->start_time =3D bio_start_i=
o_acct(*bio);
> =C2=A0 =C2=A0 =C2=A0else
> diff --git a/drivers/md/md.h b/drivers/md/md.h
> index 6440da292105..b338368c0307 100644
> --- a/drivers/md/md.h
> +++ b/drivers/md/md.h
> @@ -885,6 +885,12 @@ struct md_io_clone {
> =C2=A0 =C2=A0 =C2=A0sector_t=C2=A0 =C2=A0 offset;
> =C2=A0 =C2=A0 =C2=A0unsigned long=C2=A0 =C2=A0 sectors;
> =C2=A0 =C2=A0 =C2=A0enum stat_group=C2=A0 =C2=A0 rw;
> +=C2=A0 =C2=A0 /*
> +=C2=A0 =C2=A0 =C2=A0* When set, md_end_clone_io() will NOT end the write=
-intent bitmap
> +=C2=A0 =C2=A0 =C2=A0* chunk for this clone; the personality (e.g. raid1=
=20
> write-behind) ends
> +=C2=A0 =C2=A0 =C2=A0* it itself once all member writes have completed.
> +=C2=A0 =C2=A0 =C2=A0*/
> +=C2=A0 =C2=A0 bool=C2=A0 =C2=A0 =C2=A0 =C2=A0 no_bitmap_end;
> =C2=A0 =C2=A0 =C2=A0struct bio=C2=A0 =C2=A0 bio_clone;
> =C2=A0};
>
> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 894efb50c6d5..0cfb9c91aa31 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -445,8 +445,21 @@ static void close_write(struct r1bio *r1_bio)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0r1_bio->behind_master_bio =3D NULL;
> =C2=A0 =C2=A0 =C2=A0}
>
> -=C2=A0 =C2=A0 if (test_bit(R1BIO_BehindIO, &r1_bio->state))
> +=C2=A0 =C2=A0 if (test_bit(R1BIO_BehindIO, &r1_bio->state)) {
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* The write-intent bitmap chunk endwri=
te was deferred for this
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* write-behind request (md_io_clone->n=
o_bitmap_end) so the=20
> dirty
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* bit stays set until the slow write-m=
ostly copy is on=20
> disk.=C2=A0 All
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* members have now completed (r1_bio->=
remaining =3D=3D 0), so=20
> end the
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* chunk here -- the pre-regression end=
 point.=C2=A0 Otherwise the=20
> early
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* behind-write ACK would clear the bit=
 while the write-mostly
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* write was still in flight, silently =
losing data on --re-add.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (md_bitmap_enabled(mddev, false))
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mddev->bitmap_ops->end_write(m=
ddev, r1_bio->sector,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0r1_bio->sectors);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mddev->bitmap_ops->end_behind_write(mdd=
ev);
> +=C2=A0 =C2=A0 }
> =C2=A0 =C2=A0 =C2=A0md_write_end(mddev);
> =C2=A0}
>
> @@ -1453,9 +1466,21 @@ static void raid1_start_write_behind(struct=20
> mddev *mddev, struct r1bio *r1_bio,
> =C2=A0 =C2=A0 =C2=A0if (!stats.behind_wait && stats.behind_writes < max_w=
rite_behind)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0alloc_behind_master_bio(r1_bio, bio);
>
> -=C2=A0 =C2=A0 if (test_bit(R1BIO_BehindIO, &r1_bio->state))
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 mddev->bitmap_ops->start_behind_write(mddev)=
;
> +=C2=A0 =C2=A0 if (test_bit(R1BIO_BehindIO, &r1_bio->state)) {
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Defer the bitmap chunk endwrite to c=
lose_write() for this
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* write-behind request.=C2=A0 Otherwis=
e the md upper layer would end
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* it from md_end_clone_io() on the ear=
ly behind-write ACK,=20
> while
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* the write-mostly copy is still in fl=
ight.=C2=A0 See close_write()
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* and md_io_clone->no_bitmap_end.
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct md_io_clone *md_io_clone =3D
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 container_of(r1_bio->master_bi=
o, struct md_io_clone,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0bio_clone);
>
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 md_io_clone->no_bitmap_end =3D true;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 mddev->bitmap_ops->start_behind_write(mddev)=
;
> +=C2=A0 =C2=A0 }
> =C2=A0}
>
> =C2=A0static bool raid1_write_request(struct mddev *mddev, struct bio *bi=
o,

There are problems for patch format and it's unappliable. Changes looks fin=
e but you need to resend the patch
with normal tabs and unwrapped diff.(looks like this patch is not generated=
 by git format-patch)

--=20
Thanks,
Kuai
