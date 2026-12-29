Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512670;
	b=nqtgIPO/Ngti9qkWHKUe0H4izL9UOryUZ6RgEcpG4/6aIcCPC5JxP8eETaY/7dVxIM6z
	 Pbk+0G0xudJcE21KqEKVj+YCI4JyqbS7NlfaTFrOH9PGcSUBwiNkGF12V0+aJqRvm0WqA
	 mh+IGI37tSdx4XCZBedGE10hNQkkJXlZCpMfssSnLPkCOcCX4snWmF5oAA6+Mt1jMgFzN
	 0vqDAeELMjgYW59awyI7OEvFzT9hRCrLs4vuuKeJ8pt5+Ed+j7YBNhetKydGuxBs+Ho/N
	 IvDaQPDCcuCYcly2Uf80PVc4pzQa1+WXyz1KIPkG6qvOoEKxqW0/HoocvsWQbtv4I1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6hIx9x5LQ3B+sQ7yr4LDLhL0si6LWHcgL5hlKTv7Wss=;
	b=5JgINfosEkK7clOrpDZpIXv0FBLTRfn6faBcTuDO1+Ftcvkz4V+M1em9QHqw5rZtnMg6
	 P3juKhQipyosPx1Ts+CUYMiIf7vHTIFcv7V7CoQAQMNwx9Ya/fLKzC5YW+iXwAAeNTuHU
	 ECUplG8Uk2KISvtB3wPJIgX1OMF9X2DjYmmLVudiivVlPRaDzeTcaIb9aFbT3lIqpd072
	 pGCgS20Iz3GEDX6o1Q04QeZdZ1HIWoxDIHmRx61n/Za7vtN2l71tg9x8M8BUhO0O5tmQH
	 VnjqSrLbMp81QAb8HqYTwgVFGoc3m8z7XjkdmMUkjF0T5BYmt7uWqKaH6Lu3OMAYpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjFwczEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61941606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjFwczEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2168D1F000D9;
	Tue, 29 Dec 2026 02:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512670;
	bh=6hIx9x5LQ3B+sQ7yr4LDLhL0si6LWHcgL5hlKTv7Wss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RjFwczEXxy+BEwyjp4vQ9CsS0zPNbI4slB5nLbKeMEgEmttEhNcBC6IYuWD2R3ilf
	 jpJO3kiGD8li79tUFPlPKppP2G1846NZmy1u+5OQrXb4YDbBb7lPUC2VRvnN/W3yvR
	 3hPqEk+57LFp4ADKNeIvTen3nMGEGnbE2G3bzFbm1NKBtpc+NjUXOFbKC7ecdT3T/s
	 fUQZe0O91rr9YQAQ94k441z0b2Hyyu1l+biqr1ycpaXfSI7b6MTiAnFkzgwj85UCAq
	 ks4orbxUKvztav6BQzgLQsQ9OapefuYBHRLAfg0n+P/D0PILg814xIgUjqcRfdJhWi
	 WiEAgaDpI2gNQ==
Message-ID: <sashiko-outbox-291115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/14] md/raid10: release the barrier while waiting
 for reshape metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229022432.3438712-4-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229022432.3438712-4-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:51:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] md/raid10: unlocked conf->reshape_safe update races across
  barrier release
- [Medium] md/raid10: redundant barrier drop before retry in
  raid10_write_request()
- [Medium] md/raid10: md_update_sb() repeat starvation from unlocked
  sb_wait writes
- [Low] md/raid10: inaccurate Fixes trailer citing 2953079c692d
--

commit dc92dd9c27a0cc8dd2fdede4b1082adc387cc8f9
Author: Li Youhong <liyouhong@kylinos.cn>

