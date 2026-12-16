Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416981;
	b=RbB0KoNvDI83ythi+z7/GeORd4CxhHxHGETcr6gv3/Y6g7hKTBqxvPCA/tl0G81kDH5k
	 Z4kC68No9qpJJipe7y0F4/dMWd0XocW/GRarvbH/K4j8vPqf3RA1N70vHvzjgBBGYRksA
	 Y+PGhYDhmh8Ww9fUCAdyZXBFHRYJhnvaLDDNYdy7u9lTNc6bqpNQ//Sl7l+D0NhUz/qLp
	 PlQYW9GgYRCcFk5h5wzYVfrw0LNZWUHM4IoPezTUiulcVkse6jAoPbhcvHPM01/OllP+G
	 nZ0qXuFhx8s71gjNrYuHfZFynNEZahufafmYSH+1K2bVZ8N1tALUa2f0Xo7gIgNll/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Ir9k9Mpy4GGp6UwfYiVkI58qsSmY29kt2WeOxli0tI=;
	b=jobe4gSoJaTWhZu3dCDJ0rfJTEsYueReIg+fbSVjp9CEoiL8wDKsdGLmzreIG20SrXRf
	 QNm8zJaHOgQ3om0MS1iz1J5J+9Z4Igr4L3bRsbmJQjqkJseMqBNmXD52VqS+uphzjvRNe
	 ZCbc9LT+UaYJLiUoLQyzhYe3kMMRZKbE9lKuwr2THVnOrD6/1agrclpNvW5K8CC52d8Ij
	 Huc0ZdkNdo3BpvoOGmIxz7LL3ZGZhK2V3BP0AwcX6TLsPGvW0DJ/aSKLkbvcdLqid4lEo
	 NHoqK2VUR+WB0rmyWq2JCMI+yANi9Lpx58+frIVR+gVkPZb1zD3E80QIta9CTHisHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlwByoU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CF9606A31F;
	Wed, 16 Dec 2026 10:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlwByoU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D152A1F00936;
	Wed, 16 Dec 2026 10:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416981;
	bh=8Ir9k9Mpy4GGp6UwfYiVkI58qsSmY29kt2WeOxli0tI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TlwByoU0CEaIAJD0JYt0aMChdAKjlQOcRG/0fvmrNT9fIX575ATuFsxNJtDm2ET42
	 bAorHv/OAPz7LsiOI+J09JUa+a/GJyrc9zgPCzZ5sHxh8/2l5KKYAwsxaGqpzpSBrB
	 7EKfX5DNlQDMBNZG1GtrtFDf37ZiN2krKlpMN1DuTHEyg5rDpJjk9KlOGK0IgalKC7
	 YArFKvr9wJhlEbNDo8y0jvuc5MqPtVSzFk676Naww2k6cgWFRq0j/BV0X2cwhaRbNZ
	 uYet9PGzQDcJ+IJFotK0WodqeBxzJep8ULkL0ykiDCbX2dLBIP1ddBSVejRCq/KDem
	 MiROzHT8IjlVg==
Message-ID: <sashiko-outbox-272749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 18/19] dm-raid: only requeue bios when dm is
 suspending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev
In-Reply-To: <371cf578a976de42322458900d32d0c01093a682.1797408898.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <371cf578a976de42322458900d32d0c01093a682.1797408898.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:29:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] md: md_handle_request() misclassifies md_write_start()
  failure as DM requeue
- [Medium] md: percpu_ref_put() before MD_DM_SUSPENDING check deadlocks
  __dm_destroy()
--

commit bd2629ef9a31d35bdf26940bf23f1f6c4b62516d
Author: Benjamin Marzinski <bmarzins@redhat.com>

dm-raid: only requeue bios when dm is suspending

This commit adds an MD_DM_SUSPENDING flag set during dm-raid suspend so that
raid5 only returns STRIPE_WAIT_RESHAPE and md_handle_request() only requeues
bios back to dm while the dm device is suspending.

[ ... ]

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 7a7a3fba2fa71..4bb114a9f115a 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -400,7 +400,8 @@ bool md_handle_request(struct mddev *mddev, struct bi=
o *bio)
>  	}
>  	if (!mddev->pers->make_request(mddev, bio)) {
>  		percpu_ref_put(&mddev->active_io);
> -		if (!mddev->gendisk && mddev->pers->prepare_suspend)
> +		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend &&
> +		    test_bit(MD_DM_SUSPENDING, &mddev->flags))
>  			return false;
>  		goto check_suspended;
>  	}

[Severity: Medium]
Can gating the dm requeue on MD_DM_SUSPENDING here misclassify an
md_write_start() failure as STRIPE_WAIT_RESHAPE and fail valid writes?

Because 6.6 still has bool md_write_start(), raid5_make_request() also
returns false when md_write_start() wakes on is_md_suspended() with
MD_SB_CHANGE_PENDING set.  During a flushing dm suspend, raid_presuspend()
sets MD_DM_SUSPENDING before lock_fs() flushes dirty writes.

On a dm-raid456 array with a write-back journal, a disk or journal error
can concurrently run r5c_disable_writeback_async() -> mddev_suspend().  A
write bio that returns false from md_write_start() then sees MD_DM_SUSPENDI=
NG
set and returns false instead of looping to check_suspended.

raid_map() returns DM_MAPIO_REQUEUE, which dm_handle_requeue() turns into
BLK_STS_IOERR because the suspend is not a noflush suspend, failing a valid
write even when no reshape is in progress.  Distinguishing
STRIPE_WAIT_RESHAPE explicitly, or backporting 03e792eaf18e ("md: change the
return value type of md_write_start to void"), would avoid this.

[Severity: Medium]
Does dropping mddev->active_io before testing MD_DM_SUSPENDING open a
deadlock with __dm_destroy()?

__dm_destroy() calls raid_presuspend() and raid_postsuspend() back-to-back
without draining in-flight bios:

CPU0 (bio submission)               CPU1 (__dm_destroy)
dm_submit_bio()
  srcu_read_lock(&md->io_barrier)
  md_handle_request()
    raid5_make_request() -> false
                                    raid_presuspend()
                                      set_bit(MD_DM_SUSPENDING, ...)
                                    raid_postsuspend()
                                      mddev_suspend()
                                        percpu_ref_kill(&mddev->active_io)
                                        wait active_io =3D=3D 0
    percpu_ref_put(&mddev->active_io)
                                      clear_bit(MD_DM_SUSPENDING, ...)
    test_bit(MD_DM_SUSPENDING) -> 0
    goto check_suspended
    sleep on sb_wait                <-- sleeps forever, holds io_barrier
                                    __unbind() -> dm_sync_table()
                                      synchronize_srcu(&md->io_barrier)
                                                              <-- deadlock

Once active_io drops to zero, raid_postsuspend() finishes mddev_suspend()
and clears MD_DM_SUSPENDING before CPU0 tests it.  CPU0 then loops to
check_suspended and sleeps forever because __dm_destroy() never calls
mddev_resume(), blocking synchronize_srcu(&md->io_barrier) permanently.

Testing MD_DM_SUSPENDING before percpu_ref_put(&mddev->active_io) would
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D18
