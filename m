Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416472;
	b=NfvPOkaT9qAoKwRrdodUQUUdjp4WgX5y+ZjaQjTApd2KKg6C8/dGiUtrLSVjU6dMJm3o
	 ubWds0F55Or8WDIeKxp0oue10DDUP9T7ZGJpRI0ZHOulWi1GV74QSBx9fRBdPrCbGkHCc
	 4ahBPn/Sz/84bJAYdJIw9pPK+GFMUAe+x42kZ/cOjyAqVtYjyCSihRM1XSKkht7v+RJYM
	 E0gamb08XFESDTWU50L/gBqm6Pxc9mBqYx1YEmIyPhcRL463YybWGwySdgyj7FQy3FN2L
	 GItUpUWy8zxZYiWsT5Hx/g0bKlPJw79toGgB0XzxRGZLxT5ctQOXnKmmpNV2O+UufAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j/xm1PZcXMQPF1ygkSFS5JbEZzid437m0uJY4KI0scs=;
	b=JpVLGGJg1lYOBwaBnGUDoktVKpgLn6q1rYQkjpyhgCURWuyQ5HQqqcTaRUQTdlAY08sL
	 Touq+Mjj7s0wBYp66sWQLNqv+u0+nHrwUO2pS/TqMHu1GgnBbr8mvwOMk+lGulSI3qecq
	 s6L4GglyHJ4hMJRJXi2eAi8hvu7Vpif3c/prscKfd5lo+LCZ5vj1IvrGc3GCimMoXygfB
	 zNg6BgAS4pE2zM3y6wevLUg9ODHWCWOoiKctiBK73taKsiszHFpUwpa4tjDq15dQrAU1H
	 mcCY6/m0e13RRKUCaedN39tblQ7M6lXwe1Xp7i05cpmRHUY3bzgpF4GrGDXU91YzWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjNeL59I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7014D606A31F;
	Wed, 16 Dec 2026 10:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjNeL59I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CEB81F00936;
	Wed, 16 Dec 2026 10:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416472;
	bh=j/xm1PZcXMQPF1ygkSFS5JbEZzid437m0uJY4KI0scs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjNeL59IP00CLv5RxGbO7oA9nDB6sq21xBgOuFJFXrf9fHyRYCYdGhMFzCtZBRTb/
	 bD3vuPKAXQMrCAM2+bKgJl/wFVvG5o9nH1mmq/OPfkvcIjq3fzvS8W4bbL0Fabviyx
	 urnAIoXRBUtpK18JVa00H5JSLN8D05N8GTSVokKMSe5RXIQdDL97Zl1Fi+yJbTBYF7
	 lwYENsbiUn+KjuWH9PSPO5OjMZb/aBjNCwZd76/krm7PEiv2wviiy1+eF+ZEDpfD3j
	 v9HIFSJWiC5uvsEBxyxij3E7xMxbbEag6rApSW/f7e20sCSDHq5YpL5xbFs1ZYjDkQ
	 riMlutotzcGrA==
Message-ID: <sashiko-outbox-272736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 06/19] md: delay choosing sync action to
 md_start_sync()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <47acec103e52414500c3f2bf0329bddd3d351937.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <47acec103e52414500c3f2bf0329bddd3d351937.1797408897.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:21:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md: AB-BA deadlock between md_start_sync() and __md_stop() on
  md_misc_wq
- [Medium] md: UAF of mddev/sysfs_action and recovery flag race in
  md_start_sync()
- [Medium] md: missing frozen/intr/rdwr re-check after relocking in
  md_start_sync()
--

commit d9959dc14fcd670ae03a0efcaa31ad4291c52944
Author: Yu Kuai <yukuai3@huawei.com>

md: delay choosing sync action to md_start_sync()

This commit moves sync action selection, spare management, and bitmap write
marking from md_check_recovery() into the md_start_sync() work item,
acquiring reconfig_mutex inside md_start_sync().

