Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309667;
	b=q4QXXopX8yUgEDggCiM43K/OJx71wMXL1zM9ghagTH7Usyw2dNNObI+cuo/EY/vVHn68
	 pDNSo1kTkVsDYJAhVezZIM3dTKrJ/3zVMP4wmOW2MfrQCtugUHaBMnQ7uHj5HFau4S4NB
	 YsBWMJW3FV6Ml6Kg7x1ezWONjR3Lp/Vk7iudYUTtY+E1DKPdKfcGbt7IYlaZ22tbWzz/n
	 bE0n8xv6QRhnrFpfgOzzJJALNqR4l1oH3COV/czM4cOSplyRB7+NhUv9ghmg6TzBr+HPS
	 s0mvnjWWrKGNoiHM9+oCUWJVGzt5e91Lo1mYJxnwk7a4Gm4ofaShA7GBBsSgtjgCkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eNqfN4kyQMtbkif/FYPm0wosNlVsEcd5BbGjSMDtxbY=;
	b=Gc2KNpgZzg63VKwkIhJGIn5+pY1Krfi4XZgjxiar3EHmCF0Rcu61HEhQPj9cLXQTI5iL
	 BgHmF96+i0BH2aWxjTh4USW/dCNCpfjDxLO0De14C9shqlVjUHg4c59APDYb6LOUbHc7N
	 ldQbf8Jk0X90xcP7A1VdO2gtZT1sVUTaB8/Jux8QkMJTUJHWHyZFLVMDxAxqAktZPelCB
	 R9QsQLTxABRBpBSe7kFUs+Ghf4oGeNmOqF/Rbqtq/yFS8BmxEQHu4jiDDOWpCz8GmYBkH
	 8XHHPTR3krDjmg9fZ1vDPu7WgBJBoApyrzacqErjfMt3wKpHr6yn8gRIVIJHhS0nTXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9k3BlM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCEB606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9k3BlM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2AF1F000D9;
	Sat, 26 Dec 2026 18:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309667;
	bh=eNqfN4kyQMtbkif/FYPm0wosNlVsEcd5BbGjSMDtxbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9k3BlM+9HCdO4AxDI9SLMncViNqwbHOe4SsWMYu86OdzljqI74ZJuVAGiuwh/Jx/
	 JV1eInJc53NZOfLth+PNShmVvBp/U+JEXm/5thKX59FQeGyHE1EeoPldZz5IS1wb/U
	 xpiJE5cSvP1mT02I/51kUPBC+JhRdnzSmjb6P8xT9HI+RG4jXQ4o5MatKRDueS2z0q
	 36PDYekW29rjPzYLIcMN6AmrYKPS7c+eJSL6XFaWZiNT1nFW403/lWQrxERDPlL9ry
	 IbLVFRP97ztPuhnh2pW0bguP/jCD6Jjjj0RBc53ExSybp2xmmJ5EF0eMrppHRM79R4
	 G0ZXZtxr/ZAWg==
Message-ID: <sashiko-outbox-289168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] md/md-bitmap: flush all members before clearing
 bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261226180502.1118456-4-mc@raidlab.org>
References: <20261226180502.1118456-1-mc@raidlab.org>
 <20261226180502.1118456-4-mc@raidlab.org>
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
Date: Sat, 26 Dec 2026 18:27:46 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] md/md-bitmap: bitmap_daemon_work() flushes members when bits
  cannot clear
- [Medium] md/md-bitmap: bitmap_flush() omits wait after third
  daemon_work pass
- [Medium] md/md-bitmap: bitmap_flush() races with mddev->thread outside
  mutex
- [Medium] md/md-bitmap: bitmap_daemon_work() flushes members on hot
  steady writes
- [Medium] md: __md_stop_writes() skips bitmap_flush() when BITMAP_STALE
  or no filemap
- [Medium] md/md-bitmap: level_store() does not wait for pending member
  flushes
- [Low] md/md-bitmap: bitmap_destroy() waits for flushes under
  bitmap_info.mutex
--

commit f7604dd333f2b5a1e16eb3e4d5fb5f19bb14ed0e
Author: Miroslav Cimerman <mc@raidlab.org>

md/md-bitmap: flush all members before clearing bits

