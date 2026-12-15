Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329320;
	b=KpbDp2pEiX6CSnGrenfmXyI4qN/WIYm/RF44NyTAeIN4wx7JnZbF8dkLc4C3su2kiGRr
	 igpISovNE0hseoI6XqZQRH33FPKQ5oCMoQbotSRDp4L6OXV8LtVcHOQPBmB6Uzp/yn9BD
	 AkxSu57sOc+/xZgljhMD2jwNjF5zZZsmM+a/I7r820Ay9ZIRagBke0PbrCEKgdiIBrmXS
	 Jf1KtV+3ki1CJg5X/mV9VRqvFt1pq7Q0Le8KXI7kCYQaOcKu2UVjqACnt9YZPF1789tHl
	 RKF6aH9kk1uMiS0NOtFAJnwccgXvk5fYybDWsAc4smYa8eiufXGMYFJmJxf34YcW1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SX6dyljsrxZE4F6vf+Rqbw746Wj9C1DQbS0LMHNpDZs=;
	b=Ocuq5dUoG2DKWQSJF4WbYnN/JSjxkWi2uQ/Z2KK2EQizH/vkkvQnpvQ5OUX21+er/0sf
	 QOdj8z9lqm+8PRTgYR74dZ5dh3KMfe8b+gn7MEQZp1PHp7vsEJXPQiUbUrBUdt3r4xq+C
	 3+rB3x2rNdlHucCuo4+lkvt5SuE7q5clkDETzLekFjRGGqBTOGmdI6g0c09kKwIPyJcaD
	 WYUKqRlYbFfuyDVbgPDMowKRGCqPPCbdC/W+jdsOHAi03GECC+PSqQ9CI8fMKFk8k8Jqz
	 Uz8HYL28T5Oj19ksqpCUJtdhq+Yp8+iVvsv89GuL4d6cpnOr3NwIRIx5+f/pvrhu6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=co5aJPfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64491606A31D;
	Tue, 15 Dec 2026 10:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=co5aJPfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4F01F00936;
	Tue, 15 Dec 2026 10:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329320;
	bh=SX6dyljsrxZE4F6vf+Rqbw746Wj9C1DQbS0LMHNpDZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=co5aJPfaEOrmlPmr+KkZE6o93jJFmf19ddfswm+DxraqCMdZFkJeQCz4JlZ2ZFLwO
	 MCwM3MI8pL6j/ZZ+h6uHj97cyKuhA5xissuqUge9+QPPW3NQ8sisWZKnVcg+RIzP61
	 XAUx0KxnI8S3/hrSrtpjuZKuFaMckoMLX+1hME8mlMazDWhCAsPwlmUSeRXVkExFAY
	 8t3bozYokNjOwWawGrDTpBl1Erb6q60Gas2BCpSMm472Ovr9dpFSPatHf42Dlse13j
	 qTj6L0zhXWQmvAwzH2hJzjPqgnPBrU3R3hiCDkXLgFwxuKHGNY8qYWvkBgGRO/zsmw
	 jDGgplWal+9qw==
Message-ID: <sashiko-outbox-270358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 12/17] dm-raid456, md/raid456: fix a deadlock for
 dm-raid456 while io concurrent with reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:08:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dm-raid: missing return 0 for frozen and idle in raid_message()
- [High] md/dm-raid456: md_write_start() false return causes spurious
  EIO
--

commit 0716ed3542585fbf70f1cdf5f16b8260ed7d2db8
Author: Yu Kuai <yukuai3@huawei.com>

dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent w=
ith reshape

This commit prevents raid_message() from changing sync_thread after
raid_presuspend() and wakes and requeues dm-raid456 I/O waiting across
an interrupted reshape position so dm_suspend() does not deadlock.

Link: https://lore.kernel.org/r/20240305072306.2562024-9-yukuai1@huaweiclou=
d.com

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index 9ae33c9203384..b569ed48293a9 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c

[ ... ]

> @@ -3725,7 +3727,8 @@ static int raid_message(struct dm_target *ti, unsig=
ned int argc, char **argv,
>  	if (!mddev->pers || !mddev->pers->sync_request)
>  		return -EINVAL;
> =20
> -	if (test_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags))
> +	if (test_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags) ||
> +	    test_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags))
>  		return -EBUSY;
> =20
>  	if (!strcasecmp(argv[0], "frozen")) {

[Severity: High]
Are the "frozen" and "idle" branches right below here in raid_message()
missing a return 0?

drivers/md/dm-raid.c:raid_message() {
    ...
	if (!strcasecmp(argv[0], "frozen")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_frozen_sync_thread(mddev);
		mddev_unlock(mddev);
	} else if (!strcasecmp(argv[0], "idle")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_idle_sync_thread(mddev);
		mddev_unlock(mddev);
	}

	clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
    ...
}

Without returning, "frozen" immediately clears MD_RECOVERY_FROZEN again,
and both "frozen" and "idle" fall through to the sync-action checks and
fail with -EINVAL (or -EBUSY).  This regression was introduced earlier
in this series by commit "md/dm-raid: don't call md_reap_sync_thread()
directly".

[ ... ]

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index b38bd02eb942a..5aa34b582c154 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c

[ ... ]

> @@ -400,10 +400,13 @@ void md_handle_request(struct mddev *mddev, struct =
bio *bio)
>  	}
>  	if (!mddev->pers->make_request(mddev, bio)) {
>  		percpu_ref_put(&mddev->active_io);
> +		if (!mddev->gendisk && mddev->pers->prepare_suspend)
> +			return false;
>  		goto check_suspended;
>  	}
> =20
>  	percpu_ref_put(&mddev->active_io);
> +	return true;
>  }

[Severity: High]
Can returning false here on every false return from raid5_make_request()
cause spurious EIO on valid writes in 6.6?

Unlike later mainline kernels, 6.6 md_write_start() still returns false
when woken by mddev_suspend() while MD_SB_CHANGE_PENDING is set:

drivers/md/md.c:md_write_start() {
    ...
	wait_event(mddev->sb_wait,
		   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags) ||
		   is_md_suspended(mddev));
	if (test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags)) {
		percpu_ref_put(&mddev->writes_pending);
		return false;
	}
    ...
}

raid5_make_request() propagates that false return back to
md_handle_request().  If an internal mddev_suspend() outside DM noflush
suspend (such as r5c_disable_writeback_async()) coincides with a write
waiting on MD_SB_CHANGE_PENDING, md_handle_request() now returns false
instead of looping to check_suspended.  raid_map() then returns
DM_MAPIO_REQUEUE while DMF_NOFLUSH_SUSPENDING is clear, causing
dm_handle_requeue() to fail the write with BLK_STS_IOERR instead of
waiting for mddev_resume() and retrying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D12
