Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625918;
	b=Sz+EgpVTKglP8DMj2ix/pzr2Pda0LvJrTR5WEQlfoRYvc1nz1bTOQpW2RIWYuWOiDaMv
	 jDOON6VU3Yr0gwXF5/8HEfFWQ/CzYbQp8kM92ExJieSTUrvFkciq1lwyhS9LsjlyTMP6N
	 ofTx3zltaRia6uwMdEfpvXVwV3IbaxBx7zNbQlVvfJdHxD7Gr98l/Jwm9JtMVR3d6wQ28
	 dQofLYScYnpvEnmFKDyqTvBsyNaBh4FwmV9RaQvgicW05uUIOuoAQuOzK4FRQibqCV1Et
	 Wa/Ux7XyXrmykj+6Juj1bK16okXRqKzA7zirtNfhcl9mpBZemhsHJL8EEky39YC2ZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XCd6/P4jsO3YzcUEMC3rQdHB5smVPnDIHeDDv2FD4lQ=;
	b=noJfE90U2Eeq+jEF/4NQjtz2+zQi1p02HNQs56WFcTYvim0oeLRPV/T4DJp85wCr0E02
	 JppZOT/V4JKxSwQgCqcZvC61tZ96kbldos8YH4XMMjTczQHGuRiFhQrfZMk1LC/FhnYhc
	 9zyAcSIjx0j8G6M/3+98DTrJSQlgEFn9MAj7hcj3vHjaV459+A7IakBlJVqAwI4XBemE3
	 rEN/fBsoKClaB2EeMgzs45DNS7ZmkU4EhMyziMf5nNbPo+sLFcNYwK4+aWO5uGn6HIulz
	 XVFHXo+ag6geL+t6SuuahmTQurWCfKTgHUdLMgrqBX8ZadjjEDE1Z4z3efCFmwBpNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSBk4RPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A62B606A31F
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 10:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSBk4RPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920A11F000D9;
	Wed, 30 Dec 2026 10:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625917;
	bh=XCd6/P4jsO3YzcUEMC3rQdHB5smVPnDIHeDDv2FD4lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSBk4RPH6UmLaERi7iKxL2IZT6Tn+euZyOQT+9pg3mEUyAQfUPjOaQuTp3RnwiVI5
	 WU28FtLpIgVJTXbrvM+9yzrfph8yz6ZBn6YkTNZbCY/yU62R8ncivYGEdRyJPH+Mvm
	 Pl8LqBbnMf5wEiWDY7RNS/hdHf/M7kLj6Ra4uY/FTiCO/fVPpdJ2itu8uQKOcsXJ6F
	 HCl12MID6RXNXLSloJPpjCAM5vGOzUM23/YWS2fS4YQopr1gXxXdgy3OpevFUNjJfR
	 JKOxssafp8RzgutibcAB3TJQXmu2l2YubwUBotPfmReqDlFjortuRsxCOq6y9AQrlG
	 PQkT4i0ebydzg==
Message-ID: <sashiko-outbox-292680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/14] md/raid10: fix wrong data offset for frozen
 reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261230095643.801655-6-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
 <20261230095643.801655-6-dayou5941@163.com>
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
Date: Wed, 30 Dec 2026 10:18:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: missing READ_ONCE() and smp_rmb() in
  choose_data_offset()
--

commit 209211dbfb6fe372ab08a94bfa1155f330f03327
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for frozen reshape

This commit updates choose_data_offset() to check
conf->reshape_progress =3D=3D MaxSector alongside MD_RECOVERY_RESHAPE before
returning rdev->data_offset, so that I/O to already-moved blocks keeps
using new_data_offset when a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index ce768771e1bfb..245f797abbf54 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1067,7 +1067,10 @@ static void unfreeze_array(struct r10conf *conf)
>  static sector_t choose_data_offset(struct r10bio *r10_bio,
>  				   struct md_rdev *rdev)
>  {
> -	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
> +	struct r10conf *conf =3D rdev->mddev->private;
> +
> +	if ((!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) &&
> +	     conf->reshape_progress =3D=3D MaxSector) ||
>  	    test_bit(R10BIO_Previous, &r10_bio->state))
>  		return rdev->data_offset;
>  	else

[Severity: Medium]
Can choose_data_offset() read a stale rdev->data_offset due to missing
memory ordering and READ_ONCE() on conf->reshape_progress?

end_reshape() updates rdev->data_offset via md_finish_reshape(), issues
smp_wmb(), and sets conf->reshape_progress =3D MaxSector, then
md_reap_sync_thread() clears MD_RECOVERY_RESHAPE without suspending I/O
or raising the RAID10 barrier.

Normal I/O calls choose_data_offset() without conf->device_lock, where
test_bit() is unordered and no smp_rmb() orders the checks against
reading rdev->data_offset:

CPU0                                CPU1
                                    choose_data_offset()
                                      /* hoisted or speculative load */
                                      off =3D rdev->data_offset  (stale)
end_reshape()
  md_finish_reshape()
    rdev->data_offset =3D new
  smp_wmb()
  conf->reshape_progress =3D MaxSector
md_reap_sync_thread()
  clear_bit(MD_RECOVERY_RESHAPE)
                                      !test_bit(MD_RECOVERY_RESHAPE)
                                      conf->reshape_progress =3D=3D MaxSect=
or
                                      return off  <-- wrong disk offset

Either compiler hoisting of rdev->data_offset or speculative load
reordering on weakly-ordered CPUs can return the pre-reshape offset for
an already-moved block, directing I/O to the wrong physical sector.

The unmarked load of conf->reshape_progress is also a data race with
clustered check_sb_changes() -> raid10_update_reshape_pos() and
raid10_start_reshape(), which update conf->reshape_progress while
MD_RECOVERY_RESHAPE is still clear.

Using READ_ONCE(conf->reshape_progress) and an smp_rmb() before reading
rdev->data_offset would pair with end_reshape()'s smp_wmb(), matching
use_new_offset() in drivers/md/raid5.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095643.8016=
55-1-dayou5941@163.com?part=3D5
