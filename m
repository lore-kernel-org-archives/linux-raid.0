Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205938;
	b=OHS37Vjn3jx4xPtktlOcpWkWCYuKfsN9zje4fcPaUa+yTF3d6x1B5v1KDPunfledv7Hs
	 iy75OZ7/EYldufqHJAVrbmE1LFvSYUUlBYqaq+5n05xcVNlUuoslhpArr0Tunmf+iAaXu
	 Zlmlpiep1wnVUWcyBMznjXN2Z/O5tzJhf6g64WbJvmypP5u9Xl+KYUU2Tz9FRW0pkMnQQ
	 SdvPX+u7FzMKyOMgc3SRjBKRs+fBXcLg2QnTnedjeeL9axyK82nxGLMyVtSp2akrv7zFt
	 HB6loUD4vNKgOixGrEy8k2m4y+Xj8LTFgx9K0YFeQipgilvfQ7h33qyMeIrjY3bGdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IxnTxFb+tMeXTd39iF2MuZpkb9WIlwXNO+rAY0eAUiI=;
	b=Wm/lECnrAiOMuNs3K1o7lfT23srckPGKJHWCLZ8oBacBwUr2LQn+j5evH4w44yvTDBnz
	 IOPHg9hH00+gx5T4M4Y5+ywX3318mX/Sj85k6ZlJWpArl89vSHq1bAsZF3VhVGm0TzIjt
	 FnT1VowL455qZp7gVABveBA4Y8WJ0xtGgog0bKVg22awlmrrhuy6KOaMWBtziVdQj3Az+
	 Rhq6o4TZTCrXCVXC2caMsp2ZXjR9Rq8g1W5V1Q7g29/O6otS5B//PFMidZlAFVsLVeupV
	 4e1U5Rnon66vD+weg/C4HJxIZY7mjLrCPrkLRXabRShZCtHRoybcLuzjaozhmoiuF7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPzl8ZXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5A606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 23:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPzl8ZXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87EA1F00936;
	Sun, 13 Dec 2026 23:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205937;
	bh=IxnTxFb+tMeXTd39iF2MuZpkb9WIlwXNO+rAY0eAUiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EPzl8ZXW/1LCEg8rU9UvKr4rHETO1uCCJvYBYfBuJBi+eZwpexbqhsFfIBZXyBo2m
	 RlvgnBXiCsVU9vT6CiDR1jGP+KSAWsGuBS71I8QQANdpz7LSfXrB4++IBk7puet0oa
	 Z/Ytge9/60n/uRJSrHACJGN+6hVuIgGwVpAAqdrd88bAwhOZxW4GnjC9Au834T+ysZ
	 Kb5VuezkvkapbcdWsCWO/L4j8nZVYM4qlV47N3FE/usu61Aq9Z3NCnm7fb7dGWwl5Y
	 z4eG9uMOBVjfQ0fP6o5avWsX5lNKtLvCfV3ZqdS4R1qpUdJZNGqo+x7QaWVr6m4ihA
	 27Y/Bqr/GefXw==
Message-ID: <sashiko-outbox-267457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] md/raid10: don't take a recovering member as the
 resync source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261213233835.1407453-3-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
 <20261213233835.1407453-3-mc@raidlab.org>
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
Date: Sun, 13 Dec 2026 23:52:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: lockless Faulty/In_sync race in sync_request_write()
--

commit 9cbb43fa0b1d231cf04cc1c4357c4ac6351fd179
Author: Miroslav Cimerman <mc@raidlab.org>

md/raid10: don't take a recovering member as the resync source

This patch adds sync_copy_valid() to prevent sync_request_write() from
selecting an unrecovered member past its recovery_offset as the resync
source, and overwrites such non-Faulty members with the valid source copy
instead of comparing them.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 68f42cad32a59..fc5378a8e8505 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -2292,6 +2292,19 @@ static void end_sync_write(struct bio *bio)
>  	end_sync_request(r10_bio);
>  }
> =20
> +/*
> + * A member that is not In_sync holds valid data only below its
> + * recovery_offset, see read_balance().
> + */
> +static bool sync_copy_valid(struct r10conf *conf, struct r10bio *r10_bio,
> +			    int i)
> +{
> +	struct md_rdev *rdev =3D conf->mirrors[r10_bio->devs[i].devnum].rdev;
> +	sector_t end =3D r10_bio->devs[i].addr + r10_bio->sectors;
> +
> +	return test_bit(In_sync, &rdev->flags) || end <=3D rdev->recovery_offse=
t;
> +}
> +
>  /*
>   * Note: sync and recover and handled very differently for raid10
>   * This code is for resync.

[ ... ]

> @@ -2349,7 +2363,16 @@ static void sync_request_write(struct mddev *mddev=
, struct r10bio *r10_bio)
>  		tpages =3D get_resync_pages(tbio)->pages;
>  		d =3D r10_bio->devs[i].devnum;
>  		rdev =3D conf->mirrors[d].rdev;
> -		if (!r10_bio->devs[i].bio->bi_status) {
> +		if (!r10_bio->devs[i].bio->bi_status &&
> +		    !test_bit(Faulty, &rdev->flags) &&
> +		    !sync_copy_valid(conf, r10_bio, i)) {
> +			/*
> +			 * Not recovered yet: don't compare, write the source
> +			 * to it, unless this is a check.
> +			 */
> +			if (test_bit(MD_RECOVERY_CHECK, &mddev->recovery))
> +				continue;
> +		} else if (!r10_bio->devs[i].bio->bi_status) {

[Severity: Low]
Can sync_request_write() race with raid10_error() on rdev->flags and
misclassify a newly failed In_sync member as unrecovered?

raid10d() drops conf->device_lock before calling sync_request_write(), so
Faulty and In_sync are tested locklessly while another CPU can fail the
member:

CPU0                                CPU1
raid10d() -> sync_request_write()
  !test_bit(Faulty, &rdev->flags)
                                    md_error() -> raid10_error()
                                      spin_lock(&conf->device_lock)
                                      test_and_clear_bit(In_sync, ...)
                                      set_bit(Faulty, &rdev->flags)
                                      spin_unlock(&conf->device_lock)
  !sync_copy_valid(conf, ...)       <-- In_sync clear, recovery_offset =3D=
=3D 0

For a normal In_sync member, rdev->recovery_offset is 0, so
sync_copy_valid() returns false once In_sync is cleared.  On that stripe,
sync_request_write() either skips resync_mismatches accounting during a
check or writes to the Faulty member even when both copies match.

Since raid10_error() clears In_sync before setting Faulty, simply
reversing the two flag checks still leaves a window where both flags read
as clear.  Checking the flags under conf->device_lock would prevent the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233835.1407=
453-1-mc@raidlab.org?part=3D2
