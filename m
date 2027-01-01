Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770489;
	b=ZL3+j96d2NxWqwi5/X5f1iJfsUO5lOuWCsCtHk16+1eYcEaCIOOvWmYXw8BhYH6XAWeC
	 MdI9vz+TuEVH9S1XoR3AQyJSlD6+0brZ+etFVcDYvz4Xw5VLhW08tSkHbleIFtrTor60q
	 w0B6VvF9icOcLwvUohn5ybYls/jAnRZdGqdQLDu+qnlabmlwyZc55xasT++M19JMoYhIg
	 NQl3MxgOUDNM2dNWFOqXuOdNfYAtIZqXKHYicnVOg4Rlc2d5xgat+ZdbEBMPk8IB2lZ8y
	 OD70BPCEYq87yACiElf0pQqNq0qcWJVE1WYK/mSHJ8QMTve0ZygE2UODwGNnAJavV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iJ1V9dim+AuyeeEhHnrDC6yzKfZRKw6pxdnH90QcQa8=;
	b=R2PhgIN8EqpwXIw41Q+kaG1KllDYMEr0UyPxvitf642By1VFrCkEq9Q7UkOu6a2Q9cru
	 JXeF3qwceb/Jr/Qs7ZSvxZ3rfeiGljqPvLU+s0ThIf2xvaHEWK8XWfPCi2s7fSGHDEmxf
	 +kQJ2Kk37d/ZPPPbr+5meKIcXBA8lTOH47H2p7ajf4OB6DD/Lkfa4v74X4NK7Iu3VscKk
	 OKI8qu7pmVVhsjshFP/y41djlCIVWdinn9U1k5g+K40+rOgilQGfmO6tC/E9gSPcKKPfS
	 wwr5BJlRipFN7CAo1TNiZfgL8rJRsrLrgoh493gzWFOgRzZz5vgikA9m2goVMS2Fp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsQinmwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A6C606A31F
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 02:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsQinmwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8552F1F000C4;
	Fri,  1 Jan 2027 02:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770488;
	bh=iJ1V9dim+AuyeeEhHnrDC6yzKfZRKw6pxdnH90QcQa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FsQinmwXmAa4E5K5eS1Is9Jk6ryBvB5WBIvDhT8/wYBV1lTTXMdwjqixyXVrJ857y
	 Z23E9FK9oNaC8iHwCGO3KkJzLI2xHiQnbWe9s8F+zkJSCLo5gpem5YuGw9bTFVPDli
	 SvOf2dv3uq/TrmveG/XoBDJ26DtPPFe23V3XEEddfT2VfcXe9vI6/we2Bmo83lnZiz
	 807Vz/AJmPgX+PyWuZlEdxHlAlCUrPwsasi1iqGyW9yk2mccjecUGbLb8iRp8MuwbX
	 UMylYRXMJUEyhfDgi2iHx9azYvfkxxIHnYZ5G6qVJIhFnzhPW4qeReDNGFysSuzQqE
	 YfTXQQzeBwqpQ==
Message-ID: <sashiko-outbox-294475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/12] md/raid10: checkpoint reshape before write when
 reshape is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20270101015837.38477-4-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
 <20270101015837.38477-4-dayou5941@163.com>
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
Date: Fri, 01 Jan 2027 02:28:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid10: AB-BA deadlock waiting on sb_wait while holding
  wait_barrier()
--

commit d08134ba8fcb9e09fe26b6aeccaeafd07b5c7212
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: checkpoint reshape before write when reshape is frozen

This commit updates raid10_write_request() to check conf->reshape_progress
and conf->reshape_safe instead of MD_RECOVERY_RESHAPE so that writes to the
reshaped region still checkpoint reshape_position when reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..62ba8442727af 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1344,7 +1344,8 @@ static bool raid10_write_request(struct mddev *mdde=
v, struct bio *bio,
>  	sectors =3D r10_bio->sectors;
>  	regular_request_wait(mddev, conf, bio, sectors);
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
> +	if (conf->reshape_progress !=3D MaxSector &&
> +	    conf->reshape_safe !=3D conf->reshape_progress &&
>  	    (mddev->reshape_backwards
>  	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
>  		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)

[Severity: High]
Can waiting on mddev->sb_wait while holding wait_barrier(conf) cause an
AB-BA deadlock with md_set_readonly()?

regular_request_wait() acquires wait_barrier(conf) (incrementing
conf->nr_pending), and raid10_write_request() keeps it held while sleeping
in wait_event(mddev->sb_wait, !test_bit(MD_SB_CHANGE_PENDING, ...)).
Clearing MD_SB_CHANGE_PENDING requires raid10d to run md_check_recovery() ->
mddev_trylock(mddev) -> md_update_sb(), which needs mddev->reconfig_mutex.

With this change, STOP_ARRAY_RO can deadlock with a concurrent write
overlapping [reshape_safe, reshape_progress).  md_set_readonly() stops the
sync thread (clearing MD_RECOVERY_RESHAPE while reshape_progress and
reshape_safe still differ), takes mddev->reconfig_mutex without suspending
I/O, and calls __md_stop_writes() -> raid10_quiesce(mddev, 1) ->
raise_barrier(conf, 0):

CPU0 (writer)           CPU1 (STOP_ARRAY_RO)     raid10d
                        md_set_readonly()
                          stop_sync_thread()
                          mddev_lock_nointr()
raid10_write_request()
  wait_barrier(conf)
                          __md_stop_writes()
                            raise_barrier()
                            <-- waits nr_pending=3D=3D0
  set MD_SB_CHANGE_PENDING
  wait_event(sb_wait, ...)
  <-- waits for raid10d
                                                 md_check_recovery()
                                                   mddev_trylock()
                                                   <-- reconfig_mutex
                                                       held by CPU1

Before this patch, stop_sync_thread() clearing MD_RECOVERY_RESHAPE kept
writes out of the sb_wait path.  Now the array deadlocks permanently while
holding mddev->reconfig_mutex, blocking all subsequent I/O and array
management.

Should raid10_write_request() drop the barrier with allow_barrier(conf)
before waiting on mddev->sb_wait and re-acquire it afterward?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101015837.3847=
7-1-dayou5941@163.com?part=3D3
