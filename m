Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207470;
	b=BW9z3tHfxXdjlekHwlPCIlA1izPp7sMO4toip4IyvTm157n6ZlTN1ImcRJdOT/Adon6O
	 mBxoTsyLtW2avYVfsq0uUFMwvhNHhTc011yhthq4b4g4PBgGZvz098dC2cnzbNpDI/0xf
	 Yl3m4uMsl4ZCxWoDCSnoPxbi1EBQjPcmZkGtnJb6lpf2sv6XSks0MEBl2yRN0p843j93t
	 OOS97hsZgRiUCe96fEY3LNgq/w1Txl+PeVkRyVZlxVC5Vj8N9/axESRQm3MnzXbHn4tHa
	 2rxB5ZeDLjMSl23YgH2a56qo73OYCerIMJvsk4+1mLJRt2y6Amp5wTzpv9PkriWyNPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LB42yNkCRHM5/dacmxi3uLFeTDRkkelyg3hAe52cmBQ=;
	b=uBTrrMH+V+bJDm5hx8X3GNcbFElqIA0wrua0nFPYo+N8GwWifmMCJSK5SpXiYSljy3eL
	 lIcyfAPiR2f82UV1b1arbdxzc25b9c20VdgY/twZhjocr0pHP1/Ae8UZI/GICcz/QRSH9
	 9K0LPwWv+A7NZO8iEEwBiUZ3L35SQF1f4twshTDW9r8LdcFS5NEegH8lS9p+/cB9BrCAt
	 Nv1mTUKM/NIfHPNRCMz+K4/nYgXuRPmldkrKzQdVS7m8eFHLIR0f7XYCNIAX4xa01OEZ5
	 +We2OPlgkoor4Se8EEs8UEeqKR1lJkRFkrqo0qv+ekq6qu09bVtSzl8uZ2UX5IiICdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf03C3Og;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F2A606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 14:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf03C3Og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685EC1F000D9;
	Fri, 25 Dec 2026 14:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207469;
	bh=LB42yNkCRHM5/dacmxi3uLFeTDRkkelyg3hAe52cmBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nf03C3Og8ADQ672THu28iBdx6AaO81Ip0soV8Qi0/6zFeD9FoHqAKXz2FBgw0qT9L
	 P+MiIqJYM8sHq3sp2i2ztlBPKuwxy5g9ql8+hWtzS+Z+/fMganEzI+ngY5WzJSRZYK
	 kWx8rChTA5SqCveW1QuuhMrpZnFqmhABrTKclEdaDotkuQ42iNN8q2oRXLQSomkCtD
	 UNK8Yobrd19mnoSfqCxk14/WjCNiFUdD+QzxG1TdCnEx1+qlZ+E8tekPKvUbyF7O5I
	 xQpVFGwOYGBfXnLCifJy4/IyEIClO/fUyvpXoawhyXoX1zKogboQzXpJyDm39yFdPO
	 i+vQKMI1VVq7g==
Message-ID: <sashiko-outbox-288294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] md/md-bitmap: flush all members before clearing
 bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261225134811.333219-4-mc@raidlab.org>
References: <20261225134811.333219-1-mc@raidlab.org>
 <20261225134811.333219-4-mc@raidlab.org>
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
Date: Fri, 25 Dec 2026 14:04:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] md/md-bitmap: bitmap_flush() omits wait after third
  daemon_work pass
- [Medium] md/md-bitmap: bitmap_daemon_work() flushes members when bits
  cannot clear
- [Medium] md: __md_stop_writes() skips bitmap_flush() when BITMAP_STALE
  is set
- [Medium] md/md-bitmap: UAF of mddev->sb_wait in end_member_flush() on
  teardown
- [Medium] md/md-bitmap: bitmap_flush() races with mddev->thread outside
  bitmap_info.mutex
- [Medium] md/md-bitmap: back-to-back uncoalesced member flushes in
  bitmap_daemon_work()
- [Low] md/md-bitmap: bitmap_destroy() waits for flushes under
  bitmap_info.mutex
--

commit 268e8b432209ac8c9da21db6efad77ae195a0bf5
Author: Miroslav Cimerman <mc@raidlab.org>

md/md-bitmap: flush all members before clearing bits

This commit flushes all active array members after bitmap_daemon_work()
sets chunk counters to 1, and only clears those counters on a later run
once every member flush has succeeded.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 6a06206f88e52..a78ce7ac84df6 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c

[ ... ]

