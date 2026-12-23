Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020623;
	b=qDRya64TPclrCyJM/AicgimFxobfvjKuDfIr0IC+6YWGPPZDdNCLLNpIzA/smzkCdY6p
	 rlqBNKKx6NTe26v2zB4lMKUq55TqhHhEQLjtUxbCb+xUU/2AYlZVLxzxsh0R9EP9CYiDO
	 aiPvLI5bmhXHl/PeFsQ6A6zQQzw3sopYWH1UylYSnIf/kxICwdTtIveRMdjLaDgya481n
	 NU+3BXZgwXhy/qVGi/zxeqApvSMrgMSUodviwyUJMd6V5JH1kfTktG/CP714ekJ6YN8Jz
	 dFdNcNBVPwmuQAC9vHX+11Czn+yymmQDTohl4RwnkSZGLl7K95ZQC9/cuoueMmBa6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SiMJZSlzCI7fAkMvHhSxKeoIrYSgIc34t1jX4r3vYmM=;
	b=GaUJMNJpJ5c+gLDwKNtb4HxGHF64jKWP2nwWc61tx1H/vCV063esr1rFJqTig0y6aANB
	 jQdqqCrE+a0+qiGw4+8ohAGFLcXyjsiJZi0Jp+6bUDk/Hrbb+EDbX3DIe1TRa+KbwjQla
	 w5KprtSKM7tBmM3EPRrCGICI8fsqH4l+HoOf5UXa7ggfKKQpRKqOmfYbUWE3eKJuiBiQm
	 krlytuhA8V86Vi8sHssl3qd/AWWDzmXu9W/WqCEnJx4wDt+JKNo5DvY0gSzw54WconJfV
	 su3z7zn7mBQvXjtn8nT04wPMMSK8QQ7/qKQfLHQ7cEGK+SYeeEdrWEdA7HWio8qDGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ3U+Hkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F751606A31A
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ3U+Hkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32F01F000D9;
	Wed, 23 Dec 2026 10:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020623;
	bh=SiMJZSlzCI7fAkMvHhSxKeoIrYSgIc34t1jX4r3vYmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NZ3U+HkbI4jYntpxCyEIyirfsgC5R+x9a34B2OWSrkKvXX6d8bngIRSAoZslHVgA5
	 /DTYkqnfE5NFf7QHVnsV0grUaOOmUbtL0XMSx7vtBw35bn29XbvPR8MMQW9HYq2cxy
	 TpLzwKR8THYExINkx7KL2EGbSFLcd5+SWdDOmggIs7gic4f1NCpOUQsW1DUF3W8Fi+
	 hQEMGAlDVQ/nYlVbUS6M0Ojc08ZQwsyPrB7jO7MD9VvlSG1jNIHnNCp1aBCq0iA5zp
	 kUBSi5Xo+tDjLpWPAuvhJ9avgNVbr02ra6qO2R1vPn85CAksvHfa7IfGp5jU3e9q7i
	 NINhMRkHiGwAQ==
Message-ID: <sashiko-outbox-285894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] md/raid10: checkpoint reshape before write when
 reshape is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-4-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-4-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:10:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: frozen-reshape straddling bios trigger SB write
  storm and wrong layout
--

commit e99f70d1586cba3e101dae135aff9e28068c23b0
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: checkpoint reshape before write when reshape is frozen

This commit changes raid10_write_request() to test
conf->reshape_progress !=3D MaxSector instead of MD_RECOVERY_RESHAPE
before checkpointing mddev->reshape_position on writes to the reshaped
region.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..107fe84ac86b2 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1344,7 +1344,15 @@ static bool raid10_write_request(struct mddev *mdd=
ev, struct bio *bio,
>  	sectors =3D r10_bio->sectors;
>  	regular_request_wait(mddev, conf, bio, sectors);
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
> +	/*
> +	 * A write between reshape_safe and reshape_progress lands on the
> +	 * new layout. Checkpoint reshape_position first, otherwise a crash
> +	 * can restart reshape from the old position and overwrite this
> +	 * write. Check conf->reshape_progress instead of
> +	 * MD_RECOVERY_RESHAPE, since the latter is cleared once the sync
> +	 * thread is stopped, while the reshape is not finished yet.
> +	 */
> +	if (conf->reshape_progress !=3D MaxSector &&
>  	    (mddev->reshape_backwards
>  	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
>  		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)

[Severity: High]
Can a write bio straddling conf->reshape_progress while reshape is
frozen trigger a synchronous superblock write on every write?

reshape_request() advances conf->reshape_progress in RESYNC_SECTORS
steps, so a frozen reshape often stops mid-chunk.  Because
MD_RECOVERY_RESHAPE is clear, mddev_bio_split_at_reshape_offset() and
regular_request_wait() both pass a straddling bio through unsplit.

Once conf->reshape_safe equals conf->reshape_progress, the range check
still holds for bi_sector < conf->reshape_progress < bi_sector +
sectors.  Each straddling write then triggers a synchronous superblock
update under wait_barrier(conf), and clustered MD can hang on sb_wait.

Updating mddev->reshape_position inside an unsplit bio also trips
WARN_ON_ONCE in llbitmap_map_previous() via md_account_bio().
Meanwhile, raid10_find_phys() chooses conf->prev or conf->geo from
r10bio->sector alone, mapping the tail to the wrong layout.

Splitting bios at conf->reshape_progress whenever
conf->reshape_progress !=3D MaxSector would prevent straddling bios from
reaching raid10_write_request() and raid10_find_phys().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D3
