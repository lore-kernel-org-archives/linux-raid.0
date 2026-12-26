Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309397;
	b=zwQz6n7ns3mTnCl9MSI6VG9BGMyd98aU7HRXMNACNeJjhTSigi3UfhBCDrp+DmBMjNWN
	 Zu4txLADufjr5x52Uj0K6NbhhEv8I/JT3n+IMo7J1fIMrT1ALBex9BvvQvpVE5srcvWJk
	 qDx4XY7yI+rdLdc4QuS1GSgLr06QD0uLhS9NuuTarQgurxVFKa4fQiFxp0B9kiqPg7HIB
	 8fAGCOkYOfoINDP/yfdSMCn+jvYFirFH3UPvcHVo20jv0Y/x9BG+YSaPg+7S+JhTdDAyq
	 gH+CZLubrl4M15MDK8a52m6Lm4im8I+R9xXoL7B3Fc84JyhtFk0xaZLLOxjPsieT68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=404PbLGMxzc7uyuNi9V6tRtLqGULjyKM9EGMSAdz9pw=;
	b=m1jDwZvss4mkhDzYSX4A6B8JM3W7757R2SQ+cEmUrorIMAyeIiswtBedw5ZdPD92udSq
	 SuiEJOOxuj+nTHrHkhFUQ1NivubGheX9h4jKP4v84YcOyutBkc+dCODfKe9WtbJ3UFlPz
	 sniTy4p/CH8wfEkaZl1DKtOxmURr9+kr/zugl3vf7BNRpnwR5417bSRE05KdqiFanX35H
	 kkAvxPOYM0tEtWjIs/RHaK1eHgv6Y+vebkxNlQPpNQ8t5sfBgPfgJ3t6ThwhW63v+uF31
	 cguz0hAdyvlKy6Jxdf4tCmq8JqRwQZNYm2fJDrLWEHCe49VEhR7rWRgJ95GvXnaoUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQZK0JpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108A6606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQZK0JpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49EA1F000D9;
	Sat, 26 Dec 2026 18:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309396;
	bh=404PbLGMxzc7uyuNi9V6tRtLqGULjyKM9EGMSAdz9pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iQZK0JpVh3cBmbAkuPLD5laN6R0zrVS1n26Zz1DxMAxtwpUTwCVHv3SrokbDozYaw
	 X31QsSSwngIOZLAJn4gNmxpx0Taq/ry+kbXKBwCGeZMF2GAIRjnX7xQHbJefh4/F3P
	 eM+zyPWNZXoNm3JNiZJ29UGUGwe/xoeMtT0UX+NmTCg2WQn7ikUebhJjTl3iR4HZ3X
	 /NnyamB004lDtKMMv4HI7Bx0fY8dT25Axbc2WMTHeiplGdR6+k9NJEc6+Uv5BZZ90W
	 bNz1BzE2wf+T0q2J4Q6afCifHJf1zxfFuleoQ4UcXptQZOnQTZAnsRbWFbA9MykIJm
	 uSNZvtvhGP4kA==
Message-ID: <sashiko-outbox-289162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] md/md-bitmap: copy recently written chunks to a
 re-added member
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261226180502.1118456-3-mc@raidlab.org>
References: <20261226180502.1118456-1-mc@raidlab.org>
 <20261226180502.1118456-3-mc@raidlab.org>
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
Date: Sat, 26 Dec 2026 18:23:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/md-bitmap: bitmap_daemon_work() re-arms pending, scanning
  O(N) irq-off
- [High] md/md-bitmap: retained counters block page free, 2048x
  cond_end_sync() locking
- [Medium] md/md-bitmap: incomplete new-array check in
  md_bitmap_init_from_disk()
- [Medium] md/md-bitmap: __bitmap_resize() drops RESYNC_MASK and skips
  clearing allclean
- [Medium] md/md-bitmap: data race on mddev->degraded in daemon and
  start_sync
--

commit 4b06c309da20da00d29c07afcecaa03059463f86
Author: Miroslav Cimerman <mc@raidlab.org>

md/md-bitmap: copy recently written chunks to a re-added member