> @@ -501,6 +505,64 @@ static void write_sb_page(struct bitmap *bitmap, uns=
igned long pg_index,
>  	} while (wait && md_super_wait(mddev) < 0);
>  }
> =20
> +static void end_member_flush(struct bio *bio)
> +{
> +	struct md_rdev *rdev =3D bio->bi_private;
> +	struct mddev *mddev =3D rdev->mddev;
> +	struct bitmap *bitmap =3D mddev->bitmap;
> +
> +	if (bio->bi_status) {
> +		pr_err("%s: flush of %pg failed, error %d\n", mdname(mddev),
> +		       rdev->bdev, blk_status_to_errno(bio->bi_status));
> +		/* two members can fail at the same time */
> +		WRITE_ONCE(bitmap->members_flushed, false);
> +		md_error(mddev, rdev);
> +	}
> +
> +	bio_put(bio);
> +	rdev_dec_pending(rdev, mddev);
> +	if (atomic_dec_and_test(&bitmap->pending_flushes))
> +		wake_up(&mddev->sb_wait);
> +}

[Severity: Medium]
Can wake_up(&mddev->sb_wait) cause a use-after-free on struct mddev
during teardown?

Once atomic_dec_and_test(&bitmap->pending_flushes) drops to 0,
bitmap_wait_flushes() can return immediately on the wait_event() fast
path without taking mddev->sb_wait.lock.  Nothing pins struct mddev
after that, so a tearing-down dm-raid target can free it before
wake_up() runs:

CPU0                                  CPU1
end_member_flush()
  atomic_dec_and_test(
      &bitmap->pending_flushes)
                                      raid_dtr()
                                        md_stop()
                                          bitmap_destroy()
                                            bitmap_wait_flushes()
                                        raid_set_free(rs)
                                          kfree(rs)
  wake_up(&mddev->sb_wait)
    <-- use-after-free

Using wake_up_var() with wait_var_event(), or synchronizing completion
under a lock or struct completion, avoids accessing mddev->sb_wait after
the last flush reference is dropped.

[ ... ]

> @@ -1595,7 +1670,7 @@ static void bitmap_daemon_work(struct mddev *mddev)
>  			j |=3D PAGE_COUNTER_MASK;
>  			continue;
>  		}
> -		if (*bmc =3D=3D 1 && !bitmap->need_sync &&
> +		if (*bmc =3D=3D 1 && !bitmap->need_sync && flushed &&
>  		    !bitmap_keep_recent(bitmap)) {
>  			/* We can clear the bit */
>  			*bmc =3D 0;
> @@ -1605,10 +1680,16 @@ static void bitmap_daemon_work(struct mddev *mdde=
v)
>  			*bmc =3D 1;
>  			md_bitmap_set_pending(counts, block);
>  			bitmap->allclean =3D 0;
> +			need_flush =3D true;
>  		}
>  	}
>  	spin_unlock_irq(&counts->lock);
> =20
> +	/* no flush if the counters are kept anyway, or if it can only fail */
> +	if (need_flush && !bitmap_keep_recent(bitmap) &&
> +	    !test_bit(MD_BROKEN, &mddev->flags))
> +		bitmap_flush_members(bitmap);
> +
>  	md_bitmap_wait_writes(bitmap);

[Severity: Medium]
Should this also check !bitmap->need_sync and
bitmap_enabled(bitmap, true) before calling bitmap_flush_members()?

On external-metadata arrays, bitmap_daemon_work() does not clear
bitmap->need_sync, so *bmc =3D=3D 1 counters cannot be cleared and fall
through to set need_flush =3D true and bitmap->allclean =3D 0.  That flushes
every member on every daemon_sleep tick even on an idle array, and on
all three passes of bitmap_flush().  The same unnecessary flushes happen
when BITMAP_STALE is set or storage.filemap is NULL, since cleared bits
are never written to disk.

[Severity: Medium]
Can member flushes started here be left unawaited by __md_stop_writes()
when BITMAP_STALE is set or storage.filemap is NULL?

md_check_recovery() runs bitmap_daemon_work() under
md_bitmap_enabled(mddev, false), which ignores BITMAP_STALE and
storage.filemap.  __md_stop_writes() gates bitmap_ops->flush() on
md_bitmap_enabled(mddev, true), which returns false in those cases (or
if a concurrent bitmap write error sets BITMAP_STALE while a flush is in
flight).

Callers that do not immediately destroy the bitmap, such as dm-raid's
raid_postsuspend() and md_set_readonly(), then return while flush bios
remain in flight on member devices.

[Severity: Medium]
Does this issue two back-to-back, uncoalesced hardware flushes per
member on every steady-state daemon tick?

