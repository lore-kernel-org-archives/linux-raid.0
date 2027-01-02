Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880973;
	b=lIDsfl36aSt4vHcmX6kXmcc6hBG4fPtm6lPEKFosLZvkGI33oBHB9/1m3Mqy1yOU+QvI
	 CCT5AifP+EadcyEa/23IUHkyc5k0TJ88GJbgH7mN3tbpO/b2Ou98/tC1S0JfbN9A97KhR
	 8wME3TVICX+iHX2QguwLJv3i3VzFsJaFdmkZF82NvPVkZCHlXIxTm69Bf14sU+54i+2Ds
	 WDUhjqGKqqBqJSJXpYknYZVWWc/eTXj+2pZ/p1d8N2l3SXyC418B6v6Ma4EzTmT+5VZ5O
	 9Lq97gZhklQ/7lrnTuyM9D+M8AKWxwXnmQslYZJXD0ggI4P9NmyLDpFDrHFZUpi0p8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SZZq+rjofKKmDjM452WDuk6q+rZN/YS2SxA81xcN7dU=;
	b=tNsmUm8v1A1/ERPGiQ6DjsXl7nM8rvkrTphUIWsg6Dr4YzADy9iMgioGoQyDpKslMh+s
	 5SZNAxBQ75Avd/uOPExuxSUnThYg2+/d42MUU/im6hUJeoh6wQpL3txXPXlKz0lt9r6Kn
	 jZzX3XEtQFfiIM32J/RWTaueuuipU5H9hncENOZWt99qijP8on4QHGym9l7gUCQ4aIV7d
	 /Z4L07DWA3Uey3vicklRY/NbwalZrjmkHpVylJh8vMHvmOQby0dbj5gykyxGGaUFjWJe/
	 4dacF4fNCZkAme+3CY0GC1c7sZQd+ibm842So0pYbT8oicNd3F60G5QnY5GZotuSxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWYPMchL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4671606A683
	for <linux-raid@vger.kernel.org>; Sat,  2 Jan 2027 09:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWYPMchL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7741F000CA;
	Sat,  2 Jan 2027 09:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880973;
	bh=SZZq+rjofKKmDjM452WDuk6q+rZN/YS2SxA81xcN7dU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EWYPMchLPAuVaI9EyLtrA9wuAchqdIyJK6YO6/cPP4M0sepG8JmBUOng2TVyzWCHS
	 eaPaDhEbbU1HDsdDOqitXosyXIkH4K+vQ2zRK9YCmM2TacE/7CEqDog0IVy7ElQFvC
	 FNLITsuW9uj3hvMYQ7rbImASY3HTeGSptyYyL3kMzzURZoIyQcSIH9zWbeg/x0eMd0
	 CLjGIMpWB1DKMl27Gm0DTNiybD7VipV2EJThY0VD1QxMJz0q0MoMjgBooApqBQqXk4
	 p2Ek0MKQZC2P0mug6lyRcC58NN7LyCrpzVoHvHFchFofY5dOhQCvIuszmywKyAzk+g
	 sgfDOIulwhG2w==
Message-ID: <sashiko-outbox-295275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid1: reject reshape while recovery is running
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179888008305.13276.1007385877179502969@gmail.com>
References: <179888008305.13276.1007385877179502969@gmail.com>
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
Date: Sat, 02 Jan 2027 09:09:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid1: incomplete reshape guard leaves non-sync r1bio UAF
  reachable
- [Medium] md/raid1: TOCTOU race on MD_RESYNCING_REMOTE against
  md-cluster recv_daemon()
- [Low] md/raid1: commit message falsely claims raid10_check_reshape()
  checks recovery
--

commit 658fd6325efa4a9dd3aaeb40167a1023289632d2
Author: Taiqi Ding <yinshibai114@gmail.com>

md/raid1: reject reshape while recovery is running

This commit returns -EBUSY from raid1_reshape() when MD_RECOVERY_RUNNING
or MD_RESYNCING_REMOTE is set on mddev->recovery.

> layout_store() and chunk_size_store() invoke mddev->pers->check_reshape()
> without checking whether a sync or recovery thread is active, unlike
> update_raid_disks() and raid10_check_reshape().

[Severity: Low]
Is the reference to raid10_check_reshape() accurate?  raid10_check_reshape()
does not check mddev->recovery or mddev->sync_thread; in raid10 the
MD_RECOVERY_RUNNING check is in raid10_start_reshape().

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 894efb50c6d58..a8c31c5ee55ce 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -3313,6 +3313,10 @@ static int raid1_reshape(struct mddev *mddev)
>  		return -EINVAL;
>  	}
> =20
> +	if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
> +	    test_bit(MD_RESYNCING_REMOTE, &mddev->recovery))
> +		return -EBUSY;

[Severity: High]
Can raid1_reshape() still free conf->mirrors and destroy oldpool while
raid1d() is processing queued non-sync error r1bios?

layout_store() and chunk_size_store() do not suspend the array or skip
unchanged values, and raid1_reshape() does not return early when
mddev->delta_disks is zero, so a no-op write still runs the full reshape.

Normal read or write errors queue r1bios via reschedule_retry() or
handle_write_finished() and increment conf->nr_queued[], which
get_unqueued_pending() subtracts from conf->nr_pending[].  With both
recovery bits clear, freeze_array(conf, 0) returns while they are live:

CPU0                              CPU1
raid1_reshape()                   raid1_end_read_request()
                                    reschedule_retry()
                                      nr_queued[]++
  freeze_array(conf, 0)
  kfree(conf->mirrors)
                                  raid1d()
                                    handle_read_error()
                                      conf->mirrors[...]  <-- use-after-free

The same race hits bio_end_io_list while raid1_reshape() holds
mddev_lock().  When raid_disks changes via an unsuspended cluster
md_reload_sb(), free_r1bio() can also return oldpool r1bios into the new
r1bio_pool and trigger out-of-bounds accesses.

Returning early when delta_disks is zero (or suspending the array before
reshaping) would avoid this.

[Severity: Medium]
Is this MD_RESYNCING_REMOTE check racy against md-cluster's recv_daemon()?

raid1_reshape() runs under mddev->reconfig_mutex, whereas recv_daemon()
only holds cinfo->recv_mutex.  When a remote resync finishes,
process_suspend_info() clears MD_RESYNCING_REMOTE before calling
remove_suspend_info(), which calls quiesce(mddev, 0) -> unfreeze_array():

CPU0                              CPU1
raid1_reshape()                   recv_daemon()
                                    process_suspend_info()
                                      clear_bit(MD_RESYNCING_REMOTE, ...)
  test_bit(MD_RESYNCING_REMOTE)
  freeze_array(conf, 0)
                                      remove_suspend_info()
                                        quiesce(mddev, 0)
                                          unfreeze_array(conf)
  kfree(conf->mirrors)            normal I/O resumes  <-- use-after-free

The same unfreeze can happen if a new RESYNCING message arrives right
after raid1_reshape() checks the bit.  Clearing conf->array_frozen
mid-reshape lets normal I/O run while conf->mirrors is freed and
conf->r1bio_pool is replaced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179888008305.13276.=
1007385877179502969@gmail.com?part=3D1
