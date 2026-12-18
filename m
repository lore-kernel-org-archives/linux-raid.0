Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584792;
	b=5SekWTlXKWRSv5oR3vt4KMEz6rRZz9Y9v/YLlnmafcLjFPTY4whQXYiXcCIvK09YsSB/
	 ZYuhtOQ7lEFkRyfY72WVdChHFXUhTCF8jUQvasUaWe+8a4OEGrfUssrvfpMRdWG+2XeUW
	 dN/xVidgAmguVwGG60kUPhxRK5t9HHXR3fi1QBJ33uNzUwUYKNd8b5kxkAsxq+fDQZtxS
	 NmOL3NupkZBWerEcgnzHthr+ySbzzs44lkdRlP8/M0oMoFXPSzMGJLxvzYhSoOFnsfLto
	 CWGb6Dd0HkjOoa+BhnHYBwQg1LNdgXeVmPOvIK7L/t7IkAgmvKeec/0R00R41FkDGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cqaB/cRVIVmeugtNp96vfeRmgzAwqU9BHq8y+7Fpl2s=;
	b=W4F6fiN17eF8WO+rQlV+ydVMNPq+ljr1/NurDwdr6V/wkC3ROg2xVdSVV6OdDXaNijX9
	 1E7znr85lspuMul0U7aA/COfvcydSCkoFhfBoJSYe9ipXJ0XjC+Pi27i6URiW/CIXlzL4
	 0dSI1DGpX55O1ZMrDDsdqgAm8KzaV208DR3doeq/Y9y1HIqN2VkaKuCRYXhs69v/AQuBS
	 yFfv6a4mbRiR9GjKF37hWBHuRg/iPwmoRefwUZxnTzhSYTDtFIJBy1E+l/jxXzigDMhY2
	 xIpWv5azM1iglzUsM+sbvPrTyKS9BTfsXc05thY/BpQmnMC2c39fjS0Q35ljmjM/ISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UC1a8LZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90A6606A683
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 09:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UC1a8LZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476171F000D9;
	Fri, 18 Dec 2026 09:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584792;
	bh=cqaB/cRVIVmeugtNp96vfeRmgzAwqU9BHq8y+7Fpl2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UC1a8LZr+xfTaBriwH4sbjZ5mUfc4rNoW0uwepDsc2kvGFG64E3ZMZWRs9KefU/IU
	 XaoSSgz9Vk1vTmLGmuAq6ArarBvPDogwUyJ/oGqqfDEJHAmgfl0kAtneCEZ/qiAwD0
	 Xr9aXcUCxBCwq/RRaeNtbtj5VWVrWy93vIdMP3ZBSzJ6PuhmavYYCoM0NBBoqGxKFp
	 fk6uFniYhkd/gvSEFcf/sPi1JbUxQ0DPBHeEXc/QfgiBuB1nCfoHRp6LSTPEbATXdD
	 xwXgUz7se2JWZfA+mUhT0tGSce8f1oIxCDGr2vZ47qsRNclHQH7b8h1MoWkLTZHFcV
	 9MJBFL+Z6nrDw==
Message-ID: <sashiko-outbox-277094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] md/raid1: fix deadlock between write IO and raid1d
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261218085425.1168894-6-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
 <20261218085425.1168894-6-dayou5941@163.com>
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
Date: Fri, 18 Dec 2026 09:06:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md/raid1: missing area_resyncing() recheck after
  wait_blocked_rdev()
- [Medium] md/raid1: stale disks bound in wait_blocked_rdev() across
  barrier drop
--

commit 770e46a5f010b3fe49c167771cabdf33c834d843
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid1: fix deadlock between write IO and raid1d

