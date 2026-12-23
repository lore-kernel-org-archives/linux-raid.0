Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020950;
	b=Y2rDiFgYtw6+pGFSGfvD58x5hCMyMJfICsWPxEl30YX4IaTDEelEWge1neS1LmeYAe4J
	 F5K2GnyzSLygl40aJYqXdL+uSvVPk4dXdIPhAOTCdISU3e8FHHSTURPthOAwUSLmtBcby
	 /earSOp91ShTzFRpTruO5ufhGK4sWEpb0+feTqtDERzphTNtAtFVOUHBqjk03UK1VJw15
	 smPcnmOJUnDRL0VkL5SmMuBrvhYbuayPfVgRckyXKhNzD/h0PomQu5Xh21gO4nwIpCnSf
	 3T2dKA/8PHuUahWN5fxnwry5dK/RUMuNRVd33zNydhlv3VJaA7S5XMc94QPNON/muug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7qT3Gmpg+ENxIkQr8QdpTrFsRBfkK70GReG9Hq0kMU=;
	b=G0t9kn5UdGEeSOKHKsFgV4vr0iejr2PgJccSzz4GEP6c/UY4/dNZBAkSgY8Ro92KADqO
	 wdAG8XYI0knXewTZRvUiyjL0LA7ObCkGAK5Jp9Rsh/I+2of+iuTlKVH5HDD442y2pBqqF
	 TKbzj5Ls31IKW33pv9Ak02eyC/NXwjjm5qxoldGHecR3pZFf9Eoo+eXAxTsopXHVWzP4r
	 4yRYjGvvs3ldwEVqGYNN9W4xrMqJeI/VSuekGNMtIjpwuFYKFK82J+czP+QQHpPbjRDtw
	 sRB5NXzcaK0O/OsW4c/pIoh86epRNEYTC2web+PvCRvrD9CDzGjYygor7NdA22qYpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hlpV/T9X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79763606A31A
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlpV/T9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2027E1F000D9;
	Wed, 23 Dec 2026 10:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020950;
	bh=y7qT3Gmpg+ENxIkQr8QdpTrFsRBfkK70GReG9Hq0kMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hlpV/T9XQnAHqDWS3HaqrN3J8IptUlLxhCT5svIJfjpsvtimnsVR0Pvz0MO7ywaH6
	 lh4L/MJ34nDs4kZO1g8n/395PHeQiJu4guvdOrcEnoOzIxgpndKNZK3EXO+b4t9mSR
	 DPfgFZXVqsO6IwW9W1n/jXcvnMWFL8SAZHOcrC/IdyrW1tD1eMmsD1s2pb1J3Z2P1M
	 p0g/G3Do2O9P5Qitkxg5rMRY+/BYkod0EMxY21t/4FDbdJkfySiI84xzsoAEYC2hIO
	 pj7EJLbV4klUt1fO0J0Wtl+JOc8bglNFy3OhOvrH2W6kGgP8/39kjsVl2X5JpHcrze
	 zekq+SJvCf5QA==
Message-ID: <sashiko-outbox-285905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] md/raid1: fix deadlock between write IO and
 raid1d
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-9-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-9-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:15:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid1: redundant barrier bounce and mirror rescan in
  wait_blocked_rdev()
--

commit c61d6d98072f79e7dac3b328adf7a5fb55100161
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid1: fix deadlock between write IO and raid1d

This commit releases and re-acquires the raid1 barrier around
md_wait_for_blocked_rdev() in wait_blocked_rdev() so raid1d can freeze the
array and update metadata, and retries raid1_write_request() from the
beginning after waiting.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 95f2d78e434ec..b982e3f4c288a 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c

[ ... ]

> @@ -1428,10 +1435,20 @@ static void wait_blocked_rdev(struct mddev *mddev=
, struct bio *bio)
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
> +			waited =3D true;
>  			goto retry;
>  		}
>  	}
> +
> +	return waited;
>  }
> =20
>  static void raid1_start_write_behind(struct mddev *mddev, struct r1bio *=
r1_bio,
> @@ -1471,6 +1488,7 @@ static bool raid1_write_request(struct mddev *mddev=
, struct bio *bio,
>  	bool is_discard =3D op_is_discard(bio->bi_opf);
>  	sector_t sector =3D bio->bi_iter.bi_sector;
> =20
> +retry:
>  	if (mddev_is_clustered(mddev) &&
>  	    mddev->cluster_ops->area_resyncing(mddev, WRITE, sector,
>  					       bio_end_sector(bio))) {
> @@ -1487,7 +1505,17 @@ static bool raid1_write_request(struct mddev *mdde=
v, struct bio *bio,
>  	 */
>  	wait_barrier(conf, sector);
> =20
> -	wait_blocked_rdev(mddev, bio);
> +	if (wait_blocked_rdev(mddev, bio, sector)) {
> +		/*
> +		 * The barrier was released while waiting for the blocked
> +		 * rdev, a remote node might start resyncing the range of
> +		 * this bio in the meantime. Retry from the beginning, so
> +		 * that the bio is checked against the resyncing area
> +		 * again.
> +		 */
> +		allow_barrier(conf, sector);
> +		goto retry;
> +	}

[Severity: Low]
Does wait_blocked_rdev() need to re-acquire the barrier and loop internally
before returning?

When a blocked rdev is found, wait_blocked_rdev() calls wait_barrier() and
rescans all mirrors, only for its sole caller raid1_write_request() to
immediately call allow_barrier() and jump to retry.

This does a redundant barrier bounce, which can contend on conf->resync_lock
or block behind a waiting raise_barrier(), and rescans conf->mirrors[] an
extra time even on non-clustered arrays where area_resyncing() is skipped.

If wait_blocked_rdev() released the barrier, waited in
md_wait_for_blocked_rdev(), and returned true directly, the single retry
loop in raid1_write_request() would handle the resync check, wait_barrier(),
and the fresh conf->raid_disks rescan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D8
