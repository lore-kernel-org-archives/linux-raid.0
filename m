Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934139;
	b=Cjoh2NvWPCwsIZH458gZE0F4iY726sXDCI+wfnkL8OaNZUVatOmGlJF7KtWvIDsW73fn
	 pww5T5J8TohRcLeVL01yKQaQ2IoJmP8GUKgRacEojxkBFgdy+E/8PM/4QlOD/j5CS5mSy
	 vXFIiSxCgils+2uXwFQ0tghvyFX4vM2zmkG0GOudsrKBSjM/mWjLPCWBsRaOVFtSM/jo8
	 jeSfmYNeV1ruJMVvKiCRj3B957F/pETLSnCW58sQnELJHAg80mXRVpM5PyykipR88EKLP
	 DISZUqyH2LXnsIQnaZxirUNDvA8vMO8SF4XHMxz0jJhTJu9xsRROd1K/gbJmJFIpqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934139;
	h=DMARC-Filter:DKIM-Signature:Cc:To:Message-Id:
	 Content-Transfer-Encoding:Reply-To:From:Subject:User-Agent:References:
	 In-Reply-To:X-Original-From:Date:Mime-Version:Received:
	 X-Lms-Return-Path:Content-Type;
	bh=6sasA2k7ddisIa5FAD9e5ycGHIZb+wPz5224YWiEexQ=;
	b=S3Yp4kDvufk01VRVPOF++HszDcl0VCofP1d2zp3yNVGyXD7zb0hjzyc1KX2kD4TP1V6z
	 iLx91JFyZAA0vV3Z5UzOo60T+C3RSAGwl/fVPVj3cjW0eHmskf9BdlB+e8+sQaY+yU2/y
	 xlobE1nMcwlAFFnt4HDOz/vlcYbRoey7Ihn1sw0vnUMQl5vhHc/gSif7tZhn4nquOcPT2
	 Xxw5J92p82WchUiwFl983OrjVhfeEKgYM8IyN/UgBbfyjsSEIfBirKlFNP4vG/jibKOPF
	 z35yqVTWgNp7hlR/QfQMFlk61JXazyjwcFZkPn/YnXn74rT11lMOhsEwUahM332OPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=cliGTQcG;
	arc=none smtp.remote-ip=209.127.231.45
