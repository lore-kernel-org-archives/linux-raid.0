Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207612;
	b=d+/dCHx1gV06LgKQNbkOYrhXObqrqa63R4QnI0dmWvU9wsIVDX1Ftu75CmU/TDNGuS2o
	 O4yeQ9jrcRwD9WpDTtlgEAojSs7+h7Rvkr0+HPcOh7BXVsHVzmcwJwjmkHen0BGFLaBl8
	 0IEgqCM/aWUatnYL2RuD//XAtirkR1/sThO+mV7AinGuonSTIGlFEmIc+AJeKN+cYSot2
	 rxbHPVJ4pSL9KJIi7ddsojOD1kz96ieidjBCot9mFEo6VPtkmxkXbi9dhokQg1HHCnLFO
	 6vsxIou/gL/O3/l1XYatJ/S2JQd5eehNCi7zqS5R2WAXR6lkaZSwhgN/0L+OC17c3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H+I+qwpc7W1tlQAJnABsW5aZWwGq25AwpJo4BURUvbs=;
	b=rOyua6/vWeigzyrdZQp3DrN8OeogShfCMgHPDNZG6AYYNIq6xD1Qfkh8fdNFROpf2ZT5
	 qBDGcWWkzS6wqjFxcnqvyT3VX06v/lDDFICa8lsAJrwTBjuTqZTQOwr/nGlrOBugT3dED
	 InZFwJWlruR1Np5DbEuBD9/qHXPNIbqW11FuNTd3mDhpsNJDE7Hvg6bj0sj6JtgM6FzlM
	 ozJ+V0XHL4ppf5s/oM3T6tgowvhP2HmrZJYq3mVydpv+loRfcMqlJN9DdkcF2p6FiA9A3
	 yfmWWFfu2Dexg6qOTa/qidPYZPNHzJO9DTT+U0SQxzi3nkzhul1XQBd0yJBRlw/zlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ4pm3Mn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA9606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 14:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ4pm3Mn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58661F000D9;
	Fri, 25 Dec 2026 14:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207611;
	bh=H+I+qwpc7W1tlQAJnABsW5aZWwGq25AwpJo4BURUvbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZ4pm3MnXeEonxQv2sAN8/ZeP+KoW2qsXDlx/14BbWPKcy9xbpIEcnUrbrR6/ts4l
	 BS0+G6wRuFK5/yzHZKwoRTysbbzTDN1ICWkYi51pa4+y2HpdBYPwGFCddYUDpwPlTY
	 mR1Ne50Yp/fhMCYYAVXBP6PdVnjrWKZZYv8j8G9v8dli6nZuO2mg53ZJEUU4M0jsCk
	 UyVW4pQ43eWBnzNItqZjcxn4P4TpLuaKS5IgXuwLIZEVKMNFnwBaJQTKbNlxF2Vy97
	 yQc1+ScRya+ziQdk5vJxBy9KaZfleW5UAZwKDWCVNozrGMcvwcxVA1yU8V4oKQcw1R
	 JPAe2aUiOg98g==
Message-ID: <sashiko-outbox-288295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] md/md-bitmap: copy recently written chunks to a
 re-added member
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261225134811.333219-3-mc@raidlab.org>
References: <20261225134811.333219-1-mc@raidlab.org>
 <20261225134811.333219-3-mc@raidlab.org>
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
Date: Fri, 25 Dec 2026 14:06:51 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] md/md-bitmap: bitmap_load() misclassifies dirty bitmaps as
  fresh
- [High] md/md-bitmap: daemon re-arms pending on retained chunks,
  scanning O(N) irq-off
- [High] md/md-bitmap: retained chunks prevent page free, 2048x
  cond_end_sync() locking
- [Medium] md/md-bitmap: fresh stays true when degraded drops to 0
  without close_sync()
- [Medium] md/md-bitmap: fresh stays true during first recovery,
  clearing copied chunks
- [Medium] md/md-bitmap: bitmap_close_sync() clears fresh before initial
  counters clear
- [Medium] md/md-bitmap: __bitmap_resize() drops retained non-NEEDED
  counters
- [Medium] md/md-bitmap: data race on bitmap->fresh across close_sync,
  load, and daemon
- [Medium] md/md-bitmap: TOCTOU and data race on mddev->degraded in load
  and daemon
- [Medium] md/md-bitmap: bitmap_close_sync() clears fresh flag while
  still degraded
--

commit 0bec428bd1246a4f2f4e41e2f1852f8d6e94649b
Author: Miroslav Cimerman <mc@raidlab.org>

md/md-bitmap: copy recently written chunks to a re-added member

