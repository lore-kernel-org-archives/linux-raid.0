Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626270;
	b=WX4GlLYnKd0UcR2Ef/qCrl8dvhjphdFnwstl0py0/itGBTT5B9Y+Ph3bziQUbhVlPMaA
	 ddP/IRdl2PkRzk0D0hSNptjRsyFB8WMj3+zV8xuAJ/xOh9fLQJ0btTU52QrvlxiAHZCNi
	 jkXhAM5P2RVg+ZWN2Z5UVPH378wTJQcAdLSVpfnbrLdT23lmusUjWONTQ88HCF/p0WJnJ
	 0EH6eKHBbwcT4sxAgQxTloMA/Y/UUQPTQxVj5FhoX3wH/4zPmR25hk6zIQeOQUGjxPYre
	 8LcGuB3AoMf03/nJkIF4BVkumIcgpr4PGggmBbF5jfWrHjaWAu+biw0FiyJXVeISAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tdnotncVWymOhJOzr+EtK5E9wV6J7UHwKK1EvnrJ/LY=;
	b=hO0c2DQ8wODk3iodTll8zPQHnDwIAVgAMv3Kf4atVhkRQn86N5pukRTGg6Lf+FRdsbpp
	 nTblBtFt4IWeqPVRKdhyYewURKp5wFaOtB6zQkMUetTdrakdCxpYZdwhVQHx2+EXx+FrI
	 peard2oYRFrNjYjTEuzPzp2dS5WJX6Gs98+ceZA7nwZ2t7kN/cuhZjlT65w82mTDkzoGp
	 1B2hppH4ZF3tJylBYXu2n8qW7ZlZO6WoqW/g3hIcJ+hIdhiU13N8xW6rXuhYOSjyiBGcG
	 t7fM3g7mEm9J7YuAjRyWwkQawsPIc1fCxTCNCBuWuJJeL1LpKAikEb/4InlD741XVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l28zgftg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1843E606A684
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 10:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l28zgftg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CB01F000DA;
	Wed, 30 Dec 2026 10:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626269;
	bh=tdnotncVWymOhJOzr+EtK5E9wV6J7UHwKK1EvnrJ/LY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l28zgftgT5EIZw+0pHhYJ8AiW5pwII5oUAbxZEytEWMlLZYajd4jsJIUEQbqA/K6L
	 poxjKW+JiDCMA7QnUmvRFjcC4i62JV4dVePaB+Ez7pLSb6XhmP5i4vxX1gGljxf0BU
	 oQD2h+90qg7lr1tdlF5tWkg1Tn5N5Q5ShQ6AnwSIPLZAdYc43U6nv1JttqS5+QmJDf
	 rkuGTjC3KDdv5/Wjd8EYT0QKiVSUeTkf2iU+XYrTrSRtgUNK9z+EbV8DV8oJbNJbGc
	 wj4m11KTW3saf/1opfS5N7EPMOzQOFTaQblYck7jIoPkY28bODuNvdcZ3oodTzyLFs
	 XYbNqMUBfk2gg==
Message-ID: <sashiko-outbox-292687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/14] md/raid10: release the barrier while waiting
 for reshape metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261230100044.814590-4-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
 <20261230100044.814590-4-dayou5941@163.com>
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
Date: Wed, 30 Dec 2026 10:24:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md/raid10: unlocked reshape_position and conf->reshape_safe
  races
- [Medium] md/raid10: redundant allow_barrier() before retry in
  raid10_write_request()
- [Medium] md/raid10: concurrent sb_wait writes starve md_update_sb() in
  repeat loops
--

commit ed1498b6418a9507659e78e68043d71eb7454979
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: release the barrier while waiting for reshape metadata

This patch releases the RAID10 barrier while waiting for superblock metadata
updates in raid10_write_request() and reshape_request() to avoid deadlocking
with raid10d in freeze_array(), and retries the write request after updating
conf->reshape_safe.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 9380e60b85845..6a55f60c18435 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -1387,16 +1388,33 @@ static bool raid10_write_request(struct mddev *md=
dev, struct bio *bio,
>  	     : (bio->bi_iter.bi_sector + sectors > conf->reshape_safe &&
>  		bio->bi_iter.bi_sector < conf->reshape_progress))) {
>  		/* Need to update reshape_position in metadata */
> -		mddev->reshape_position =3D conf->reshape_progress;
> +		reshape_position =3D conf->reshape_progress;
> +		mddev->reshape_position =3D reshape_position;
>  		set_mask_bits(&mddev->sb_flags, 0,
>  			      BIT(MD_SB_CHANGE_DEVS) | BIT(MD_SB_CHANGE_PENDING));
>  		md_wakeup_thread(mddev->thread);
>  		mddev_add_trace_msg(conf->mddev,
>  			"raid10 wait reshape metadata");
> +		allow_barrier(conf);
>  		wait_event(mddev->sb_wait,
>  			   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags));