This commit flushes all active array members after bitmap_daemon_work()
decrements bitmap counters to 1 and only clears those counters on the next
run once all member flushes have succeeded.  It also waits for in-flight
member flushes in bitmap_flush() and bitmap_destroy().

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 6c3b84a676771..723d300c177aa 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c

[ ... ]

> @@ -499,6 +503,60 @@ static void write_sb_page(struct bitmap *bitmap, uns=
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
> +	/* the bitmap and the mddev can be freed after this */
> +	atomic_dec_and_wake_up(&bitmap->pending_flushes);
> +}

[Severity: Medium]
Can this md_error() call race with an online personality takeover in
level_store() and cause a use-after-free on the old personality private dat=
a?

bitmap_flush_members() submits async flush bios tracked only by
bitmap->pending_flushes, not mddev->active_io or bitmap->behind_writes.
During a level takeover (for example RAID1 to RAID5), mddev_detach() stops
mddev->thread and waits for behind writes, but does not wait for
bitmap->pending_flushes before level_store() swaps mddev->pers and
mddev->private, frees oldpriv, and drops the oldpers module reference:

CPU0                            CPU1
level_store()
  mddev_suspend_and_lock()
  mddev_detach()
    md_unregister_thread(...)
                                end_member_flush()
                                  md_error(mddev, rdev)
                                    oldpers->error_handler(...)
  mddev->pers =3D pers
  mddev->private =3D priv
  oldpers->free(mddev, oldpriv)
                                      access oldpriv  <-- use-after-free
  put_pers(oldpers)

If md_error() races with the two pointer updates, it can also invoke one
personality's error_handler() on the other personality's private struct.
Draining bitmap->pending_flushes in mddev_detach() after stopping
mddev->thread would close this race.

[ ... ]

> @@ -1594,7 +1665,8 @@ static void bitmap_daemon_work(struct mddev *mddev)
>  		 * lost the data with its write cache, so a degraded array
>  		 * keeps the counters, and a recovery copies the chunks.
>  		 */
> -		if (*bmc =3D=3D 1 && !bitmap->need_sync && !mddev->degraded) {
> +		if (*bmc =3D=3D 1 && !bitmap->need_sync && !mddev->degraded &&
> +		    flushed) {
>  			/* We can clear the bit */
>  			*bmc =3D 0;
>  			md_bitmap_count_page(counts, block, -1);
> @@ -1603,10 +1675,16 @@ static void bitmap_daemon_work(struct mddev *mdde=
v)
>  			*bmc =3D 1;
>  			md_bitmap_set_pending(counts, block);
>  			bitmap->allclean =3D 0;
> +			need_flush =3D true;
>  		}
>  	}
>  	spin_unlock_irq(&counts->lock);

[Severity: Medium]
Doesn't setting need_flush on every 2 -> 1 transition force periodic member
flushes during sustained writes to hot chunks even when no bits are cleared?

Previously, repeated writes to an active working set oscillated counters
between 2 and 1 in bitmap_start_write() and bitmap_daemon_work() without
issuing bitmap writes or member flushes.  With this regression, every
daemon_sleep interval triggers a full-array REQ_OP_WRITE | REQ_PREFLUSH on
all volatile-cache members (and bitmap/time_base allows lowering daemon_sle=
ep
down to 1 jiffy), causing recurring tail-latency spikes and throughput drop=
s.

> +	/* no flush if the counters are kept anyway, or if it can only fail */
> +	if (need_flush && !mddev->degraded &&
> +	    !test_bit(MD_BROKEN, &mddev->flags))
> +		bitmap_flush_members(bitmap);

[Severity: Medium]
Should this condition also check !bitmap->need_sync and
!test_bit(BITMAP_STALE, &bitmap->flags)?

For external-metadata bitmaps (mddev->bitmap_info.external !=3D 0),
bitmap_daemon_work() does not clear bitmap->need_sync until userspace writes
true to sysfs bitmap/can_clear.  While need_sync stays set, counters at 1
keep setting need_flush =3D true on every daemon_sleep pass, issuing contin=
uous
member flushes on an idle array even though no bits can be cleared.

Likewise, after md_bitmap_file_kick() sets BITMAP_STALE, bitmap page writeo=
ut
is skipped below, yet bitmap_flush_members() still runs every daemon_sleep.

