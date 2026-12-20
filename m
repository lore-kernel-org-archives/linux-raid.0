Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770737;
	b=j7SZ8qJcOZsA3PWEdpedrOVHpTdNXF7fVZ201LhlOyIDxnAa8D74EaZIV6Ik76mjs8rC
	 w+m6wkRFB2THACp4fUSSCoKUZwp8xM5nBH9/KWBAq404zyQKH99iXPV6KM3emb7aRxxZl
	 aQnPtW+MzwRfHchQAKRDSOW3sXeGA4aKgCaeN68+CpUdML+vgPQ+iVzQLIi5lpKBXeuaR
	 g8vILsOW4gRvRVt0JX51s4TGsszlYLq0h3SGn3Kol1ZGWoczuxncMlMWcFDunDRKvUgej
	 fjA9/F8vHwjvIpMWu0NTTJsC7rQLbyrNaUhjbHBVqDYEFnL8IUpP9xW463rIt67Nb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CuIXBNO69+tWmq6QVo4mlfHvgmerqEfd+Bv59iJJU8Y=;
	b=Z3SPwEB/JDXvXMEWvtJo7wqDLk7xFfmqIE2XT8V3CcNjirlvghPQ5DpNaUiZEPWUkn0z
	 Dn5h4B+YfVQcfCEQjRteHNPiRIngV96I/XQvc7DN4Un8MEm28eVHBghLkvw9JR58+gGk9
	 GgXj0lGU29WQyNYzl8xL5nKTl9159t9Oq7CXF7YZg2o4WDqmIXJrumTPrYYMg+8YtgmDq
	 zzSamwiz7kWp3Mm5l9jXWAco75jKTvc2WVsufY3uGZRmLG6ZJjY5jFZkTdFD6jG49dDe0
	 9HM4O7ioO1MhJcAKrShJS8SB9bCIMPKrUcUIGSMV1vVWRNvHGf9ze2dRO5BDd3NPuFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIEV5G37;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BA5606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 12:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIEV5G37
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FAD31F000D9;
	Sun, 20 Dec 2026 12:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797770737;
	bh=CuIXBNO69+tWmq6QVo4mlfHvgmerqEfd+Bv59iJJU8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FIEV5G374cdPwDdxJSbYJ+FuP2M58GuJ9c6vxxyCZm6rASZGJunhUIxhz3FOUXO+Z
	 /BYZldOqZUG9F6g3TKZ+w+tbK29M77Qkqzzo1FuQwoyjyGHp553h6H48l3ZSabz65Z
	 V7lqvheffEfZ2cDJ7lCsSqGDwVaToFhZz4fJt5vt4yFUk+vBKqphGYl2/9TR88S4T0
	 6FlQr3r69MLojFsS135RdtP9sladsTsWn+6k9fGz8eUws29ShIbI11GGaqhdrz/1f+
	 4bGFFO6VMJAxvfS+/TMy9FJSmc3g5tYFhek3M7h6xQ2RP50HWfb1kDbNd20FWp/qoo
	 UdHUgJHbu/1Fw==
Message-ID: <sashiko-outbox-280353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] md/raid1,raid10: check for blocked rdevs after
 the bitmap flush
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykola Marzhan" <mykola@meshstor.io>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261220122702.238346-3-mykola@meshstor.io>
References: <20261220122702.238346-1-mykola@meshstor.io>
 <20261220122702.238346-3-mykola@meshstor.io>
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
Date: Sun, 20 Dec 2026 12:45:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/raid1,raid10: I/O hang when MD_FAILLAST_DEV and MD_BROKEN
  suppress wakeup
- [High] md/raid1: raid1d() self-deadlock on FailFast read error with
  write-behind
- [Medium] md/raid10: raid1_has_blocked_rdev() bounces all rdevs'
  nr_pending cachelines
- [Medium] md/raid1: write-behind deadlock with
  bitmap_wait_behind_writes()
- [Medium] md/raid1,raid10: repeated flush_pending_writes() per
  retry_list item
--

commit 02b7c4d6d9a71b210fe9bc738ac7e5bdbb526d08
Author: Mykola Marzhan <mykola@meshstor.io>

md/raid1,raid10: check for blocked rdevs after the bitmap flush