[Severity: Medium]
Can releasing the barrier before sleeping on mddev->sb_wait starve
md_update_sb() in a repeat loop under concurrent writes?

With conf->nr_pending dropped, reshape_request() continues widening the
uncheckpointed [conf->reshape_safe, conf->reshape_progress) window up to
conf->offset_diff, and incoming writes pass wait_barrier() (especially once
reshape_request() hits need_flush and drops the barrier itself).  Each writ=
er
unconditionally re-sets MD_SB_CHANGE_DEVS while a superblock write is in
flight in md_super_wait():

drivers/md/md.c:md_update_sb() {
	...
	if (mddev->in_sync !=3D sync_req ||
	    !bit_clear_unless(&mddev->sb_flags, BIT(MD_SB_CHANGE_PENDING),
			       BIT(MD_SB_CHANGE_DEVS) | BIT(MD_SB_CHANGE_CLEAN)))
		/* have to write it out again */
		goto repeat;
	wake_up(&mddev->sb_wait);
}

Because MD_SB_CHANGE_DEVS is set again, md_update_sb() jumps to repeat
without clearing MD_SB_CHANGE_PENDING or waking mddev->sb_wait.  Concurrent
writers into the uncheckpointed window can chain back-to-back superblock
writes across all member disks while keeping conf->reshape_safe stale and
stalling both waiting writers and reshape_request().

> +		wait_barrier(conf);
> =20
> -		conf->reshape_safe =3D mddev->reshape_position;
> +		/*
> +		 * reshape_position is written now.  reshape_request() can
> +		 * have advanced mddev->reshape_position while the barrier
> +		 * was released, and that value is not necessarily written
> +		 * yet, so only move reshape_safe to the position that this
> +		 * write asked for.
> +		 */
> +		if (conf->reshape_progress !=3D MaxSector &&
> +		    (mddev->reshape_backwards
> +		     ? reshape_position < conf->reshape_safe
> +		     : reshape_position > conf->reshape_safe))
> +			conf->reshape_safe =3D reshape_position;

[Severity: High]
Can concurrent writers race on mddev->reshape_position and advance
conf->reshape_safe ahead of what was actually written to disk?

reshape_request() calls lower_barrier(conf) before updating
conf->reshape_progress, and wait_barrier(conf) does not serialize concurrent
writers.  In a forward reshape with conf->reshape_safe =3D=3D 0 and
conf->reshape_progress =3D=3D 1000:

CPU0 (write 1)                  CPU1 (write 2)
reshape_position =3D 1000
                                /* reshape_progress becomes 2000 */
                                reshape_position =3D 2000
                                mddev->reshape_position =3D 2000
                                allow_barrier(conf)
                                wait_event(mddev->sb_wait, ...)
mddev->reshape_position =3D 1000
allow_barrier(conf)
wait_event(mddev->sb_wait, ...)
  /* raid10d writes 1000 to disk and wakes sb_wait */
                                conf->reshape_safe =3D 2000  <-- ahead of d=
isk

Because conf->reshape_safe moves to 2000 while only 1000 reached disk, later
writes to [1000, 2000) bypass checkpointing and reshape_request() can
overwrite old-layout sectors still needed on crash restart, causing silent
data corruption.

In addition, wait_barrier(conf) does not serialize conf->reshape_safe again=
st
end_reshape() (which only takes conf->device_lock) or concurrent updaters, =
so
a waking writer can pass conf->reshape_progress !=3D MaxSector and then clo=
bber
conf->reshape_safe back from MaxSector, move it backwards, or tear 64-bit
sector_t accesses on 32-bit platforms.

Finally, reshape_request() takes wait_barrier(conf) before checking
MD_RECOVERY_INTR only to immediately drop it and return, stalling an aborti=
ng
reshape during freeze_array(), and also updates conf->reshape_safe without
conf->device_lock.  Serializing mddev->reshape_position and
conf->reshape_safe updates under conf->device_lock (and checking
MD_RECOVERY_INTR before wait_barrier(conf) in reshape_request()) would close
these races.

> +
> +		allow_barrier(conf);
> +		goto retry;
>  	}

[Severity: Medium]
Is allow_barrier(conf) needed before goto retry on non-clustered arrays?

Completing wait_barrier(conf) above decrements conf->nr_waiting and wakes
raise_barrier() in reshape_request(), which increments conf->barrier and
waits for conf->nr_pending to reach zero.  Dropping the barrier here lets
reshape_request() start another chunk with conf->barrier raised, so the
immediate regular_request_wait() -> wait_barrier(conf) after goto retry
blocks the write for a second full reshape chunk I/O cycle.

Keeping the barrier across the retry on non-clustered arrays (only dropping
it when clustered area_resyncing() must be checked or wait_barrier() is
actually needed again) would avoid this extra stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095643.8016=
55-1-dayou5941@163.com?part=3D14
