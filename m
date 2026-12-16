Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416657;
	b=nSH+HcklFKTAnpMqXs0IRXJ3gXSoyTwQjCkMLhI93ignP3f1/6bVm+Qq4hPKO/UjaVo2
	 05SUaKtyHVLUtMSIShf0R+k8lD8WSRiPqPpPsO4BDQsqitlNpidYQ0iTtyqKtnynctxwl
	 0+GBy2tkz/2xWTvLcHTcUbk5aCGkbq56yifGKLvEDvkJd+jbm5RFX+f7r1GiiR/bG8Nw9
	 B09KRN/9mp33o8PdJThxUHtgJbXFP8OJo/MSxN+NI9+BrvQJT9NyL06fNAowHROp68i6o
	 PbdeiyufexKA+c3CICK0KVNf4KVXs8V0AkZ7XmdK47HX8Yzu+zmLIStyB7HjRJGuzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xd2AYcTGWFkFuYXfhD9yemOEMvLztUT0YddNP5jY2+w=;
	b=va9tiLChAVVrmzHhWOiVzJ1vk2jaVEuV293Lyy/SG5Iq5kXcURQBHwQvudTA2Yr8CE/b
	 Mo+fECJJiBm2TadxUO9mQv+5kd5Fc7mM9wl89Hw91uVNmuG6SxjOyvW641Mj3wxzjZINM
	 CknCT2Itg08XKiCwdplXcqhFDfmzq0mRc9v9D2xzleBiQjXf8jNmgRX8RA0BiPY6xds29
	 bTSPE05xCYd8Trpbm5X7q4ao1CmOREu9fZRZXejSKKs3NexmGvyjDEMkrPvzOsRnwBMC/
	 ZRtvf4Ft13jkD1Mn+SXJaQVARl7NlqL5Y5ICRzhgwTx1rjhxLT72wuCMBhU/CfbJRDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWOYfmWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F39760A382E;
	Wed, 16 Dec 2026 10:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWOYfmWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CA7B1F00936;
	Wed, 16 Dec 2026 10:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416656;
	bh=Xd2AYcTGWFkFuYXfhD9yemOEMvLztUT0YddNP5jY2+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cWOYfmWnKzSyFNXt4yIuQb3uEDHRRjIPQba5s1Mu9kI2lh1b9Rw54cqiAy76QOwtA
	 t++VIWHh0vs+YBANsycmDYMyhu/s7AaLuJMdIxZvF13IarZvxPIsraBmPmgfQN0FsA
	 EegXFAJP+GTMeVyx4xmTBkSaKOIiYhCApYlq5sX1Wchy5ezRRuhgcfwxRWqJOOvqCD
	 VOcvSL7KJrlf4/BICFMNsUVwjwgYVuJiu4v58y7PCNnOac8Q8KfTthsRrfvaK8Ddhy
	 PMhzPdYBla3W+ITX63Q+32DEGtziDpwIhhtezf3qOGlmEqeMTbfBUn9YxLrse2O3bJ
	 2wBGkWsdO1BZQ==
Message-ID: <sashiko-outbox-272744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 14/19] dm-raid456, md/raid456: fix a deadlock
 for dm-raid456 while io concurrent with reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev, "Yu
 Kuai" <yukuai3@huawei.com>
In-Reply-To: <fe7eb74256abc242797b6a15fc701506af2f2a7c.1797408898.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <fe7eb74256abc242797b6a15fc701506af2f2a7c.1797408898.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:24:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md/dm-raid456: md_handle_request() turns md_write_start() retry
  into EIO
- [High] dm-raid: missing return 0 for frozen and idle in raid_message()
--

commit 292a44117df0df82f205584e414b354b41d07950
Author: Yu Kuai <yukuai3@huawei.com>

dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent w=
ith reshape

This patch prevents raid_message() from changing sync_thread after
presuspend, and wakes and requeues dm-raid456 I/O waiting across an
interrupted reshape position during suspend.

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
Does raid_message() still fall through after handling "frozen" and "idle"?

Commit "md/dm-raid: don't call md_reap_sync_thread() directly" earlier in
this series omitted return 0 in both branches:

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

Sending "frozen" immediately clears MD_RECOVERY_FROZEN, undoing the freeze,
and both "frozen" and "idle" fall through to the sync-action checks and
return -EINVAL or -EBUSY.  Should the upstream fix adding return 0 to both
branches be included in this series?

[ ... ]

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 69e46e5449a91..086686baf1a6f 100644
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
As reported by Sasha Levin on v1 [1], can this return path turn a normal
md_write_start() suspend retry into BLK_STS_IOERR on 6.6?

Linux 6.6 lacks 03e792eaf18e ("md: change the return value type of
md_write_start to void"), so md_write_start() still returns false when an
internal mddev_suspend() coincides with MD_SB_CHANGE_PENDING, relying on
md_handle_request() to loop to check_suspended.

Because raid5_make_request() propagates that false return,
md_handle_request() conflates it with STRIPE_WAIT_RESHAPE and returns
false so raid_map() returns DM_MAPIO_REQUEUE.

When DMF_NOFLUSH_SUSPENDING is clear (such as during
r5c_disable_writeback_async()), dm_handle_requeue() converts
DM_MAPIO_REQUEUE into BLK_STS_IOERR and fails valid writes.

Later commit "dm-raid: only requeue bios when dm is suspending" still
leaves flushing DM suspends exposed, since MD_DM_SUSPENDING is set before
lock_fs() flushes dirty pages while DMF_NOFLUSH_SUSPENDING stays clear.
Distinguishing STRIPE_WAIT_RESHAPE from md_write_start() avoids this.

[1] https://lore.kernel.org/r/2026-12-15-1-daily-reply-0006@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D14