This commit keeps non-NEEDED bitmap counters from being cleared while an
array is degraded and copies those chunks during recovery, while using a
new bitmap->fresh flag to allow initially populated bitmap counters to
clear as before.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4eb56bf7ef856..6a06206f88e52 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
[ ... ]
> @@ -1499,6 +1501,17 @@ static void mddev_set_timeout(struct mddev *mddev,=
 unsigned long timeout,
>  	rcu_read_unlock();
>  }
> =20
> +/*
> + * A chunk that was written or copied shortly before a member failed is =
still
> + * counted, but not NEEDED. The member may have lost the data with its w=
rite
> + * cache, so a degraded array keeps the counters, and a recovery copies =
the
> + * chunks. The counters of a fresh bitmap are all set and are cleared as=
 usual.
> + */
> +static bool bitmap_keep_recent(struct bitmap *bitmap)
> +{
> +	return bitmap->mddev->degraded && !bitmap->fresh;
> +}

[Severity: Medium]
Should __bitmap_resize() also preserve plain non-zero counters when
bitmap_keep_recent() is true?

Live resize paths such as raid1_resize() invoke mddev->bitmap_ops->resize()
without requiring mddev->degraded =3D=3D 0, and __bitmap_resize() only migr=
ates
chunks matching NEEDED(*bmc_old):

drivers/md/md-bitmap.c:__bitmap_resize() {
	...
	bmc_old =3D md_bitmap_get_counter(&old_counts, block, &old_blocks, 0);
	set =3D bmc_old && NEEDED(*bmc_old);
	...
}

Resizing a degraded array before re-adding a failed member drops the
retained recent-write counters and their on-disk bits, so the subsequent
recovery skips those chunks.

[ ... ]
> @@ -1582,7 +1595,8 @@ static void bitmap_daemon_work(struct mddev *mddev)
>  			j |=3D PAGE_COUNTER_MASK;
>  			continue;
>  		}
> -		if (*bmc =3D=3D 1 && !bitmap->need_sync) {
> +		if (*bmc =3D=3D 1 && !bitmap->need_sync &&
> +		    !bitmap_keep_recent(bitmap)) {
>  			/* We can clear the bit */
>  			*bmc =3D 0;
>  			md_bitmap_count_page(counts, block, -1);

[Severity: High]
Does skipping the clear branch here cause bitmap_daemon_work() to fall
through into the else-if branch on every tick for every retained chunk?

When *bmc =3D=3D 1 and bitmap_keep_recent(bitmap) is true, execution enters
else if (*bmc && *bmc <=3D 2), which re-marks bp[page].pending =3D 1 via
md_bitmap_set_pending() and sets bitmap->allclean =3D 0.  That defeats
page-level pending skipping so every daemon_sleep tick scans all retained
chunks under a single spin_lock_irq(&counts->lock) hold, stalling local
IRQs and concurrent write I/Os for as long as the array stays degraded or
is recovering.

[Severity: High]
Keeping *bmc =3D=3D 1 throughout recovery also prevents md_bitmap_count_pag=
e()
from decrementing bp[page].count to zero and freeing counter pages via
md_bitmap_checkfree().  Does this defeat whole-page skipping in
bitmap_cond_end_sync()?

md_bitmap_get_counter() only skips a full page (2048 chunks) when
bp[page].map =3D=3D NULL.  While mddev->degraded remains non-zero until
md_reap_sync_thread() calls spare_active(), every recovered page stays
allocated, multiplying counts->lock acquisitions in bitmap_cond_end_sync()
(and bitmap_close_sync()) by 2048x on every daemon_sleep tick and pinning
all recovered counter pages in memory.

[Severity: Medium]
Can bitmap_daemon_work() clear chunks copied during the first recovery
before they are safely persisted, because bitmap->fresh stays true until
bitmap_close_sync() runs?

During recovery, __bitmap_start_sync() clears NEEDED_MASK and sets
RESYNC_MASK, and bitmap_cond_end_sync() periodically clears RESYNC_MASK
leaving plain *bmc =3D=3D 2.  Because bitmap->fresh is still true until
md_do_sync() drains recovery_active and calls bitmap_close_sync(),
bitmap_keep_recent() returns false and the daemon clears those copied
chunks 2 -> 1 -> 0 on disk, so an interrupted recovery leaves them uncopied
on a later re-add.

[ ... ]
> @@ -1882,6 +1904,7 @@ static void bitmap_close_sync(struct mddev *mddev)
>  		__bitmap_end_sync(bitmap, sector, &blocks, false);
>  		sector +=3D blocks;
>  	}
> +	bitmap->fresh =3D false;
>  }

[Severity: Medium]
Can bitmap->fresh remain stuck at true permanently if mddev->degraded drops
to zero without calling bitmap_close_sync()?

For example, raid1_reshape() shrinks a degraded RAID1 and lowers
mddev->degraded to 0 without launching a sync thread when no spares exist
(and clustered peer recovery via read_rdev() -> spare_active() does the
same).  With bitmap->fresh permanently true, bitmap_keep_recent() returns
false on all future member failures, reintroducing the lost write-cache
data corruption.

