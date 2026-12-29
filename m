Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512087;
	b=ZQ5abTVe3S4mTujDqjXgU2uBy6qCfVWBBo+tfHh9D9c2ELTY0HvW+E7u9Njj4V1V7YtJ
	 T4ea9+vXy/Bo4FYPRY3+RgXl8cd4cwKvisgmyDyujIhjijh8WyGt1bt9nq43rM+U2ZMD8
	 vD5LAyzBYiKPFIaNrQXgLWfmOtq8uayqiD84QXVHdgNTt4PjfiLXV3zZ6WWrmhxRnWIQc
	 ICRzoQpZTX8a+1AVUYAt7w/xL968ZWdkLIVRWBr4GB+0+YVxFu/QYRzrOZLglY06wpvDA
	 kesGmdXdN6mx97N3E8Osv3c2GbR2ZYCiu5R4Wg/4BTl13+Ljcw5G3UMXG0p+f426wdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JLU38gZJBz60r4HwDToU1ZZn83nog7SlJJRt0J9qrg=;
	b=RrutdXrKVQhUjEXhl3a10Yr7rmZt8seGs1EZoPbqALrlslKz+AS+NnSh/v3GOiAb21X6
	 d7+rmNwo7/zN+2fRvCMuxDy66iaC4oXcfQ8l5o5HAxZ3EyH907MdBK/za7zSgltS+ZmZW
	 322jiLw+I8zX7qo4ukB+L9eNN0dRtm3P7gxwolqh/oxJOf0nqBhliB8+lQqIQhHspob8l
	 +PnPAOCc3I5TPNtuoxZRbu5K17EnZTjXhB4BYixgzLABAdJqZ2jOpba9EkFujV7smebNE
	 TS0mVisWeL2gR+7KQwHoI67yn8kS5gNECErLCpfiewLgoMfKK4UIqQQW/QH4JzQuWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyxitjfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1036606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyxitjfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A86A1F000DA;
	Tue, 29 Dec 2026 02:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512086;
	bh=4JLU38gZJBz60r4HwDToU1ZZn83nog7SlJJRt0J9qrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyxitjfEktXBzb/DQCHNIEe+thXNZkL+V8b2EdEVP2/UUczzFAAnjSOjdlmtFEgMm
	 L8sJcUpovKaYsKb+oJuToL6exMeOPJ/6PodTlXZFrzOQRLdZmIyreK/9x5gMMGugD4
	 Rug/vsAGl3JVdFcCymBS6M6AqC91Osl+PKSOfV/xXTJ5oC0nt2bXCfN+P+1F2r5yXB
	 VXePhDpHpiq7aLDK+za8mqHtKeNzbIxWsMia+zIrx6aYeuyi6c4TsGHCQKffHd1e7Q
	 A6zMvacxQAqKaMx0BY152lwC33WcK4dMMWRZeOGODGKpP7JZB7cKvB1P1uZXD/6vc5
	 xOcrj7nWQdH1g==
Message-ID: <sashiko-outbox-291097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/14] md/raid10: reject discard when reshape is
 frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229021733.3418651-5-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229021733.3418651-5-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:41:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: data race reading reshape_progress in
  raid10_handle_discard()
--

commit f6f54b271ec421e5b5f6f254f861dabb1513459d
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: reject discard when reshape is frozen

This commit checks conf->reshape_progress !=3D MaxSector in addition to
MD_RECOVERY_RESHAPE in raid10_handle_discard() so that discard requests
fall back to raid10_write_request() even when a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 62ba8442727af..b90cf7fe50f58 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	unsigned int end_disk_index;
>  	unsigned int remainder;
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (conf->reshape_progress !=3D MaxSector ||
> +	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
>  		return -EAGAIN;
> =20
>  	wait_barrier(conf);
> @@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	 * Check reshape again to avoid reshape happens after checking
>  	 * MD_RECOVERY_RESHAPE and before wait_barrier
>  	 */
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (conf->reshape_progress !=3D MaxSector ||
> +	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
>  		goto out;

[Severity: Low]
Does reading conf->reshape_progress here introduce a data race?

Both checks read conf->reshape_progress without a lock or READ_ONCE()
before testing MD_RECOVERY_RESHAPE.  During an active reshape,
reshape_request() updates it after lower_barrier() without device_lock
or WRITE_ONCE() (and end_reshape() writes it without a barrier):

CPU0                              CPU1
raid10_handle_discard()           reshape_request()
                                    lower_barrier(conf)
  conf->reshape_progress !=3D ...
                                    conf->reshape_progress +=3D ...
                                      <-- data race

Every discard arriving during an active reshape hits this unmarked
concurrent read, triggering KCSAN warnings and potential 64-bit load
tearing on 32-bit architectures (though MD_RECOVERY_RESHAPE masks a torn
value while reshape is active).

Checking test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) first to
short-circuit active reshapes, together with READ_ONCE()/WRITE_ONCE()
on conf->reshape_progress, would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D4