On internal bitmaps, bitmap_flush_members() submits a
REQ_OP_WRITE | REQ_PREFLUSH bio to each active rdev->bdev, and right
afterward in the same pass filemap_write_page() -> md_write_metadata()
submits a REQ_PREFLUSH | REQ_FUA write to the same rdev->bdev.  Because
the first flush is already running in blk_kick_flush(), the block flush
state machine cannot coalesce them and dispatches a second sequential
cache flush once the first completes.

This doubles periodic flush-induced latency spikes on steady-state write
workloads and contradicts the commit message's statement that each
member gets one flush every 5 seconds.

[ ... ]

> @@ -2024,10 +2105,13 @@ static void bitmap_flush(struct mddev *mddev)
>  	 * that can be
>  	 */
>  	sleep =3D mddev->bitmap_info.daemon_sleep * 2;
> +	bitmap_wait_flushes(bitmap);
>  	bitmap->daemon_lastrun -=3D sleep;
>  	bitmap_daemon_work(mddev);
> +	bitmap_wait_flushes(bitmap);
>  	bitmap->daemon_lastrun -=3D sleep;
>  	bitmap_daemon_work(mddev);
> +	bitmap_wait_flushes(bitmap);
>  	bitmap->daemon_lastrun -=3D sleep;
>  	bitmap_daemon_work(mddev);
>  	if (mddev->bitmap_info.external)

[Severity: Medium]
Can bitmap_flush() race with mddev->thread because bitmap_wait_flushes()
and daemon_lastrun updates run outside mddev->bitmap_info.mutex?

All callers of __md_stop_writes() invoke bitmap_flush() while
mddev->thread is still running md_check_recovery() ->
bitmap_daemon_work().  If mddev->thread starts a flush after
bitmap_flush() observes pending_flushes =3D=3D 0, pass 1 bails out early:

CPU0 (mddev->thread)                  CPU1 (__md_stop_writes)
bitmap_daemon_work()
  mutex_lock(&bitmap_info.mutex)
  sweep chunk A (2 -> 1)
  spin_unlock_irq(&counts->lock)
                                      bitmap_flush()
                                        bitmap_wait_flushes() // sees 0
                                        bitmap->daemon_lastrun -=3D sleep
                                        bitmap_daemon_work()
                                          mutex_lock(&bitmap_info.mutex)
  bitmap_flush_members()
  mutex_unlock(&bitmap_info.mutex)
                                          if (pending_flushes)
                                            goto done; <-- skips pass 1

A chunk dirtied just before quiesce() is then only moved 2 -> 1 on pass
2 and cleared to BITMAP_PAGE_PENDING on pass 3, leaving its bitmap page
unwritten and causing unnecessary resync on the next assembly.  Holding
bitmap_info.mutex across the flush loop would close the race and also
protect the daemon_lastrun updates.

[Severity: Medium]
Should bitmap_wait_flushes(bitmap) also be called after the third
bitmap_daemon_work(mddev) pass?

Pass 3 can still invoke bitmap_flush_members(), for example on an
external-metadata array with bitmap->need_sync set or after a non-fatal
member flush failure on pass 2, and neither md_super_wait() nor
bitmap_update_sb() waits on bitmap->pending_flushes.

As a result, __md_stop_writes() can write a clean superblock and callers
such as dm-raid's raid_postsuspend() and md_set_readonly() can return
while member flush bios are still in flight.

[ ... ]

> @@ -2122,6 +2206,7 @@ static void bitmap_destroy(struct mddev *mddev)
>  		mddev_destroy_serial_pool(mddev, NULL);
> =20
>  	mutex_lock(&mddev->bitmap_info.mutex);
> +	bitmap_wait_flushes(bitmap);
>  	spin_lock(&mddev->lock);
>  	mddev->bitmap =3D NULL; /* disconnect from the md device */
>  	spin_unlock(&mddev->lock);

[Severity: Low]
Does waiting for member flushes inside mddev->bitmap_info.mutex stall
/proc/mdstat readers across the system?

md_seq_show() iterates all_mddevs and acquires bitmap_info.mutex on
every array.  During online bitmap removal (such as location_store(),
which calls bitmap_destroy() without bitmap_flush()), a slow or hanging
member flush blocks all /proc/mdstat readers uninterruptibly until it
completes.

Passing bitmap directly to end_member_flush() would let bitmap_destroy()
disconnect mddev->bitmap and release bitmap_info.mutex before waiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225134811.3332=
19-1-mc@raidlab.org?part=3D3