Received: from va-2-45.ptr.blmpb.com (va-2-45.ptr.blmpb.com [209.127.231.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93231606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 06:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93231606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=cliGTQcG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795934133;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=6sasA2k7ddisIa5FAD9e5ycGHIZb+wPz5224YWiEexQ=;
 b=cliGTQcGsmHeAgp1UUPlerhthfctiiWDjrrylbXVNfRzm0+Pq0rKkcVNhvECwo5RhPmcyC
 z6M2KFan7kHgRRfFEQ4cyqtd/EnvQ5q867PPmEpoTLo46rcn9t5+BfBpFgUeo/KxaWfKsB
 BmMDzb4A86PRcfGt6qQnXg58yqXaiJstnyfJ0KUfBYtBIkGg57ZqZUF5twrHeIloEUZktu
 YUlknUjENx1UtiNm2CS8sNcfdb5IiFDQ2Pc7/9Trp0c9qUBvrwtoiJx2ISJGwiWfdN/EHt
 Nnu3Lc17CsfQsOwFSuvmHOx6JzEICoZbc+1JceNWlMHlXHfGalfucTY4bSjofA==
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"NeilBrown" <neil@brown.name>, "Mariusz Tkaczyk" <mtkaczyk@kernel.org>, 
	"Kenta Akagi" <k@mgml.me>, <linux-raid@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Message-Id: <40d81b93-e71e-4ed3-894c-bcaa4985b7a9@fygo.io>
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH 4/8] md/raid1,raid10: fail held writes that no working device has
User-Agent: Mozilla Thunderbird
References: <20261127003231.1180197-1-mc@raidlab.org> <20261127003231.1180197-5-mc@raidlab.org>
In-Reply-To: <20261127003231.1180197-5-mc@raidlab.org>
X-Original-From: yu kuai <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 14:35:28 +0800
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 06:35:32 +0000
X-Lms-Return-Path: <lba+26b0bc7b5+9d93ea+vger.kernel.org+yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8

Hi,

=E5=9C=A8 2026/11/27 8:32, Miroslav Cimerman =E5=86=99=E9=81=93:
> With a bad block log, a failed copy is recorded as a bad block, and its
> device stays in the array. If the superblock write then fails on the
> device with the good copy, md marks that device faulty while the write
> is held. The write still completes with success, although no working
> device has its data, and reads of it return EIO.
>
> Check at release that a working device has all of the write, and fail
> the write otherwise.
>
> Fixes: 55ce74d4bfe1 ("md/raid1: ensure device failure recorded before wri=
te request returns.")
> Fixes: 95af587e95aa ("md/raid10: ensure device failure recorded before wr=
ite request returns.")

Same as patch 3, device can be faulty at any time. And What's the problem h=
ere?

> Cc: stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
>   drivers/md/raid1.c  | 28 ++++++++++++++++++++++++++++
>   drivers/md/raid10.c | 34 ++++++++++++++++++++++++++++++++++
>   2 files changed, 62 insertions(+)
>
> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 88bbe81c7798..fcdbccf6e368 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -2572,6 +2572,26 @@ static void handle_write_finished(struct r1conf *c=
onf, struct r1bio *r1_bio)
>   	}
>   }
>  =20
> +/*
> + * A device that is In_sync, not Faulty and has no bad block in the rang=
e
> + * of the write was not skipped and did not fail, so it has the whole wr=
ite.
> + */
> +static bool raid1_held_write_has_copy(struct r1conf *conf,
> +				      struct r1bio *r1_bio)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < conf->raid_disks * 2; i++) {
> +		struct md_rdev *rdev =3D READ_ONCE(conf->mirrors[i].rdev);
> +
> +		if (rdev && test_bit(In_sync, &rdev->flags) &&
> +		    !test_bit(Faulty, &rdev->flags) &&
> +		    !rdev_has_badblock(rdev, r1_bio->sector, r1_bio->sectors))
> +			return true;
> +	}
> +	return false;
> +}
> +
>   static void handle_read_error(struct r1conf *conf, struct r1bio *r1_bio=
)
>   {
>   	struct md_rdev *rdev =3D conf->mirrors[r1_bio->read_disk].rdev;
> @@ -2649,6 +2669,14 @@ static void raid1d(struct md_thread *thread)
>   			if (!mddev_is_dm(mddev) &&
>   			    test_bit(MD_BROKEN, &mddev->flags))
>   				clear_bit(R1BIO_Uptodate, &r1_bio->state);
> +			/*
> +			 * Fail the write if no working device has it now.
> +			 * Skip write-behind writes: they completed already,
> +			 * and nothing pins their rdevs.
> +			 */
> +			if (!test_bit(R1BIO_Returned, &r1_bio->state) &&
> +			    !raid1_held_write_has_copy(conf, r1_bio))
> +				clear_bit(R1BIO_Uptodate, &r1_bio->state);
>   			if (test_bit(R1BIO_WriteError, &r1_bio->state))
>   				close_write(r1_bio);
>   			raid_end_bio_io(r1_bio);
> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index a38b95585e35..838ae71205c1 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -2837,6 +2837,37 @@ static void handle_read_error(struct mddev *mddev,=
 struct r10bio *r10_bio)
>   	allow_barrier(conf);
>   }
>  =20
> +static bool raid10_rdev_has_copy(struct md_rdev *rdev, sector_t addr,
> +				 int sectors)
> +{
> +	return rdev && test_bit(In_sync, &rdev->flags) &&
> +	       !test_bit(Faulty, &rdev->flags) &&
> +	       !rdev_has_badblock(rdev, addr, sectors);
> +}
> +
> +/*
> + * A device that is In_sync, not Faulty and has no bad block at the copy=
's
> + * address was not skipped and did not fail, so it has the copy. Check t=
he
> + * replacement too: a finished replacement stays in its slot until moved=
.
> + */
> +static bool raid10_held_write_has_copy(struct r10conf *conf,
> +				       struct r10bio *r10_bio)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < conf->copies; i++) {
> +		int d =3D r10_bio->devs[i].devnum;
> +		sector_t addr =3D r10_bio->devs[i].addr;
> +		struct md_rdev *rdev =3D READ_ONCE(conf->mirrors[d].rdev);
> +		struct md_rdev *rrdev =3D READ_ONCE(conf->mirrors[d].replacement);
> +
> +		if (raid10_rdev_has_copy(rdev, addr, r10_bio->sectors) ||
> +		    raid10_rdev_has_copy(rrdev, addr, r10_bio->sectors))
> +			return true;
> +	}
> +	return false;
> +}
> +
>   static void handle_write_completed(struct r10conf *conf, struct r10bio =
*r10_bio)
>   {
>   	/* Some sort of write request has finished and it
> @@ -2963,6 +2994,9 @@ static void raid10d(struct md_thread *thread)
>   			if (!mddev_is_dm(mddev) &&
>   			    test_bit(MD_BROKEN, &mddev->flags))
>   				clear_bit(R10BIO_Uptodate, &r10_bio->state);
> +			/* Fail the write if no working device has it now */
> +			if (!raid10_held_write_has_copy(conf, r10_bio))
> +				clear_bit(R10BIO_Uptodate, &r10_bio->state);
>   			if (test_bit(R10BIO_WriteError,
>   				     &r10_bio->state))
>   				close_write(r10_bio);

--=20
Thanks,
Kuai
