Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416756;
	b=TFYztFsfkBui0iv3zLTE6yVEciAhSRF/WMCjOd8F5PUNT2KsyNGtUvloV3LtXiDruVVW
	 CDvCz+k9JRk2DtNeayFvjl0FTZ14NkiC+TCuUMb5bBxfW3X2sUNOo5+Wwc6RrF1VXp8OD
	 MQVp5bAeMynlZNDyHCdqm9XsJXRZi/wTZTxa4ManII7lzrchhDpX9fbVBBkhdCYsRj0UH
	 bmzugsL0QD3Y5MGM2JWTBEJTvhEQ4ghHF469IP20YSuaqdTMBZOrSF9pNsZx/YUL+RfD9
	 NPQcYz+79MUk4HckHNttb3P68vHURwbMxcN/t/EbqJOQ+ryYd0DtRqxMed9AwbmkjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7/V2loMpMR9Iqv25yxeM31+aZNAYFTSGyB+J/G5uauI=;
	b=qQhKnNlclMT6ev5nBc8sWlTJu5WgMevm0UUN82YwmY4om+dCfbeoc8PGCoVjU2H2g690
	 Z8CVAABKyziM9hNmMM5wtUABis08RRdC1VHm0ywVGlC8QQkZ0Ahb4JyXS3HkDpfUs5TEw
	 mMUiy2qCQYB7n64hOmzz5wxtLUSWWhTtsDAJWZf+/DFBtyZ2DCgNUuTtr82C93jg77jtf
	 gftLW/k6u2BrA0nFW/0mbcGPeXwFZVW6k9WN7TpHjfayEa5Nz5l0+ObxekaHDkHM9jpaN
	 2o8BkOWHmYgTzzSFj+LaL9qZBjVbjxd3sKrmZW4pmhSx17NIJasw1vc3hYLz2IJvXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG9qgJox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AC0606A320;
	Wed, 16 Dec 2026 10:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG9qgJox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA7E1F00936;
	Wed, 16 Dec 2026 10:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416756;
	bh=7/V2loMpMR9Iqv25yxeM31+aZNAYFTSGyB+J/G5uauI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cG9qgJoxIal4yhhADPhd5O8vNaokXUx64F5YPvNghXXmFmMMVWCO1bLrdZc0gOHJl
	 m5ulJaqX/0yfyLvdO96y6MSNE1+1zgkBHhmb8aamkBxF3U7w0/dNr1YzjEZ+dg2fGs
	 aiYA+ybfBc/oxSxU8p3SciLAW9hDUZIJxkvhgd9gbrqnHWLc44hvEZ4yiN5LxvzMWp
	 Ce/P1V0wK9QBt71nWbNO+ZtPiBOHipTRsW1E1Q4fHb+BlfdB9l3NS9HrwZamNR3Ifi
	 CSGeiwjJdryf8esRpYmCeZI8P2adGXrQoCAs3fuvmssgUWn6efsReOR7Q3bxjP1CB1
	 W+qwbFZ5k9/kQ==
Message-ID: <sashiko-outbox-272747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 07/19] md: Don't register sync_thread for
 reshape directly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <52dbc4386281f069a3575866eb814f09bdce2a8d.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <52dbc4386281f069a3575866eb814f09bdce2a8d.1797408897.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:25:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md: AB-BA deadlock between mddev_suspend() and md_start_sync()
  on reshape
- [High] md: read-only mid-reshape assembly wrongly calls
  md_reap_sync_thread()
--

commit 7f007132545fa14aa58647d3b1ea293b1ebdae04
Author: Yu Kuai <yukuai3@huawei.com>

md: Don't register sync_thread for reshape directly

This backport removes direct sync_thread registration from raid10 and
raid5 when starting or resuming a reshape, instead setting
MD_RECOVERY_NEEDED so md_check_recovery() and md_start_sync() register
the reshape thread.

