Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329175;
	b=HOMiy9N/Bn0Z7BpyuoeRFef9Zxu5/MU+VjamZQ28p2NYVlTNVfOO0UaHwm5PoEy9yYyA
	 rYJEfV3ngcsXN7KugZyzMAZxIdGcvG2sP40R/OzNRMOcr6Wb73eMyVShUNJDUWPGopj9d
	 USK+jJDzRMbJqjqXkzQ07+NeKtF9ih1dnNM6XVjfspAnjkA8sfQGpboTqhb1tbQmP+fi9
	 SnUgT+4s9W+uMm9nVX5zsfXloBnf2CcKTFb/4h/XGrMk1475XZt21SQgt5Usq5BM/2z6H
	 qUyxwPgdVrSdlm4P53sxThqU+EUy9RwCTSqDfe3XEcQms2uwhWE53xZc/DVQA7sPdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvSOb0xVsXNJuQ8GA6QRveSllEoa543Eh5dSTFC4PvI=;
	b=MypHHfMCLxnBM7r6toWSJf40/FlIrQVEehErnTYHw05zVGzc8AjiElmXEw198I2o5S/V
	 Li3YFTJBo+rH3rU8eOHhpUYRClMlPJJkN+bNA8m09ijcw3y36BXmZub+2fl+5uYQDCEF9
	 Wy1G2bTVx2RjfXHiU9OlgZ0WQgRTQKjRW44qkXRWmF97G/h+LW+IHKA7Gm5DHx9Vfc5/e
	 e8dTZcm7S8DcWBdq1Oudlubh8E9Vi847dgmh8GCARg6T7cV3BSaqqrZoJRU6BrW9jLUPK
	 Cv1CgsURI2Nx7EzlmJ9kmhMM2d6ANJo0F5wgK4mu0bNiV0DAIgMUVJlh23OaMTyj3/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwJjk7Mj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B865606A31D;
	Tue, 15 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwJjk7Mj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705A11F00936;
	Tue, 15 Dec 2026 10:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329175;
	bh=pvSOb0xVsXNJuQ8GA6QRveSllEoa543Eh5dSTFC4PvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IwJjk7MjxAJ1GPva5I2cM/+OE2pSoCyLlHhM60aXOPtt9+JIeyy0C9epfMZylK56q
	 r90NWzSoxaL8SFsMKKthnfibsxpjFlMz7CMZkeO3gW/EyRjwk1ZnBq7IwGjbAVHEHn
	 DrJR0s4RaqCw6AWzoX7kcrfoRthVCXNipM6il0cqIM1lLBABNHm8/NVGjTRRZcFSh0
	 IDuTEWScd91WzVxPorKvsKrsVVKR4uTYxgFOJuIq9Oqqj8UBDSymJTXOIZjnjSw6mb
	 YDkbUgkI1NGSAHsogXJPyZG+4pgcKLhCCKEAWtCNGmZV74Cp8o3XJrMD6tB78Gg5cM
	 Uc9d85diOUXQg==
Message-ID: <sashiko-outbox-270355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 14/17] md: wake raid456 reshape waiters before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-12-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:06:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md: busy-spin livelock in md_handle_request() after
  frozen-reshape resume
- [High] md: md_submit_flush_data() warns and fails flush writes during
  frozen reshape
- [Medium] md: lockless mddev->pers use in __mddev_suspend() races with
  __md_stop()
--

commit 0da56e68b95f755adff2638bb990100e28f2e688
Author: Yu Kuai <yukuai@fnnas.com>

md: wake raid456 reshape waiters before suspend

This commit calls mddev->pers->prepare_suspend() from mddev_suspend() and
__mddev_suspend() when reshape_interrupted() is true, so raid456 IO waiting
on reshape progress can abort and drop its active_io reference before suspe=
nd
waits for in-flight IO to drain.

Link: https://lore.kernel.org/linux-raid/20260327140729.2030564-1-yukuai@fn=
nas.com/

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 5aa34b582c154..3b1b1205ff67d 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -466,6 +466,16 @@ void mddev_suspend(struct mddev *mddev)
>  	set_bit(MD_ALLOW_SB_UPDATE, &mddev->flags);
>  	percpu_ref_kill(&mddev->active_io);
> =20
> +	/*
> +	 * RAID456 IO can sleep in wait_for_reshape while still holding an
> +	 * active_io reference. If reshape is already interrupted or frozen,
> +	 * wake those waiters so they can abort and drop the reference instead
> +	 * of deadlocking suspend.
> +	 */
> +	if (mddev->pers && mddev->pers->prepare_suspend &&
> +	    reshape_interrupted(mddev))
> +		mddev->pers->prepare_suspend(mddev);