This commit checks for blocked member devices in flush_bio_list() after
flushing the write-intent bitmap and re-queues pending writes onto
pending_bio_list so raid1d() or raid10d() submits them after the
superblock update.

> diff --git a/drivers/md/raid1-10.c b/drivers/md/raid1-10.c
> index 341a9785e3f26..ec8d65a7d3014 100644
> --- a/drivers/md/raid1-10.c
> +++ b/drivers/md/raid1-10.c
> @@ -176,21 +176,53 @@ static inline void raid1_prepare_flush_writes(struc=
t mddev *mddev)
>  	mddev->bitmap_ops->unplug(mddev, current->bio_list =3D=3D NULL);
>  }
> =20
> -static inline void flush_bio_list(struct mddev *mddev, struct bio *bio,
> -				  wait_queue_head_t *wait)
> +/* Has a member failed and the superblock does not record that yet? */
> +static inline bool raid1_has_blocked_rdev(struct mddev *mddev)
>  {
> +	struct md_rdev *rdev;
> +	bool blocked =3D false;
> +
> +	rcu_read_lock();
> +	rdev_for_each_rcu(rdev, mddev) {
> +		if (rdev->raid_disk >=3D 0 && test_bit(Blocked, &rdev->flags)) {
> +			blocked =3D true;
> +			break;
> +		}
> +	}
> +	rcu_read_unlock();
> +
> +	return blocked;
> +}

[Severity: Medium]
Can scanning every rdev here cause cross-core cacheline bouncing on
multi-disk RAID10 arrays?

In struct md_rdev, flags, raid_disk, and the hot atomic nr_pending sit in
the same 64-byte cacheline on 64-bit kernels.  Because flush_bio_list()
runs on every write unplug when a bitmap is enabled (including
md-llbitmap), parallel writers across independent RAID10 mirror pairs will
pull every unrelated disk's nr_pending cacheline into Shared state on each
unplug.  Maintaining a read-mostly blocked-rdev counter on struct mddev
would keep the common case O(1) without touching per-rdev cachelines.

[ ... ]