This commit releases and reacquires the array barrier around
md_wait_for_blocked_rdev() in wait_blocked_rdev() so that raid1d can
freeze the array and update the superblock to unblock the rdev.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 95f2d78e434ec..219634de8d961 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -1405,7 +1405,8 @@ static void raid1_read_request(struct mddev *mddev,=
 struct bio *bio,
>  	raid_end_bio_io(r1_bio);
>  }
> =20
> -static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio)
> +static void wait_blocked_rdev(struct mddev *mddev, struct bio *bio,
> +			      sector_t sector)
>  {
>  	struct r1conf *conf =3D mddev->private;
>  	int disks =3D conf->raid_disks * 2;
> @@ -1428,7 +1429,14 @@ static void wait_blocked_rdev(struct mddev *mddev,=
 struct bio *bio)
>  			mddev_add_trace_msg(rdev->mddev, "raid1 wait rdev %d blocked",
>  					    rdev->raid_disk);
>  			atomic_inc(&rdev->nr_pending);
> +			/*
> +			 * Release the barrier while waiting for the rdev to
> +			 * be unblocked, so that raid1d can freeze the array,
> +			 * then update the superblock to unblock the rdev.
> +			 */
> +			allow_barrier(conf, sector);
>  			md_wait_for_blocked_rdev(rdev, rdev->mddev);
> +			wait_barrier(conf, sector);
>  			goto retry;
>  		}
>  	}

[Severity: Medium]
Can disks become stale across the barrier drop and cause an out-of-bounds
access on conf->mirrors[] after goto retry?

In clustered MD, process_metadata_update() calls md_reload_sb() ->
check_sb_changes() -> update_raid_disks() -> raid1_reshape() without
suspending the array, relying on freeze_array() to safely reallocate
conf->mirrors and update conf->raid_disks.

CPU0                              CPU1
raid1_write_request()
  wait_blocked_rdev()
    disks =3D conf->raid_disks * 2
    allow_barrier(conf, sector)
    md_wait_for_blocked_rdev()
                                  process_metadata_update()
                                    ... -> raid1_reshape()
                                      freeze_array(conf, 0)
                                      kfree(conf->mirrors)
                                      conf->mirrors =3D newmirrors
                                      conf->raid_disks =3D raid_disks
                                      unfreeze_array(conf)
    wait_barrier(conf, sector)
    goto retry
    conf->mirrors[i].rdev         <-- out-of-bounds if raid_disks shrank

If raid_disks shrank, the retry loop reads past the end of conf->mirrors
and can dereference garbage as a struct md_rdev pointer.  If raid_disks
grew, newly added mirror slots are skipped on retry even though
raid1_write_request() reloads disks and writes to them without waiting for
blocked devices.

Reloading disks =3D conf->raid_disks * 2 after the retry label avoids both
cases.

> @@ -1487,7 +1495,7 @@ static bool raid1_write_request(struct mddev *mddev=
, struct bio *bio,
>  	 */
>  	wait_barrier(conf, sector);
> =20
> -	wait_blocked_rdev(mddev, bio);
> +	wait_blocked_rdev(mddev, bio, sector);
> =20
>  	r1_bio =3D alloc_r1bio(mddev, bio);
>  	r1_bio->sectors =3D max_sectors;

[Severity: High]
Does dropping the barrier in wait_blocked_rdev() allow a write to proceed
into a range that a remote cluster node has started resyncing?

raid1_write_request() checks area_resyncing() only once before calling
wait_barrier() and wait_blocked_rdev().  In clustered MD,
process_suspend_info() uses quiesce(mddev, 1) (freeze_array()) to drain
in-flight writes before establishing a remote resync window and letting
the peer start resyncing.

CPU0                              CPU1
raid1_write_request()
  area_resyncing() =3D=3D false
  wait_barrier(conf, sector)
  wait_blocked_rdev()
    allow_barrier(conf, sector)
    md_wait_for_blocked_rdev()
                                  process_suspend_info()
                                    quiesce(mddev, 1)
                                    cinfo->suspend_lo =3D lo
                                    cinfo->suspend_hi =3D hi
                                    quiesce(mddev, 0)
                                    (peer starts resyncing [lo, hi])
    wait_barrier(conf, sector)
  submit write bios               <-- races with remote resync

Because _wait_barrier() only checks conf->array_frozen and local
conf->barrier[idx], it returns immediately after quiesce(mddev, 0) without
rechecking area_resyncing().  Local writes can then be submitted
concurrently with the remote node's resync over the same sectors, risking
silent data corruption or mirror divergence.

Rechecking area_resyncing() after wait_blocked_rdev() drops the barrier
would prevent writes from racing with a newly started remote resync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085425.1168=
894-1-dayou5941@163.com?part=3D5
