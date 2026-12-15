Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329289;
	b=nRWvo1mouAtnycs+FKS6P+IWsLESpvmlAttBFTdTjRqloCOtGkGw1Wb+fEl/slD2F0U1
	 Q3vhAdZ3iEkPB9sfuNOVb8DtPNI/bs9Zw1HPi+cYGBTrZnkowYVV/ZhwmybT4BvtGqMq4
	 yGQuWSUOgCcsce6fqN/4Le1GM8Vqr0yGR6USjVbCUssTkPmxmihaoq5c7uYlgs/1t6yBs
	 kDYYa2ndp0zh0JZlY6aNvAqitiL3zVnZ6QFIvpGUufKMtKhzJ57hfXlT0qnNEL9wWWI4+
	 owDbXYVgr++PzjgsS7TR+2qLcQvQN6/Enz+ieCm6+7yMXY0sfp7J4mzHE4NDk4xBARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IHpxMQBjgtdZYjGcXZxwn0Ih+8TwWBpPKvkoj9gI+PQ=;
	b=kO9yTrB3C2FdW8IIoUdTzPEYexz3bFu3tbVmelTVhSiFT9eGNNmErDMEy3yf3TQndWfV
	 TSryeveAMX+QyPQ5TJPHZueHWeocMKUcveBVP7cUclemIl+wpz7WaH1Aq8jIeEu8Lu+ok
	 rU+/CUxBzUOnkCORAkdFEcVKOJ2OSw1tpAGdUvH+mUQsnf0XsSh/yNnT6KcMohevajAkH
	 oHXPLUU1IrIK0fEVbX09Cmsu3mo5CUMd+qYE3fcidGUY+xYP96ES9NVEnK4pKUfMgCC1q
	 4Y85B7sq0cgL8at5KbJe6wWATlcL6ZerN5gtFjHayaYSxpCXie2wFLRKAepRRQ4/u7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUxyOEco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBCF606A31D;
	Tue, 15 Dec 2026 10:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUxyOEco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF531F00936;
	Tue, 15 Dec 2026 10:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329288;
	bh=IHpxMQBjgtdZYjGcXZxwn0Ih+8TwWBpPKvkoj9gI+PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NUxyOEcop6uBtKSHWWpnFgnE7NIEv0qA2mtoY3f01cKFrS0Asy4d4llTXljWHgewM
	 njsXYY/dWywpO7/6QOS7HRw66D9lJX7LAhnofHm7L9WGcpIpmxsj18B94OBLaqKhxO
	 OkhpNnJFutceyeuZu55OrL9Ts/yG6hM2ovN7RtaW5cLJWJRCvDxojMKwKUQ+AAXcyu
	 QOwAJKDpT4xuP7yO81ALgp9l5dxkBqC9nHAYP31+jyOQcFxMC/xkY+4ibeZByZ7XXX
	 Vro9m/0r0JmrisiCpesHSc82zdYsh1ZlmvS2BdG1FiZL1080XE5bCeVt2Fxownun0H
	 WeGTpsT3eRllg==
Message-ID: <sashiko-outbox-270357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 05/17] md: Don't register sync_thread for reshape
 directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:08:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md: raid5d self-deadlock via md_check_recovery() on mid-reshape
  reassembly
- [Medium] md: unlocked md_start_sync() race clears
  MD_RECOVERY_RUNNING/RESHAPE
--

commit 7e18d16835f20f7e3d45e8a3b6710f172e123fcb
Author: Yu Kuai <yukuai3@huawei.com>

md: Don't register sync_thread for reshape directly

This backport removes direct sync_thread registration from raid5 and raid10
reshape paths and sets MD_RECOVERY_NEEDED so md_check_recovery() registers
the reshape thread via md_start_sync().