> +static inline bool flush_bio_list(struct mddev *mddev, struct bio_list *=
bios,
> +				  wait_queue_head_t *wait, bool force)
> +{
> +	struct bio *bio;
> +
>  	/* flush any pending bitmap writes to disk before proceeding w/ I/O */
>  	raid1_prepare_flush_writes(mddev);
>  	if (wq_has_sleeper(wait))
>  		wake_up(wait);
> =20
> -	while (bio) { /* submit pending writes */
> -		struct bio *next =3D bio->bi_next;
> +	if (!force && raid1_has_blocked_rdev(mddev))
> +		return false;

[Severity: High]
Can this hang pending writes permanently when MD_FAILLAST_DEV is enabled
and the bitmap flush fails on the last working disk?

When raid1_prepare_flush_writes() fails on the last In_sync disk inside
raid1d() or raid10d(), super_written() -> md_error() -> raid1_error() (or
raid10_error()) sets MD_BROKEN, and because MD_FAILLAST_DEV is set, falls
through to set Blocked and MD_SB_CHANGE_DEVS.  Back in md_error(), the
!test_bit(MD_BROKEN, &mddev->flags) check skips waking mddev->thread.

flush_bio_list() then returns false, and flush_pending_writes() in both
raid1.c and raid10.c re-queues the bios without calling
md_wakeup_thread(mddev->thread).  If retry_list is empty, raid1d() or
raid10d() returns to md_thread(), which sleeps indefinitely when
thread->timeout is MAX_SCHEDULE_TIMEOUT (always for md-llbitmap, and for
md-bitmap when allclean is set).  md_check_recovery() never runs to clear
Blocked, so the queued writes hang forever and pin mddev->active_io.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 95f2d78e434ec..de2ca8d72049f 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c

[ ... ]

> @@ -944,8 +945,18 @@ static void flush_pending_writes(struct r1conf *conf)
>  		 */
>  		__set_current_state(TASK_RUNNING);
>  		blk_start_plug(&plug);
> -		flush_bio_list(conf->mddev, bio, &conf->wait_barrier);
> +		done =3D flush_bio_list(conf->mddev, &bios, &conf->wait_barrier,
> +				      READ_ONCE(conf->array_frozen));

[Severity: Medium]
Can this deadlock with wait_behind_writes() in RAID1 write-behind mode
when reconfig_mutex is held without array_frozen being set?

If the non-WriteMostly copy of a write-behind bio completes while the
WriteMostly copy is still queued, raid1_end_write_request() completes the
master bio and drops mddev->active_io while behind_writes stays non-zero.
A concurrent STOP_ARRAY (or bitmap removal via location_store() or
SET_BITMAP_FILE) can then suspend and lock the array without calling
quiesce() or setting conf->array_frozen:

CPU0 (STOP_ARRAY)                 CPU1 (raid1d)
mddev_suspend_and_lock()
  mddev_suspend() // active_io=3D=3D0
  mddev_lock()    // reconfig_mutex
mddev_detach()
  wait_behind_writes()
    wait_event(behind_writes=3D=3D0)  md_check_recovery()
                                    mddev_trylock() -> fails
                                  flush_pending_writes()
                                    flush_bio_list(..., force=3D0)
                                      Blocked -> false  <-- deadlock

Because raid1d() cannot acquire reconfig_mutex to clear Blocked and
refuses to submit the WriteMostly bio while Blocked is set, behind_writes
never drops to zero and the task hangs permanently holding reconfig_mutex.

>  		blk_finish_plug(&plug);
> +
> +		if (!done) {
> +			/* a member is blocked: retry after the superblock update */
> +			spin_lock_irq(&conf->device_lock);
> +			bio_list_merge_head(&conf->pending_bio_list, &bios);
> +			spin_unlock_irq(&conf->device_lock);
> +			/* freeze_array() may have missed these writes */
> +			wake_up_barrier(conf);
> +		}

[Severity: High]
Can re-queuing write-behind bios here cause raid1d() to self-deadlock on a
FailFast read error?

With a bitmap, max_write_behind > 0, a FailFast disk A, and a WriteMostly
disk W, a failing disk A can leave a WriteMostly bio on pending_bio_list
(with behind_writes > 0) and an R1BIO_ReadError entry on retry_list.  In
raid1d()'s loop, flush_pending_writes() sees disk A is Blocked and leaves
the WriteMostly bio queued, then raid1d() immediately handles retry_list
before md_check_recovery() runs:

  raid1d()
    -> handle_read_error()   // FailFast skips freeze_array()
      -> raid1_read_request() // read_balance() picks WriteMostly disk W
        -> wait_behind_writes() // sleeps for behind_writes =3D=3D 0

Because raid1d() is the thread responsible for clearing Blocked and
flushing pending_bio_list, behind_writes can never reach zero and raid1d()
deadlocks permanently.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 01edde931cb0f..f879188e352df 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -895,8 +896,18 @@ static void flush_pending_writes(struct r10conf *con=
f)
>  		__set_current_state(TASK_RUNNING);
> =20
>  		blk_start_plug(&plug);
> -		flush_bio_list(conf->mddev, bio, &conf->wait_barrier);
> +		done =3D flush_bio_list(conf->mddev, &bios, &conf->wait_barrier,
> +				      READ_ONCE(conf->array_freeze_pending));
>  		blk_finish_plug(&plug);
> +
> +		if (!done) {
> +			/* a member is blocked: retry after the superblock update */
> +			spin_lock_irq(&conf->device_lock);
> +			bio_list_merge_head(&conf->pending_bio_list, &bios);
> +			spin_unlock_irq(&conf->device_lock);
> +			/* freeze_array() may have missed these writes */
> +			wake_up_barrier(conf);
> +		}

[Severity: Medium]
Does re-queuing bios onto pending_bio_list cause raid1d() and raid10d() to
repeat flush_pending_writes() for every retry_list entry while an rdev
stays Blocked?

Both daemon loops call flush_pending_writes() on each iteration while
draining conf->retry_list.  When Blocked persists across iterations (for
example on external metadata arrays waiting for mdmon to clear Blocked),
conf->pending_bio_list.head stays non-NULL, so draining N retry_list items
re-runs bitmap_ops->unplug(), the rdev list walk, and two non-exclusive
wake_up(&conf->wait_barrier) calls (one in flush_bio_list() and one here)
N times, repeatedly waking barrier waiters to contend on resync_lock.
Stopping flush attempts for the rest of the loop once flush_pending_writes()
defers on a blocked rdev would avoid this thrashing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220122702.2383=
46-1-mykola@meshstor.io?part=3D2