Link: https://lore.kernel.org/r/20230825031622.1530464-4-yukuai1@huaweiclou=
d.com

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index db9275d330a60..b1696e50a54b9 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -9509,6 +9509,22 @@ static bool md_choose_sync_action(struct mddev *md=
dev, int *spares)
>  static void md_start_sync(struct work_struct *ws)
>  {
>  	struct mddev *mddev =3D container_of(ws, struct mddev, sync_work);
> +	int spares =3D 0;
> +
> +	mddev_lock_nointr(mddev);

[Severity: High]
Can taking mddev->reconfig_mutex inside md_start_sync() cause an ABBA
deadlock with __md_stop() on md_misc_wq?

md_check_recovery() queues mddev->sync_work onto the global md_misc_wq.
Meanwhile, dm-raid sets rs->md.event_work and calls md_stop() under
reconfig_mutex from raid_dtr(), and __md_stop() flushes md_misc_wq whenever
mddev->event_work.func is set:

CPU0                              CPU1
----                              ----
lock(&mddev->reconfig_mutex)
                                  lock((wq_completion)md_misc)
lock((wq_completion)md_misc)
                                  lock(&mddev->reconfig_mutex)

 *** DEADLOCK ***

CPU0: raid_dtr() -> md_stop() -> __md_stop() -> flush_workqueue(md_misc_wq)
CPU1: md_start_sync() -> mddev_lock_nointr()

Because commit a17d1bca5aba ("md: fix stopping sync thread") removed
MD_RECOVERY_FROZEN from __md_stop_writes() and commit "md: Don't ignore
suspended array in md_check_recovery()" removed the suspended skip, a
single dm-raid array can self-deadlock if md_check_recovery() re-queues
sync_work while stop_sync_thread() drops reconfig_mutex.

md_alloc() also flushes global md_misc_wq, so MD device creation can now
stall behind unrelated arrays' reconfig_mutex hold times.  Later commit
"dm-raid: really frozen sync_thread during suspend" mitigates the
post-suspend self-deadlock, but __md_stop() still flushes md_misc_wq under
reconfig_mutex.

> +
> +	if (!md_choose_sync_action(mddev, &spares))
> +		goto not_running;
> +
> +	if (!mddev->pers->sync_request)
> +		goto not_running;

[Severity: Medium]
Should md_start_sync() re-check MD_RECOVERY_FROZEN, MD_RECOVERY_INTR, and
md_is_rdwr(mddev) after acquiring reconfig_mutex?

md_check_recovery() checks !MD_RECOVERY_FROZEN and md_is_rdwr() before
dropping reconfig_mutex, leaving a window before md_start_sync() runs:

CPU0                            CPU1
md_check_recovery()
  !MD_RECOVERY_FROZEN
  queue_work(..., &sync_work)
  mddev_unlock(mddev)
                                frozen_sync_thread()
                                  set_bit(MD_RECOVERY_FROZEN, ...)
                                  stop_sync_thread()
                                    mddev_unlock(mddev)
                                    set_bit(MD_RECOVERY_INTR, ...)
                                    flush_work(&mddev->sync_work)
md_start_sync()
  mddev_lock_nointr(mddev)
  md_choose_sync_action()  <-- runs on frozen/interrupted array

Without re-checking these flags, md_start_sync() can call
remove_and_add_spares(), dirty bitmap pages via md_bitmap_write_all(), and
spawn a new sync thread on a frozen or stopping array.  Before commit
"md: don't clear MD_RECOVERY_FROZEN for new dm-raid until resume", dm-raid's
rs_update_sbs() can also transiently clear mddev->ro without reconfig_mutex
and let md_start_sync() run on a read-only array.

[ ... ]

> +	mddev_unlock(mddev);
> +	md_wakeup_thread(mddev->sync_thread);
>  	sysfs_notify_dirent_safe(mddev->sysfs_action);
>  	md_new_event();
> +	return;
> +
> +not_running:
> +	clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
> +	clear_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
> +	clear_bit(MD_RECOVERY_REQUESTED, &mddev->recovery);
> +	clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
> +	clear_bit(MD_RECOVERY_RUNNING, &mddev->recovery);
> +	mddev_unlock(mddev);
> +
> +	wake_up(&resync_wait);
> +	if (test_and_clear_bit(MD_RECOVERY_RECOVER, &mddev->recovery) &&
> +	    mddev->sysfs_action)
> +		sysfs_notify_dirent_safe(mddev->sysfs_action);
>  }

[Severity: Medium]
Does clearing MD_RECOVERY_RUNNING and unlocking mddev before accessing
mddev->sysfs_action and mddev->recovery introduce a use-after-free?

md_start_sync() holds no mddev->active or kernfs_node reference, and
stop_sync_thread() skips flush_work(&mddev->sync_work) once the work item
is running or MD_RECOVERY_RUNNING is clear:

CPU0 (kworker)                  CPU1
md_start_sync()
  clear_bit(MD_RECOVERY_RUNNING)
  mddev_unlock(mddev)
                                do_md_stop()
                                  mddev_unlock()
                                    sysfs_put(mddev->sysfs_action)
                                  mddev_put() -> ... -> kfree(mddev)
  sysfs_notify_dirent_safe(
    mddev->sysfs_action)  <-- use-after-free

The success path has the same unlocked window after mddev_unlock(mddev)
when reading mddev->sync_thread and mddev->sysfs_action.  Clearing
MD_RECOVERY_RECOVER after dropping reconfig_mutex and MD_RECOVERY_RUNNING
can also clear the flag for a newly started recovery cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D6