Link: https://lore.kernel.org/r/20240201092559.910982-5-yukuai1@huaweicloud=
.com

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index b1696e50a54b9..d59c98e197ac4 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -9510,6 +9510,7 @@ static void md_start_sync(struct work_struct *ws)
>  {
>  	struct mddev *mddev =3D container_of(ws, struct mddev, sync_work);
>  	int spares =3D 0;
> +	char *name;
> =20
>  	mddev_lock_nointr(mddev);
> =20
> @@ -9526,8 +9527,10 @@ static void md_start_sync(struct work_struct *ws)
>  	if (spares)
>  		md_bitmap_write_all(mddev->bitmap);
> =20
> +	name =3D test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ?
> +			"reshape" : "resync";
>  	rcu_assign_pointer(mddev->sync_thread,
> -			   md_register_thread(md_do_sync, mddev, "resync"));
> +			   md_register_thread(md_do_sync, mddev, name));
>  	if (!mddev->sync_thread) {
>  		pr_warn("%s: could not start resync thread...\n",
>  			mdname(mddev));

[Severity: High]
Can deferring reshape thread registration to md_start_sync() cause an
ABBA deadlock with mddev_suspend() on 6.6?

In 6.6, callers such as suspend_lo_store() still invoke mddev_suspend()
while holding mddev->reconfig_mutex, waiting uninterruptibly for
mddev->active_io to drain.  With reshape thread registration moved into
md_start_sync(), starting or restarting a reshape requires acquiring
mddev->reconfig_mutex.

If normal RAID4/5/6 I/O holding active_io hits LOC_INSIDE_RESHAPE after
an interrupted reshape (conf->reshape_progress ahead of
conf->reshape_safe), it sleeps uninterruptibly on conf->wait_for_overlap
waiting for reshape progress:

CPU0 (I/O)            CPU1 (suspend)            CPU2 (kworker)
----------            --------------            --------------
raid5_make_request()
  [holds active_io]
  wait_woken()
  (needs reshape)
                      suspend_lo_store()
                        mddev_lock()
                        [holds reconfig_mutex]
                        mddev_suspend()
                          wait_event(active_io =3D=3D 0)
                                                md_start_sync()
                                                  mddev_lock_nointr()
                                                    <-- deadlock

This wedges the array, its I/O, and any thread waiting on
reconfig_mutex until reboot.  Note that commit "md: wake raid456
reshape waiters before suspend" later in this series does not fully
close this window: once md_check_recovery() sets MD_RECOVERY_RUNNING
and queues sync_work, reshape_interrupted() returns false while
md_start_sync() is still waiting on reconfig_mutex.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 90849d282adc5..a179fd3d76d4d 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -4352,11 +4352,7 @@ static int raid10_run(struct mddev *mddev)
>  		clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
>  		clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
>  		set_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
> -		set_bit(MD_RECOVERY_RUNNING, &mddev->recovery);
> -		rcu_assign_pointer(mddev->sync_thread,
> -			md_register_thread(md_do_sync, mddev, "reshape"));
> -		if (!mddev->sync_thread)
> -			goto out_free_conf;
> +		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
>  	}
> =20
>  	return 0;

[Severity: High]
Does dropping MD_RECOVERY_RUNNING here (and in raid5_run()) cause
md_check_recovery() to call md_reap_sync_thread() and clear
MD_RECOVERY_RESHAPE when assembling an interrupted reshape read-only?

Because upstream commit 81e2ce1b3d5a ("md: delay remove_and_add_spares()
for read only array to md_start_sync()") is not in this 6.6 tree,
md_check_recovery() still falls through to md_reap_sync_thread() on a
read-only array whenever MD_RECOVERY_RUNNING is clear:

drivers/md/md.c:md_check_recovery() {
    ...
		if (!md_is_rdwr(mddev)) {
			if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
				unregister_sync_thread(mddev);
				goto unlock;
			}
    ...
			set_bit(MD_RECOVERY_INTR, &mddev->recovery);
			md_reap_sync_thread(mddev);

When do_md_run() wakes mddev->thread on a read-only array assembled
mid-reshape (for example via mdadm --assemble --readonly),
md_reap_sync_thread() clears MD_RECOVERY_RESHAPE while
conf->reshape_progress !=3D MaxSector.

On RAID10, choose_data_offset() then sees MD_RECOVERY_RESHAPE cleared
and returns rdev->data_offset instead of rdev->new_data_offset for
already-reshaped sectors, causing silent misdirected reads.  On
read-only clustered RAID5/RAID10 arrays, md_reap_sync_thread() also
sets is_reshaped and calls md_cluster_ops->update_size(), broadcasting
a premature size update to peers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D7