This commit keeps recently written bitmap counters from being cleared while
an array is degraded, copies all counted chunks during recovery, preserves
them across bitmap resize, and clears unneeded bits when loading a new
array's bitmap.

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4eb56bf7ef856..6c3b84a676771 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -1322,6 +1322,8 @@ static int md_bitmap_init_from_disk(struct bitmap *=
bitmap, sector_t start)
>  {
>  	bool outofdate =3D test_bit(BITMAP_STALE, &bitmap->flags);
>  	struct mddev *mddev =3D bitmap->mddev;
> +	/* all bits of a new array's bitmap are set, written or not */
> +	bool new =3D mddev->persistent && !mddev->events;
>  	unsigned long chunks =3D bitmap->counts.chunks;
>  	struct bitmap_storage *store =3D &bitmap->storage;
>  	struct file *file =3D store->file;

[Severity: Medium]
Does mddev->persistent && !mddev->events miss newly created arrays whose
event count is already non-zero when the bitmap is loaded?

do_md_run() calls md_run() before bitmap_ops->load(), and md_run() runs
md_update_sb() whenever mddev->sb_flags is non-zero, incrementing
mddev->events from 0 to 1.  For example, set_array_info() sets
MD_SB_CHANGE_DEVS for every new v0.90 persistent array (and dm-raid's
super_init_validation() initializes mddev->events to at least 1).

When new evaluates to false on a newly created degraded array, unneeded
pre-filled bits are loaded with *bmc =3D 2, decremented to 1, and pinned for
the array's degraded lifetime, causing repeated full-bitmap scans in
bitmap_daemon_work() and a full copy on member re-add.

[ ... ]

> @@ -1582,7 +1588,13 @@ static void bitmap_daemon_work(struct mddev *mddev)
>  			j |=3D PAGE_COUNTER_MASK;
>  			continue;
>  		}
> -		if (*bmc =3D=3D 1 && !bitmap->need_sync) {
> +		/*
> +		 * A chunk that was written or copied shortly before a member
> +		 * failed is still counted, but not NEEDED. The member may have
> +		 * lost the data with its write cache, so a degraded array
> +		 * keeps the counters, and a recovery copies the chunks.
> +		 */
> +		if (*bmc =3D=3D 1 && !bitmap->need_sync && !mddev->degraded) {
>  			/* We can clear the bit */
>  			*bmc =3D 0;
>  			md_bitmap_count_page(counts, block, -1);

[Severity: High]
Does keeping *bmc =3D=3D 1 while mddev->degraded is non-zero cause
bitmap_daemon_work() to rescan the bitmap under spin_lock_irq(&counts->lock)
on every daemon_sleep tick?

Each retained *bmc =3D=3D 1 chunk falls into the else if (*bmc && *bmc <=3D=
 2)
branch, which writes *bmc =3D 1 again, re-sets bp[page].pending =3D 1, and =
forces
bitmap->allclean =3D 0 without changing any state.  That defeats page-level
pending skipping for the entire degraded period, including throughout
recovery until md_reap_sync_thread() -> spare_active() clears mddev->degrad=
ed.

On multi-terabyte arrays with tens of millions of chunks, holding
counts->lock with interrupts disabled scales to hundreds of milliseconds or
seconds per tick, stalling bitmap_start_write(), bitmap_end_write() in
irq/softirq context, and RAID management threads (md_check_recovery()).
Keeping *bmc =3D=3D 1 while degraded should not need to re-arm pending and
allclean =3D 0 on every tick; the daemon only needs to rescan once
mddev->degraded returns to 0.

[Severity: High]
Will retaining *bmc =3D=3D 1 during recovery prevent md_bitmap_checkfree() =
from
freeing recovered counter pages and amplify counts->lock acquisitions in
bitmap_cond_end_sync()?

Because mddev->degraded stays non-zero until recovery finishes,
bitmap_daemon_work() never calls md_bitmap_count_page(counts, block, -1), so
bp[page].count stays non-zero and bp[page].map remains allocated.
md_bitmap_get_counter() only skips a whole 2048-chunk page when
bp[page].map =3D=3D NULL, so each periodic bitmap_cond_end_sync() rescan of
[0, sector) during RAID1/RAID5 recovery (and bitmap_close_sync() at the end)
steps one chunk at a time, acquiring spin_lock_irqsave(&bitmap->counts.lock)
2048x as often while pinning all recovered counter pages in memory until
recovery finishes.

[ ... ]

> @@ -1795,9 +1807,17 @@ static bool __bitmap_start_sync(struct bitmap *bit=
map, sector_t offset,
>  		/* locked */
>  		if (RESYNC(*bmc)) {
>  			rv =3D true;
> -		} else if (NEEDED(*bmc)) {
> +		} else if (NEEDED(*bmc) ||
> +			   (*bmc && bitmap->mddev->degraded)) {
>  			rv =3D true;
>  			if (!degraded) { /* don't set/clear bits if degraded */
> +				/*
> +				 * With a flag set the counter must be at least
> +				 * 2: bitmap_start_write() raises only a plain
> +				 * 0 or 1 to 2.
> +				 */
> +				if (*bmc =3D=3D 1)
> +					*bmc =3D 2;
>  				*bmc |=3D RESYNC_MASK;
>  				*bmc &=3D ~NEEDED_MASK;
>  			}

[Severity: Medium]
Is there a data race on mddev->degraded here and in bitmap_daemon_work()?

bitmap_daemon_work() and __bitmap_start_sync() read mddev->degraded under
bitmap->counts.lock, while raid1_error(), raid10_error(), and raid5_error()
update it with plain writes under conf->device_lock:

CPU0                              CPU1
bitmap_daemon_work()              raid1_error()
  spin_lock_irq(&counts->lock)      spin_lock_irqsave(&conf->device_lock)
  load mddev->degraded (0)          ...
  for (j =3D 0; j < chunks; j++)        mddev->degraded++ (0 -> 1)
    ...                             spin_unlock_irqrestore(...)
    if (*bmc =3D=3D 1 && !degraded)
      *bmc =3D 0;  <-- clears bit after member failed
      md_bitmap_file_clear_bit()

Because !mddev->degraded is read inside bitmap_daemon_work()'s chunk loop
without READ_ONCE(), the compiler can hoist or loop-unswitch it, letting the
daemon keep clearing *bmc =3D=3D 1 counters and on-disk bits after a member=
 has
already failed on another CPU.  Pairing READ_ONCE() on these reads with
WRITE_ONCE() on the writers would prevent load hoisting and annotate the
lockless access.

[ ... ]

> @@ -2515,7 +2535,7 @@ static int __bitmap_resize(struct bitmap *bitmap, s=
ector_t blocks,
>  		int set;
> =20
>  		bmc_old =3D md_bitmap_get_counter(&old_counts, block, &old_blocks, 0);
> -		set =3D bmc_old && NEEDED(*bmc_old);
> +		set =3D bmc_old && *bmc_old;
> =20
>  		if (set) {
>  			bmc_new =3D md_bitmap_get_counter(&bitmap->counts, block, &new_blocks=
, 1);
> @@ -2534,7 +2554,7 @@ static int __bitmap_resize(struct bitmap *bitmap, s=
ector_t blocks,
>  					md_bitmap_count_page(&bitmap->counts, block, 1);
>  					md_bitmap_set_pending(&bitmap->counts, block);
>  				}
> -				*bmc_new |=3D NEEDED_MASK;
> +				*bmc_new |=3D NEEDED(*bmc_old);
>  			}
>  			if (new_blocks < old_blocks)
>  				old_blocks =3D new_blocks;

[Severity: Medium]
Can __bitmap_resize() drop RESYNC_MASK and strand plain *bmc_new =3D=3D 2
counters when resizing a clustered RAID follower node during a remote resyn=
c?

On a follower node, process_suspend_info() -> bitmap_sync_with_cluster() ->
bitmap_start_sync() sets RESYNC_MASK | 2 and MD_RESYNCING_REMOTE rather than
MD_RECOVERY_RUNNING, so update_size() still allows __bitmap_resize() to run.
Copying *bmc_old into *bmc_new =3D 2 with only NEEDED(*bmc_old) preserved
strips RESYNC_MASK and leaves bitmap->allclean set to 1.

Subsequent __bitmap_end_sync() calls then become no-ops and fail to restore
NEEDED_MASK if resync aborts, while bitmap_daemon_work() returns early on
bitmap->allclean, stranding the allocated counter pages and dirty on-disk
bits until an unrelated write clears bitmap->allclean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226180502.1118=
456-1-mc@raidlab.org?part=3D2
