Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416703;
	b=Krlo6zipEslwMSIxL0P0xCbg1Sc3qWzDvWiDn8gogKFqaFmNk7iUUbrcfNlcmPX2rfW3
	 cwNQnH4O/s6g4d6KGFR/Y4WV1qINLkdDFNdMwCJLm2FgEwbJGaWqTmjovsMeIZMiBcwkP
	 0BHwpXhjrUQD8oyhVj1hKoIX034C7Eo+IsEk3UDbd1Vezc1mR6q65RbJ6SUDpjTzHux+b
	 4gf+mOyhAZ8gzqAJVKpuBecgO3EQxMn4tHGMpxEO/XAbU0V+kot/2+S9sLqf6nOsukv0N
	 nbJ1K0h9lo1Y6E0IiZUonNce5l6uVEMCCwcKwX6qmGb25Ng5GtYiAeTANFzcZL9epOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gA2bZxNLaomgyOeox5Gv0nIGe52GfVWqBxFaSomk9z0=;
	b=ya+NVi6GWRc1drhw6cV850xYADmHLnLC3lX7oyO/mK3+JnLrYKUsjco7wDRGM9X6xQpB
	 24llsFnrAyRkKNT2chEYq2LbzsbIyt86v59auKMmjGhOBpjSkd25iMvsJciOiGeTrNceT
	 /AJZ97r/dgNyZU3gqL6fm6qT8YSBSp3CFVXXPymJRfbUjf0W0pxmvKu3JgHRGl0nJXVrn
	 o9HQLsLyNGdlDmQWnOYrR0VmoRudWxTSlXgWVHfKZUWt/KgmDICIlZqo7T23P1DMOWLim
	 hcJxVfvEUb5i55jhlitg57XXopv1vbqDC6fEJUDKHsk5m4Loz89uhMdHZcaVm2PFTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLLFJPok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F80606A33E;
	Wed, 16 Dec 2026 10:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLLFJPok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53B1C1F00936;
	Wed, 16 Dec 2026 10:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416703;
	bh=gA2bZxNLaomgyOeox5Gv0nIGe52GfVWqBxFaSomk9z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLLFJPokUTHvFvxC4O5KT0Y4jZiSZ39q8Bwk1aWlXbJ2y50TS7zUYvNFmuobCVZjx
	 rz8Mzp8cSSgxWCGw3jPUfJtHPXcJok8mK7R+PQeB8ZLHX6L5kvFpCt+YXbEX6wrw0g
	 FErYRZnKuEKQOIheynpi5fIqX2xompSWlmeWZKMY+yvJERvfkIKGhpfUtsZ7P287ub
	 K1s7RVS303evREt1o70aT7DFCUeqMti7F7jI4p559a3MQR3q4oZjSKGADMsf83Qh1C
	 WUXZZ/UUOUOeI01QA0eyyZaGLAk8xXtuzYnNw4joDzEmQYhBSNvDqda38ev8sUzpNL
	 G3PRaNSs08OBg==
Message-ID: <sashiko-outbox-272746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 01/19] md: cleanup pers->prepare_suspend()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <e2d3dbac7359878caf187380f47220c5e2cae947.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <e2d3dbac7359878caf187380f47220c5e2cae947.1797408897.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:25:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid5: premature prepare_suspend() removal reintroduces
  suspend deadlocks
--

commit a80582a4ffad3f892cb596689b2aca5bb2be424d
Author: Yu Kuai <yukuai3@huawei.com>

md: cleanup pers->prepare_suspend()

This backport removes pers->prepare_suspend() from md_personality and
mddev_suspend(), drops raid5_prepare_suspend() and the reshape bailout in
make_stripe_request(), and removes the sb_wait wakeup from md_do_sync().

Link: https://lore.kernel.org/r/20231016100240.540474-1-yukuai1@huaweicloud=
.com

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index d7fb94e14d671..860131166997b 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -463,13 +463,6 @@ void mddev_suspend(struct mddev *mddev)
>  	set_bit(MD_ALLOW_SB_UPDATE, &mddev->flags);
>  	percpu_ref_kill(&mddev->active_io);
> =20
> -	/*
> -	 * TODO: cleanup 'pers->prepare_suspend after all callers are replaced
> -	 * by __mddev_suspend().
> -	 */
> -	if (mddev->pers && mddev->pers->prepare_suspend)
> -		mddev->pers->prepare_suspend(mddev);
> -
>  	wait_event(mddev->sb_wait, percpu_ref_is_zero(&mddev->active_io));
>  	clear_bit_unlock(MD_ALLOW_SB_UPDATE, &mddev->flags);
>  	wait_event(mddev->sb_wait, !test_bit(MD_UPDATING_SB, &mddev->flags));

[Severity: Medium]
Can removing pers->prepare_suspend() here reintroduce the suspend/reshape
deadlock on 6.6?

Upstream 78b7b13f07a3 ("md: cleanup pers->prepare_suspend()") only dropped
this callback after callers moved off reconfig_mutex to __mddev_suspend()
and md_check_recovery() stopped skipping suspended arrays.  In 6.6, over 20
callers still call mddev_suspend() under reconfig_mutex.

CPU0                              CPU1
md_handle_request()
  percpu_ref_tryget(&active_io)
  raid5_make_request()
    make_stripe_request()
      -> LOC_INSIDE_RESHAPE
    wait_woken() on               mddev_suspend()  [holds reconfig_mutex]
      conf->wait_for_overlap        percpu_ref_kill(&mddev->active_io)
                                    wait_event(mddev->sb_wait,
                                      percpu_ref_is_zero(...))
                                      <-- hangs forever

Without the bailout in make_stripe_request() or raid5_prepare_suspend(),
CPU0 sleeps uninterruptibly holding active_io while md_check_recovery()
cannot start reshape because is_md_suspended() is true and mddev_trylock()
fails on reconfig_mutex.

This regression reintroduces the hang from 868bba54a3bc ("md/raid5: fix a
deadlock in the case that reshape is interrupted") and breaks bisectability
across the series until commit "md: wake raid456 reshape waiters before
suspend".

Two permanent deadlocks also remain even at the end of the series because
legacy mddev_suspend() callers still hold reconfig_mutex:

First, if md_check_recovery() sets MD_RECOVERY_RUNNING and drops
reconfig_mutex after queuing sync_work, a legacy mddev_suspend() acquiring
reconfig_mutex before md_start_sync() sees reshape_interrupted() return
false and hangs waiting for active_io while md_start_sync() blocks.

Second, because this patch removes wake_up(&mddev->sb_wait) from
md_do_sync() and the wait loop in raid5_prepare_suspend(), a one-shot
reshape_interrupted() check misses a reshape that aborts mid-suspend (e.g.
via raid5_error()), leaving wait_for_overlap and sb_wait unwoken.

Keeping pers->prepare_suspend() until the remaining mddev_suspend() callers
are migrated off reconfig_mutex would avoid both the bisect regression and
the residual deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D1