[Severity: High]
Can waking raid456 waiters here (and in __mddev_suspend()) trap normal md IO
submitters in a busy-spin livelock once the array resumes?

When userspace freezes reshape and writes md/suspend_lo or md/suspend_hi,
suspend_lo_store() and suspend_hi_store() call mddev_resume() right after
mddev_suspend() while MD_RECOVERY_FROZEN stays set.  After resume,
is_suspended() returns false for read bios and for write bios outside
[suspend_lo, suspend_hi) (or when suspend_lo >=3D suspend_hi), so
md_handle_request() re-enters raid5_make_request().

In 6.6, make_stripe_request() turns every STRIPE_SCHEDULE_AND_RETRY with
reshape_interrupted() into STRIPE_WAIT_RESHAPE without sleeping, and
raid5_make_request() returns false.  For normal md arrays
(mddev->gendisk !=3D NULL), md_handle_request() drops active_io and loops b=
ack
without sleeping or yielding:

drivers/md/md.c:md_handle_request() {
	...
	if (!mddev->pers->make_request(mddev, bio)) {
		percpu_ref_put(&mddev->active_io);
		if (!mddev->gendisk && mddev->pers->prepare_suspend)
			return false;
		goto check_suspended;
	}
	...
}

This pins the submitter at 100% CPU until reshape is unfrozen, causing soft
lockups and RCU stalls on non-preemptible kernels.  Because 6.6 shares
conf->wait_for_overlap instead of a dedicated wait_for_reshape queue,
raid5_prepare_suspend() also wakes and spins unrelated overlapping stripe
IOs outside the reshape window.

[Severity: High]
Can this wakeup cause md_submit_flush_data() to trigger WARN_ON_ONCE and
fail non-empty REQ_PREFLUSH writes with -EIO?

On normal md raid456 arrays without a raid5 journal or PPL, non-empty
REQ_PREFLUSH writes go through md_flush_request() and md_submit_flush_data(=
),
which calls make_request() directly instead of through md_handle_request():

drivers/md/md.c:md_submit_flush_data() {
	...
		if (WARN_ON_ONCE(!mddev->pers->make_request(mddev, bio)))
			bio_io_error(bio);;
	...
}

When mddev_suspend() or __mddev_suspend() wakes a waiting flush write on
conf->wait_for_overlap while reshape_interrupted() is true,
raid5_make_request() returns false.  That fires the warning and fails the
bio with bio_io_error(), which can abort a filesystem journal and force a
read-only remount.

[ ... ]

> @@ -527,6 +537,17 @@ int __mddev_suspend(struct mddev *mddev, bool interr=
uptible)
>  	}
> =20
>  	percpu_ref_kill(&mddev->active_io);
> +
> +	/*
> +	 * RAID456 IO can sleep in wait_for_reshape while still holding an
> +	 * active_io reference. If reshape is already interrupted or frozen,
> +	 * wake those waiters so they can abort and drop the reference instead
> +	 * of deadlocking suspend.
> +	 */
> +	if (mddev->pers && mddev->pers->prepare_suspend &&
> +	    reshape_interrupted(mddev))
> +		mddev->pers->prepare_suspend(mddev);

[Severity: Medium]
Can reading mddev->pers and calling prepare_suspend() here without
reconfig_mutex or mddev->lock race with __md_stop() and cause a
use-after-free?

Unlike mddev_suspend(), __mddev_suspend() asserts that reconfig_mutex is not
held and only holds suspend_mutex.  When raid_disks_store() calls
mddev_suspend_and_lock() -> __mddev_suspend(), a concurrent array_state_sto=
re()
or STOP_ARRAY ioctl can run do_md_stop() without acquiring suspend_mutex:

CPU0                              CPU1
raid_disks_store()                array_state_store()
  __mddev_suspend()                 do_md_stop()
    mutex_lock(&suspend_mutex)        set_bit(MD_RECOVERY_FROZEN, ...)
    percpu_ref_kill(&active_io)       __md_stop()
    if (mddev->pers && ...)             mddev->pers =3D NULL
                                        pers->free(mddev, mddev->private)
                                        mddev->private =3D NULL
                                        module_put(pers->owner)
      raid5_prepare_suspend()
        wake_up(&conf->wait_for_overlap)
        <-- use-after-free

Depending on timing, this can dereference a NULL mddev->pers or
mddev->private, touch a freed wait_for_overlap.lock in struct r5conf, or
call into an unloaded raid456 module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D14