Link: https://lore.kernel.org/r/20240201092559.910982-5-yukuai1@huaweicloud=
.com

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index c6a894968deba..21168872780b4 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -9465,9 +9465,12 @@ static int remove_and_add_spares(struct mddev *mdd=
ev,
>  static void md_start_sync(struct work_struct *ws)
>  {
>  	struct mddev *mddev =3D container_of(ws, struct mddev, sync_work);
> +	char *name;
> =20
> +	name =3D test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ?
> +			"reshape" : "resync";
>  	rcu_assign_pointer(mddev->sync_thread,
> -			   md_register_thread(md_do_sync, mddev, "resync"));
> +			   md_register_thread(md_do_sync, mddev, name));
>  	if (!mddev->sync_thread) {
>  		pr_warn("%s: could not start resync thread...\n",
>  			mdname(mddev));

[Severity: Medium]
Can md_start_sync() race with md_reap_sync_thread() and clear
MD_RECOVERY_RUNNING and MD_RECOVERY_RESHAPE for a newly queued sync_work?

Because this 6.6 backport omits prerequisite commit db5e653d7c9f ("md: delay
choosing sync action to md_start_sync()"), md_start_sync() runs without
mddev->reconfig_mutex and re-reads mddev->sync_thread directly after
publishing it:

kworker (md_start_sync)           mddev->thread / other CPU
rcu_assign_pointer(
  mddev->sync_thread, ...)
                                  mddev_resume() wakes sync_thread
                                  md_do_sync() exits, sets MD_RECOVERY_DONE
                                  md_check_recovery()
                                    md_reap_sync_thread()
                                      mddev->sync_thread =3D NULL
                                  md_check_recovery()
                                    set MD_RECOVERY_RUNNING | RESHAPE
                                    queue_work(..., &mddev->sync_work)
if (!mddev->sync_thread)          <-- reads NULL
  clear_bit(MD_RECOVERY_RESHAPE)
  clear_bit(MD_RECOVERY_RUNNING)  <-- clears flags for pending sync_work

Once MD_RECOVERY_RUNNING is cleared while sync_work is pending,
stop_sync_thread() returns immediately without flushing sync_work or waiting
for the new sync_thread, allowing do_md_stop() to tear down the array
concurrently with an active reshape (use-after-free).  Caching the pointer
returned by md_register_thread() in a local variable, or holding
reconfig_mutex in md_start_sync() as in db5e653d7c9f, would avoid this race.

[ ... ]

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index bab35cb216cd0..effc5d831b6ca 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -8095,11 +8095,7 @@ static int raid5_run(struct mddev *mddev)
>  		clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
>  		clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
>  		set_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
> -		set_bit(MD_RECOVERY_RUNNING, &mddev->recovery);
> -		rcu_assign_pointer(mddev->sync_thread,
> -			md_register_thread(md_do_sync, mddev, "reshape"));
> -		if (!mddev->sync_thread)
> -			goto abort;
> +		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
>  	}

[Severity: High]
Can removing direct sync_thread registration here cause raid5d to
self-deadlock in mddev_suspend() on mid-reshape reassembly?

Previously, raid5_run() set MD_RECOVERY_RUNNING directly, so
md_check_recovery() exited early and never called pers->check_reshape().
Because 6.6 lacks prerequisite commit db5e653d7c9f ("md: delay choosing sync
action to md_start_sync()"), which moved pers->check_reshape() out of
md_check_recovery() into md_start_sync() on md_misc_wq, mid-reshape
reassembly now runs pers->check_reshape() synchronously from raid5d under
reconfig_mutex.

In setup_conf(), raid5_alloc_percpu() runs before conf->prev_chunk_sectors
is assigned mddev->chunk_sectors, leaving conf->scribble_sectors set to
mddev->new_chunk_sectors.  When reassembling a mid-reshape array with
mddev->delta_disks > 0 and mddev->new_chunk_sectors < mddev->chunk_sectors,
raid5d() -> md_check_recovery() -> check_reshape() -> resize_chunks() sees
conf->scribble_sectors < mddev->chunk_sectors and calls mddev_suspend() from
raid5d.

mddev_suspend() then triggers WARN_ON_ONCE(thread && current =3D=3D thread-=
>tsk)
and waits in wait_event(mddev->sb_wait, percpu_ref_is_zero(&mddev->active_i=
o))
while holding reconfig_mutex, permanently deadlocking whenever any in-flight
I/O requires raid5d to complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D5
