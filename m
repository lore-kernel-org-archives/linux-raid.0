Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512374;
	b=jKiBXWGp5wNgpQn/4FaSnnRFFvao0RMYxJLPYgb9m7FddC2yeCEmn5BEGsnu7Y2A0og4
	 5fc/iq7fBEhAm8uKcXUQklxagE8ZO0E9LvDlQQygyGFKH5iMovC+MSEksv+QZfFLhUstj
	 kE3ZmFjfYugOIHJJ4NLEqXQJcJ95BOULwUkMfTkIeyqV8xefcd1fI88tIgtLNEcSwrfzF
	 hUBUmmojNjpb1U5FYxda21PWBUWlbHcsQl7c5TSBhKD25lhyO5/Q4I+uRPQJmu2XPEJ9x
	 n9PnkB/gQcWburEo2hqejRpYIwrQZ5PKUxCS9EiQqlU9ykav49gO1/HLEHs9X3seVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/MXRhHOHMzLpUWZlXHKwtiauDHQay8To5uTyrQBngY8=;
	b=D65sTfIg4GojddpiVnDoeLwLQzNotekNX1P0DX6p3ZGXLBjAAc7dSL0SZr1j5N7sD38L
	 jEdwcJ/13z3WR5Y03mxwhL5zJPDNK7MfRhDgSYA8CmhcNiWwFqFltw9iZ3g4BxJMN1wLy
	 8MW3vxFcmRtLtLSyNGJJ6AAbqA3/YdbhGebILPI2L8vtJs1Jzvyc/cM5Ijzgnut77IXX9
	 BNH98Ib+Baj+mq6wjpndgQcdFdjV7Fd76qZ4AytbSsqP2AyL6hGfs+u/hPWHR/9821yni
	 U4x1kko5gIoWugcOnJFFWWPTcfzIQHRCHxF4G9nLAE5RhBAh8lt0Ju3GMw+QB2FGQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCB6kLd5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E5D606A68E
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCB6kLd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3791F000DA;
	Tue, 29 Dec 2026 02:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512374;
	bh=/MXRhHOHMzLpUWZlXHKwtiauDHQay8To5uTyrQBngY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCB6kLd5Ui3kqC96iCfD3p3GrHI+fdGEm3BBEOMN57wjf9KBZx//+pwqcBMK5WYnL
	 JtzC+GLsvtEZO4kwgnOKBf8pkHDC1zwRRRvGIb4ML+deWfxp374fvfrozhdPEs+l79
	 rcHROiUOvO5D4V5j4jCbDLMNs5TUbdho4kw0pEcu69TPxX2dBqLeUIOs+UBaTM+sfO
	 W7EdBsPa7gdqYeFKiZ7vZRS6JwwOEmGPJ+92w0D5fISaTTWiQctWqNYbgkNJWqttj0
	 eROElNt5Mo8S1F1CGhTaYPwctyU0m/FISsFtNC8lijNNPgqriXt/3SnltY110CxEtY
	 Mz+tfbT13oEkQ==
Message-ID: <sashiko-outbox-291104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/14] md/raid10: fix wrong data offset for frozen
 reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229021733.3418651-6-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229021733.3418651-6-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:46:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: missing READ_ONCE() and smp_rmb() in
  choose_data_offset()
--

commit 28bf134247c014a49a4a50881adf8f8a7a932e71
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for frozen reshape

This commit changes choose_data_offset() to return rdev->data_offset only
when R10BIO_Previous is set or when both conf->reshape_progress is
MaxSector and MD_RECOVERY_RESHAPE is clear, so that already-moved blocks
continue to use rdev->new_data_offset while a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index b90cf7fe50f58..492136f2e0f67 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1067,8 +1067,11 @@ static void unfreeze_array(struct r10conf *conf)
>  static sector_t choose_data_offset(struct r10bio *r10_bio,
>  				   struct md_rdev *rdev)
>  {
> -	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
> -	    test_bit(R10BIO_Previous, &r10_bio->state))
> +	struct r10conf *conf =3D rdev->mddev->private;
> +
> +	if (test_bit(R10BIO_Previous, &r10_bio->state) ||
> +	    (conf->reshape_progress =3D=3D MaxSector &&
> +	     !test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery)))
>  		return rdev->data_offset;
>  	else
>  		return rdev->new_data_offset;

[Severity: Medium]
Can choose_data_offset() return a stale rdev->data_offset when racing with
reshape completion?

At reshape completion, end_reshape() updates rdev->data_offset via
md_finish_reshape(), issues smp_wmb(), and sets conf->reshape_progress to
MaxSector under conf->device_lock, before md_reap_sync_thread() clears
MD_RECOVERY_RESHAPE.  Neither path raises the raid10 I/O barrier.

Normal I/O such as raid10_read_request() calls choose_data_offset() without
conf->device_lock.  It reads conf->reshape_progress without READ_ONCE(),
checks MD_RECOVERY_RESHAPE with an unordered test_bit(), and has no
smp_rmb() before loading rdev->data_offset.

CPU0                              CPU1
raid10_sync_request()             raid10_read_request()
  end_reshape()                     choose_data_offset()
    md_finish_reshape()               load rdev->data_offset  <-- stale
      rdev->data_offset =3D ...
    smp_wmb()
    conf->reshape_progress =3D
      MaxSector
  ...
md_reap_sync_thread()
  clear_bit(MD_RECOVERY_RESHAPE)
                                      conf->reshape_progress =3D=3D MaxSect=
or
                                      !test_bit(MD_RECOVERY_RESHAPE)
                                      return stale rdev->data_offset

Because the branch gives only a control dependency, a weakly-ordered CPU or
the compiler can hoist the load of rdev->data_offset ahead of the checks,
directing I/O for an already-moved block to the wrong sector.

Reading conf->reshape_progress with READ_ONCE() and placing smp_rmb() (or
using test_bit_acquire() on MD_RECOVERY_RESHAPE) before reading
rdev->data_offset, matching use_new_offset() in drivers/md/raid5.c, would
pair with end_reshape()'s smp_wmb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D5