> md/raid10: release the barrier while waiting for reshape metadata
>
> raid10_write_request() updates mddev->reshape_position and waits for the
> superblock, before a write is issued to the data that is moved by
> reshape but not checkpointed yet. The barrier is held during the wait,
> so the write IO holds the reference of conf->nr_pending.
>
> reshape_request() does the same when it checkpoints the reshape
> progress: it takes the barrier, updates mddev->reshape_position, and
> waits for the superblock with the reference of conf->nr_pending held.
>
> raid10d writes the superblock, but it can't do that while it waits in
> freeze_array() for conf->nr_pending to drop. That is the case when it
> handles a read error at the same time:
>
> 1) The write IO, or the reshape thread, is waiting for the superblock
>    and holds the reference of conf->nr_pending;
> 2) raid10d is waiting in freeze_array(), and can't update the
>    metadata.
>
> Fix this problem by releasing the barrier while waiting for the
> superblock, in both raid10_write_request() and reshape_request().
>
> For a write IO, reshape can have made progress after the wait, and for
> a clustered array, another node can have started resyncing the range of
> the bio. So the write IO takes the barrier again, updates
> conf->reshape_safe, and starts again from the beginning of
> raid10_write_request().
>
> This was reproduced with a raid10 array during a data offset reshape,
> with read errors being handled all the time: a write IO, or the
> reshape thread at its checkpoint, waited for the superblock while
> raid10d waited in freeze_array(), and the array stopped responding.
>
> Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
> Fixes: 2953079c692d ("md: separate flags for superblock changes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Youhong <liyouhong@kylinos.cn>

[Severity: Low]
Should the second Fixes tag be dropped?  Commit 2953079c692d ("md: separate
flags for superblock changes") only renamed mddev->flags to mddev->sb_flags
without changing barrier handling; the wait while holding the barrier was
introduced by 3ea7daa5d7fd ("md/raid10: add reshape support").

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 1787641c706f2..934de180c198c 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1378,10 +1378,14 @@ static bool raid10_write_request(struct mddev *md=
dev, struct bio *bio,
>  		md_wakeup_thread(mddev->thread);
>  		mddev_add_trace_msg(conf->mddev,
>  			"raid10 wait reshape metadata");
> +		allow_barrier(conf);
>  		wait_event(mddev->sb_wait,
>  			   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags));

[Severity: Medium]
Can releasing the barrier here starve mddev->sb_wait waiters and amplify
superblock writes under concurrent write traffic?

With conf->nr_pending dropped, reshape_request() keeps advancing
conf->reshape_progress while conf->reshape_safe stays stale, and incoming
writes to that growing window keep passing wait_barrier() and setting
MD_SB_CHANGE_DEVS again.  If another write sets MD_SB_CHANGE_DEVS while
md_update_sb() is writing superblocks, bit_clear_unless() refuses to clear
MD_SB_CHANGE_PENDING and loops via goto repeat without waking
mddev->sb_wait, stalling both waiting writers and reshape_request().

> -
> +		wait_barrier(conf);
>  		conf->reshape_safe =3D mddev->reshape_position;

[Severity: High]
Can releasing the barrier let conf->reshape_safe advance past the position
actually persisted on disk?

wait_barrier() is a shared barrier and does not serialize updates to
mddev->reshape_position or conf->reshape_safe.  Once allow_barrier() drops
conf->nr_pending, reshape_request() can advance conf->reshape_progress and
overwrite mddev->reshape_position with a newer unpersisted value before the
waking writer copies it:

CPU0 (write W1)                       CPU1 (reshape_request)
mddev->reshape_position =3D P1
allow_barrier(conf)
wait_event(mddev->sb_wait, ...)
  (raid10d persists P1)
                                      raise_barrier(conf, 0)
                                      ... reshape [P1, P2) ...
                                      conf->reshape_progress =3D P2
                                      mddev->reshape_position =3D P2
                                      allow_barrier(conf)
wait_barrier(conf)
conf->reshape_safe =3D P2  <-- P2 not on disk yet

With conf->reshape_safe ahead of on-disk metadata, later writes to [P1, P2)
bypass checkpointing and reshape_request() can overwrite old-layout sectors
still needed on a crash restart, causing silent data corruption (and
skipping bitmap_ops->reshape_mark() for [P1, P2)).

This also races with end_reshape(), which sets conf->reshape_safe to
MaxSector before raid10_finish_reshape() resets mddev->reshape_position,
allowing a waking writer to clobber conf->reshape_safe back from MaxSector.

In reshape_request(), wait_barrier() similarly fails to serialize
conf->reshape_safe updates, and taking it before checking MD_RECOVERY_INTR
unnecessarily stalls an aborting reshape if freeze_array() is active.

Updating conf->reshape_safe under conf->device_lock, advancing it
monotonically only to a persisted position and never overwriting MaxSector,
would avoid these races.

> +
> +		allow_barrier(conf);
> +		goto retry;
>  	}

[Severity: Medium]
Is it necessary to drop the barrier and retry on non-clustered arrays here?

Calling allow_barrier() right after wait_barrier() drops conf->nr_pending
and wakes raise_barrier() in reshape_request().  Reshape can then start a
new chunk before goto retry re-enters regular_request_wait() ->
wait_barrier(), stalling the write for a second reshape chunk.

For non-clustered arrays, conf->reshape_progress only moves monotonically
away from a bio that did not span it, so keeping the barrier held and
continuing directly avoids the extra barrier round-trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D14
