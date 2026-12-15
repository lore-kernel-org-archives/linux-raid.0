Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328928;
	b=3tEMMJ/QRfsk8FVgC+IrIFZ+lTwa7MMTwx7yju0G7exqHgutVb6LTKm3G/U2DQSbbRDn
	 c+ulUX0qY6IekTxX7bDx16uKt21eR7/T3DbTKAtTVAQLZe8UZw1oFmU2oOIrEPiz67Ern
	 iy+hgnAjUBbFTc4dfUB4Y6FzXNNtQXFmC2ubVqNirZ9hsyrJ39N04Un1cvf8ipN61+7RU
	 ItRTj5l1V3dkHj9b0CFyc9BA5Nk1FxaVgFMmnwa52J/7jpirLcmQa6psAGCSw5QYzBUb3
	 F5jDCVfdz6h8WcGjjHwjNY9uYG438+DFtS5ulmKTGKtOrgmuiw2t2jrzl2jUgBLeavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G6DcnJAKjx+vw+dTTC4IebmCCLjZErI5IUUWuAX2k1s=;
	b=yWeRmcEAkKWTNSrpmGEFWrzfylkdwdr1k3bbACF7dOMXRMaAZkn94OXsIu03RWfcRW1x
	 G2TztHr+9Adtqo5KK6crs6+8G+A3cC5nq9SsTjEpo7YXXL7kP/qPD6JGtTTndO0RQk627
	 l01F+6OnBRCvIdkOf98Oqja/xCtocoeG87eIBkOndVRa4xuZM2yOi9kde6xMxGTCDHkTU
	 iFWzdWdKdDRzQ/03Dq0iEayEfyePuRQQFBYIqIe0vtP8XuRih95AjbI1Yn+g8TdkuD2s0
	 FN761Gtsufp+EArR/qH0ainGoFhlp42+b4gf7KtjNDdqbf/CvF5ubP3YpUV8TN4FHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjjcpG6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6EE606A31D;
	Tue, 15 Dec 2026 10:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjjcpG6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F051F01564;
	Tue, 15 Dec 2026 10:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328928;
	bh=G6DcnJAKjx+vw+dTTC4IebmCCLjZErI5IUUWuAX2k1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjjcpG6Z+1lGCcmKmbBtIg2ZHWBv1vu5jMghhsuxWF8FDh+qa/g4J2szNXLaEzok0
	 mSBYu2fXhnjoZvVI2sWgW50aknvvWjwYJUslFz8cLOPNItAiA9Vvco0rWxMbmx/s1+
	 7A/EzUf3XTdfIQOacYPm8uw0i8AUddmMRApYUfocjod8BTGt+XYXBAAzWAX0n7Uxpm
	 1Pwmy9goMEWX1VeT2darmCJzoCvo5w/8yZf5GXAnXd5e6QtDkqAa4jyYlgbguuUODi
	 lBgWE4Bwt3rJPGMS1cItV6Zj0sTPGSoSd6LPjycOIvnBoTxVkxyayRRM/RNZnRG2H0
	 d5BNjDJgJroIA==
Message-ID: <sashiko-outbox-270346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 01/17] md: cleanup pers->prepare_suspend()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:02:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid5: premature prepare_suspend() removal reintroduces
  suspend deadlock
--

commit ffc41b20df6dd323e350cd5e44d6ea7262720468
Author: Yu Kuai <yukuai3@huawei.com>

md: cleanup pers->prepare_suspend()

This commit removes the pers->prepare_suspend() callback from
md_personality and mddev_suspend(), along with raid5_prepare_suspend()
and the reshape-disabled bailout in make_stripe_request().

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
Does removing pers->prepare_suspend() here reintroduce the suspend
deadlock from 868bba54a3bc ("md/raid5: fix a deadlock in the case that
reshape is interrupted")?

In this 6.6 tree, callers like suspend_lo_store() still invoke
mddev_suspend() under reconfig_mutex, and md_check_recovery() still
returns early when is_md_suspended() sees active_io dying:

CPU0                              CPU1
md_handle_request()
  percpu_ref_tryget(active_io)
  raid5_make_request()
    make_stripe_request()
      -> STRIPE_SCHEDULE_AND_RETRY
    wait_woken(wait_for_overlap)
                                  suspend_lo_store()
                                    mddev_lock(mddev)
                                    mddev_suspend(mddev)
                                      percpu_ref_kill(active_io)
                                      wait_event(sb_wait,
                                        active_io =3D=3D 0)  <-- hangs fore=
ver

Without raid5_prepare_suspend() and the bailout in make_stripe_request(),
nothing wakes CPU0 from conf->wait_for_overlap, and md_check_recovery()
cannot resume reshape because is_md_suspended() is already true.  Both
tasks block uninterruptibly forever, hanging array assembly or stop.

Later patches in this series (from commit "md: Don't ignore suspended
array in md_check_recovery()" to commit "md: wake raid456 reshape waiters
before suspend") restore this protection, but dropping it 13 patches early
breaks bisectability; reordering or replacing it directly avoids the gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D1