[Severity: Medium]
Does bitmap_close_sync() clear bitmap->fresh too early when a sync finishes
before bitmap_daemon_work() has had two daemon_sleep passes to clear the
initial counters from bitmap_load()?

bitmap_load() sets MD_RECOVERY_NEEDED right after initializing the counters
to 2.  On a degraded RAID5 with resync_offset < MaxSector,
raid5_sync_request() immediately skips the whole array and invokes
bitmap_close_sync() milliseconds later, turning bitmap_keep_recent() true
while all initial counters are still 2 and pinning every untouched chunk at
1 for the rest of the degraded lifetime.

[Severity: Medium]
Should bitmap_close_sync() avoid clearing bitmap->fresh while
mddev->degraded is still non-zero?

Running a check or repair scrub on a degraded array within 2 * daemon_sleep
of bitmap_load() completes via sync_request(max_sectors) ->
bitmap_close_sync() while md_reap_sync_thread() skips spare_active() due to
MD_RECOVERY_REQUESTED.  Clearing bitmap->fresh while still degraded traps
all remaining initial counters at 1, keeps all on-disk bitmap bits dirty,
and forces a subsequent re-add recovery to copy the entire array.

[Severity: Medium]
Is there a data race on bitmap->fresh between bitmap_close_sync() /
bitmap_load() and bitmap_keep_recent()?

bitmap_close_sync() writes bitmap->fresh =3D false on mddev->sync_thread wi=
th
no lock held, and bitmap_load() writes it before taking bitmap_info.mutex
after mddev->bitmap is already published during live bitmap hot-add, while
mddev->thread reads it concurrently:

mddev->sync_thread                mddev->thread
bitmap_close_sync()               md_check_recovery()
                                    bitmap_daemon_work()
                                      mutex_lock(&bitmap_info.mutex)
                                      spin_lock_irq(&counts->lock)
                                      bitmap_keep_recent()
  bitmap->fresh =3D false;                read bitmap->fresh  <-- data race

Without synchronization (or READ_ONCE()/WRITE_ONCE() under counts->lock),
the compiler can hoist the read out of bitmap_daemon_work()'s chunk loop
and clear *bmc =3D=3D 1 chunks after an aborted sync has cleared bitmap->fr=
esh.

[ ... ]
> @@ -2241,11 +2264,13 @@ static int bitmap_load(struct mddev *mddev)
>  	}
>  	bitmap_close_sync(mddev);
> =20
> -	if (mddev->degraded =3D=3D 0
> -	    || bitmap->events_cleared =3D=3D mddev->events)
> +	if (mddev->degraded =3D=3D 0 ||
> +	    bitmap->events_cleared =3D=3D mddev->events) {
>  		/* no need to keep dirty bits to optimise a
>  		 * re-add of a missing device */
>  		start =3D mddev->resync_offset;
> +		bitmap->fresh =3D mddev->degraded;
> +	}

[Severity: High]
Does setting bitmap->fresh when bitmap->events_cleared =3D=3D mddev->events
misclassify an existing non-stale dirty bitmap as fresh?

On a healthy array, bitmap_end_write() sets events_cleared =3D mddev->events
and writes it to disk while recently written chunks still have their
on-disk bitmap bits set.  If power fails and a 2-disk RAID1 is assembled
degraded with the surviving member, raid1_run() sets resync_offset =3D
MaxSector without bumping mddev->events, so bitmap_load() sees
events_cleared =3D=3D mddev->events and sets bitmap->fresh =3D true even th=
ough
BITMAP_STALE is clear.

md_bitmap_init_from_disk() then loads those dirty on-disk bits without
NEEDED_MASK, and because bitmap->fresh is true, bitmap_daemon_work() clears
them on disk and a re-add of the returning member skips them, leaving lost
writes uncopied.  Should bitmap->fresh only be set when BITMAP_STALE is set
or there is no permanent backing bitmap?

[Severity: Medium]
Can concurrent updates to mddev->degraded race with the double read here
and with bitmap_keep_recent() in bitmap_daemon_work()?

RAID personalities update mddev->degraded under conf->device_lock (for
example raid1_error()), while live bitmap hot-add paths such as
set_bitmap_file() call bitmap_load() without quiescing I/O:

CPU0 (set_bitmap_file)            CPU1 (raid1_error)
bitmap_load()
  if (mddev->degraded =3D=3D 0 || ...)
                                  spin_lock(&conf->device_lock)
                                  mddev->degraded++
                                  spin_unlock(&conf->device_lock)
  bitmap->fresh =3D mddev->degraded;  <-- sets fresh with stale events

Similarly, the plain read of bitmap->mddev->degraded in
bitmap_keep_recent() inside bitmap_daemon_work()'s chunk loop races with
raid*_error() and allows the compiler to hoist the load above the loop,
clearing remaining *bmc =3D=3D 1 chunks after a disk failure occurs mid-loo=
p.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225134811.3332=
19-1-mc@raidlab.org?part=3D2