[Severity: Medium]
What drains member flushes started here when BITMAP_STALE is set or
bitmap->storage.filemap is NULL?

md_check_recovery() calls bitmap_daemon_work() whenever
md_bitmap_enabled(mddev, false) is true, which ignores BITMAP_STALE and
storage.filemap.  However, __md_stop_writes() gates bitmap_flush() on
md_bitmap_enabled(mddev, true), which returns false in both cases.

If a flush is started in that state, or a concurrent bitmap write error sets
BITMAP_STALE while a flush is in flight, __md_stop_writes() skips
bitmap_flush() and returns with flush bios still pending.  Callers that do
not destroy the bitmap (such as dm-raid's raid_postsuspend(),
md_set_readonly(), and md_notify_reboot()) then proceed while member flushes
and end_member_flush() -> md_error() callbacks are still active.

[ ... ]

> @@ -2021,10 +2099,13 @@ static void bitmap_flush(struct mddev *mddev)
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
Should bitmap_flush() also call bitmap_wait_flushes(bitmap) after the third
bitmap_daemon_work(mddev) call?

The third pass can still call bitmap_flush_members(), for example on an
external-metadata array with bitmap->need_sync set or after a non-In_sync
replacement disk fails its flush in pass 2.  Neither md_super_wait() nor
bitmap_update_sb() waits on bitmap->pending_flushes.

Without a trailing wait, __md_stop_writes() can mark mddev->in_sync =3D 1 a=
nd
write a clean superblock while member flushes are still in flight, and
callers that do not destroy the bitmap (raid_postsuspend(),
md_set_readonly(), md_notify_reboot()) return with active flush bios.

[Severity: Medium]
Can bitmap_flush() race with mddev->thread because bitmap_wait_flushes() and
bitmap->daemon_lastrun -=3D sleep run outside mddev->bitmap_info.mutex?

__md_stop_writes() calls bitmap_flush() while mddev->thread is still running
md_check_recovery() -> bitmap_daemon_work() without reconfig_mutex:

CPU0 (bitmap_flush)             CPU1 (mddev->thread)
                                bitmap_daemon_work()
                                  mutex_lock(&bitmap_info.mutex)
                                  sweep chunk A (2 -> 1)
bitmap_wait_flushes()
  pending_flushes =3D=3D 0
bitmap->daemon_lastrun -=3D sleep
bitmap_daemon_work()
  mutex_lock(...) [blocks]
                                  bitmap_flush_members()
                                    pending_flushes > 0
                                  mutex_unlock(&bitmap_info.mutex)
  [acquires mutex]
  if (pending_flushes)
    goto done;                  <-- pass 1 skipped

Because pass 1 bails out without sweeping a recently written chunk B, pass 2
only moves chunk B from 2 to 1 and pass 3 only clears it to 0, leaving its
bitmap page in BITMAP_PAGE_PENDING and unwritten to disk on stop or suspend.

[ ... ]

> @@ -2119,6 +2200,7 @@ static void bitmap_destroy(struct mddev *mddev)
>  		mddev_destroy_serial_pool(mddev, NULL);
> =20
>  	mutex_lock(&mddev->bitmap_info.mutex);
> +	bitmap_wait_flushes(bitmap);
>  	spin_lock(&mddev->lock);
>  	mddev->bitmap =3D NULL; /* disconnect from the md device */
>  	spin_unlock(&mddev->lock);

[Severity: Low]
Does waiting for member flushes while holding mddev->bitmap_info.mutex stall
/proc/mdstat readers when a member disk is slow or hung?

md_seq_show() walks all_mddevs and acquires mddev->bitmap_info.mutex on eve=
ry
array.  Online bitmap removal paths such as location_store(),
set_bitmap_file(), and update_array_info() call bitmap_destroy() without
first calling bitmap_flush(), so an in-flight flush on a slow disk blocks a=
ll
/proc/mdstat readers uninterruptibly.

Passing bitmap to end_member_flush() instead of reading mddev->bitmap would
allow bitmap_wait_flushes() to run after releasing mddev->bitmap_info.mutex,
matching how md_bitmap_free() waits for pending_writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226180502.1118=
456-1-mc@raidlab.org?part=3D3
