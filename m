Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894037;
	b=Vbj/gQ9mbqhJWc5dY2etHLNINu/Dez5OeQZVSxpBBx+vkbEXdtNPolFRqgkumI3lrRnG
	 2qF3W8C1EZFa60Mg3ZItubSWCDlaodm3lbPUUk0bjq/lmGIfvbV8EnxPRdhzMgZ6HotSp
	 SSLZ/h8VKF/zBj5EX/SSLQjeHl3BXnUbaMnRFDmKYXXcsnYmPkcYdKoxpBk00L/9kbTrk
	 ve0ZiJCoWIPKvMUvfHWmAlBmgy5CF6SXUeNNzK5iZxZpNf0ZkAWJnQb6LAH/VmAzQVTaX
	 NWHtDLCwf62FdSonInCbpsuEThnFUKpJ0DSvLuXOaf0LdB2GNx1tuQk9YRxqATlfhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=omrQknakG7sMPHB8BGjUw2YEFeMKBma2WqE1QWR1IxY=;
	b=y5gxO5zWXpPikT7meM338A/xHso4ZCMogE7+sZFtkZqPMDRLwCcnmCBegThH2FaRMGPs
	 /8XrYbvHmBZccDa+ZCjVkxtQS2lpM9e6rivHMP/l2fyBw0fIXJDRwTQwbGv/cs8nWhB2a
	 ii07LBAToJlRzLQ1M2WTVh4H1PsDL1JF258CtLFHA0uHPsfbKYO/+teDDcj/aSDFXkTxr
	 lzQz6kWZ0cOmUuQ2wLuhJxy1L/kmcs63h/rvOfesy62Ira8jzoMwqZdBjMw4hyaYq/erl
	 aCIQvm/zTDygp1Dtvzf6LdtDBKLfSD2XKaRz4JrP0cGGYLcJ+abCPTVddoq4AvAUKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IOk/M3oL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBAF606A338
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOk/M3oL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1661F0092B;
	Thu, 10 Dec 2026 09:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894036;
	bh=omrQknakG7sMPHB8BGjUw2YEFeMKBma2WqE1QWR1IxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IOk/M3oLaR0suru4HyPLSkABM/ubXVBf9s7qA795ae5pFepXo+xm0afbeBMHVRUVM
	 goqsDUGnYke4lpJM67Sc+f+C5i/urU404BSCQeriyTG3paONFscoy6sdDtKYDH07Hw
	 icgcBS3lsDoFa7IrvgHxrv939ekQQN8epo5FvTSBfUtlXoZ3PD3Gi+4W/aFdM0TEvG
	 4OcAYLKA0nFhyGaSmuntLWD2KmfKvRUEnuIAtSvLrnJNFglFUzJUDEDTpSqKauNeVG
	 CuUq3cEM0jdmiGn5U8UeeNGwEXko/cADfa8vDnKrfFqBLi4dW1xMeBwtrm+Ub/ijyH
	 NOZ0HftOL30LQ==
Message-ID: <sashiko-outbox-260640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-llbitmap: allow larger bitmap chunks on resize
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-9-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-9-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:13:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] md/md-llbitmap: RAID456 resize does not reset resync_offset
  for merged chunks
- [High] md/llbitmap: llbitmap_resize_merge() triggers dirty-bit
  infection in place
- [High] md/md-llbitmap: llbitmap_resize() races with RAID456 I/O across
  chunksize change
- [Medium] md/llbitmap: llbitmap_resize() fails to clear stale tail bits
  on grow
- [Medium] md: raid_end_discard_bio() drops barrier before
  llbitmap_end_discard()
- [Low] md/llbitmap: 32-bit overflow in llbitmap_resize_merge() source
  index
--

commit ba793e32e681fee45ae9795e7a39b2c48f808ecb
Author: Yu Kuai <yukuai@fygo.io>

md/md-llbitmap: allow larger bitmap chunks on resize

This commit allows non-reshape llbitmap_resize() calls to grow the bitmap
chunk size by compacting existing entries in place before updating the
bitmap geometry.

> diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
> index 1c9fcc746ec69..0d8fdb4011fdc 100644
> --- a/drivers/md/md-llbitmap.c
> +++ b/drivers/md/md-llbitmap.c
> @@ -1428,6 +1428,48 @@ static int llbitmap_create(struct mddev *mddev)
>  	return ret;
>  }
> =20
> +static void llbitmap_resize_merge(struct llbitmap *llbitmap,
> +				  unsigned long chunksize, unsigned long chunks)
> +{
> +	unsigned long ratio =3D chunksize / llbitmap->chunksize;
> +	unsigned long chunk;
> +	bool level_456 =3D raid_is_456(llbitmap->mddev);
> +
> +	/*
> +	 * Larger chunks allow forward compaction without overwriting unread
> +	 * source entries. Destinations beyond the old coverage stay unwritten.
> +	 */
> +	for (chunk =3D 0; chunk < chunks; chunk++) {
> +		unsigned long first =3D chunk * ratio;
> +		unsigned long end =3D min(first + ratio, llbitmap->chunks);

[Severity: Low]
Can chunk * ratio and first + ratio overflow unsigned long on 32-bit
architectures?

When growing an array in one step such that blocks / old_chunksize reaches
2^32 (for example, a 64 KiB-chunk array grown past 256 TiB), first wraps
modulo 2^32 back to 0.  Destination chunks beyond the old coverage then
re-read already-compacted low entries instead of staying BitUnwritten.
Using u64 arithmetic or stopping the source merge once
chunk >=3D DIV_ROUND_UP(llbitmap->chunks, ratio) would avoid the wrap.

> +		unsigned long source;
> +		enum llbitmap_state state =3D BitUnwritten;
> +
> +		for (source =3D first; source < end; source++) {
> +			enum llbitmap_state next =3D llbitmap_read(llbitmap, source);
> +
> +			/* Preserve pending resync across the geometry change. */
> +			if (next =3D=3D BitSyncing || next =3D=3D BitNeedSyncUnwritten ||
> +			    next =3D=3D BitSyncingUnwritten)
> +				next =3D BitNeedSync;
> +			/*
> +			 * Unlike a reshape, resizing does not initialize unwritten
> +			 * parity, so mixed parity states need resynchronization.
> +			 */
> +			if (source =3D=3D first)
> +				state =3D next;
> +			else if (state !=3D next)
> +				state =3D level_456 ? BitNeedSync :
> +					llbitmap_rmerge_state(llbitmap, state, next);
> +		}

[Severity: Critical]
Does RAID456 resync actually initialize parity for these BitNeedSync chunks
below the old dev_sectors?

On a healthy RAID456 grow, raid5_resize() sets mddev->resync_offset to the
old mddev->dev_sectors rather than 0 (unlike raid5_finish_reshape(), which
resets resync_offset to 0 for llbitmap).  md_sync_position() starts
ACTION_RESYNC at sector 0 when a bitmap is present, so raid5_sync_request()
feeds the merged BitNeedSync stripes below resync_offset into
analyse_stripe():

drivers/md/raid5.c:analyse_stripe() {
    ...
	if (do_recovery ||
	    sh->sector >=3D conf->mddev->resync_offset ||
	    test_bit(MD_RECOVERY_REQUESTED, &(conf->mddev->recovery)))
		s->syncing =3D 1;
	else
		s->replacing =3D 1;
    ...
}

Because all disks are In_sync and sh->sector < resync_offset, s->syncing
stays 0 while s->replacing is set.  handle_stripe() skips
handle_parity_checks5() and handle_parity_checks6(), marks STRIPE_INSYNC,
and calls md_done_sync() without computing or writing parity.

llbitmap_cond_end_sync() and llbitmap_close_sync() then transition those
chunks to BitDirty and BitClean with uninitialized parity still on disk.
Later partial-stripe writes will use Read-Modify-Write against that
uninitialized parity, causing silent parity and data corruption.

> +		/* A merged written chunk may cover new, uninitialized parity. */
> +		if (level_456 && state !=3D BitUnwritten &&
> +		    (sector_t)(chunk + 1) * chunksize > llbitmap->sync_size)
> +			state =3D BitNeedSync;
> +		llbitmap_write(llbitmap, state, chunk);
> +	}
> +}

[Severity: High]
Can llbitmap_write() corrupt unread source entries and already-compacted
destination entries via dirty-bit infection?

When state is BitDirty or BitNeedSync on a non-degraded array,
llbitmap_write() calls llbitmap_set_page_dirty(..., true).  If two such
writes land in the same io_size subpage block, or any unread source byte
in that block is already BitDirty or BitNeedSync,
llbitmap_infect_dirty_bits() overwrites every BitUnwritten, BitClean, and
BitCleanUnwritten byte across the entire io_size block.

This corrupts unread source entries ahead of chunk in the same subpage
block and clobbers already-compacted entries before chunk.  Because
llbitmap_prepare_resize() stopped pending_timer and llbitmap_resize() never
rearms it, infected BitDirty entries are flushed to disk with no daemon
timer scheduled, and repeated infection turns the quiesced loop into
O(chunks * io_size).

Since llbitmap_resize() unconditionally flushes all bitmap pages via
__llbitmap_flush(), updating pctl[idx]->state[bit] directly here would
avoid triggering dirty-bit infection.

[ ... ]

> @@ -1471,10 +1514,14 @@ static int llbitmap_resize(struct mddev *mddev, s=
ector_t blocks, int chunksize)
>  		llbitmap->reshape_chunks =3D chunks;
>  		llbitmap->chunks =3D max(old_chunks, chunks);
>  	} else {
> +		if (bitmap_chunksize > llbitmap->chunksize)
> +			llbitmap_resize_merge(llbitmap, bitmap_chunksize, chunks);
>  		if (blocks < old_blocks && chunks < old_chunks)
>  			llbitmap_mark_range(llbitmap, chunks, old_chunks - 1,
>  					    BitUnwritten);

[Severity: Medium]
Should the blocks < old_blocks check be dropped so vacated tail entries are
cleared when growing increases bitmap_chunksize?

Growing an array by less than 2x across a chunksize-doubling threshold
leaves blocks > old_blocks with chunks < old_chunks, so
llbitmap_mark_range() is skipped and indices [chunks, old_chunks - 1]
retain stale pre-resize states.  Because llbitmap_state_machine() clamps to
llbitmap->chunks - 1 while llbitmap_set_page_dirty() scans the full io_size
subpage block, any stale BitDirty or BitNeedSync byte past chunks - 1 is
never cleared and permanently triggers dirty-bit infection on writes to the
last subpage.

>  		mddev->bitmap_info.chunksize =3D bitmap_chunksize;
> +		llbitmap->chunksize =3D bitmap_chunksize;
> +		llbitmap->chunkshift =3D ffz(~bitmap_chunksize);
>  		llbitmap->chunks =3D chunks;
>  		llbitmap->sync_size =3D blocks;
>  		llbitmap_refresh_reshape(llbitmap);

[Severity: High]
Does pers->quiesce(mddev, 1) prevent RAID456 I/O from racing with
llbitmap_resize_merge() and the chunksize/chunkshift update?

A sysfs component_size grow calls size_store() -> update_size() ->
raid5_resize() -> llbitmap_resize() without mddev_suspend(), and
raid5_quiesce() only waits for active_stripes and active_aligned_reads to
reach zero.  raid5_make_request() calls md_account_bio() ->
md_bitmap_start() before raid5_get_active_stripe() checks conf->quiesce:

CPU0                              CPU1
raid5_make_request()
  md_account_bio()
    llbitmap_start_write()
      get pctl[OLD_page]->active
                                  size_store() -> ... -> llbitmap_resize()
                                    raid5_quiesce(mddev, 1)
  raid5_get_active_stripe()
    wait on conf->quiesce
                                    llbitmap_prepare_resize()
                                      llbitmap_suspend_timeout(OLD_page)
                                      <-- 30s timeout waiting on CPU0
                                    llbitmap_resize_merge()
                                    llbitmap->chunkshift =3D new_shift
                                    raid5_quiesce(mddev, 0)
  bio completes
    llbitmap_end_write()
      put pctl[NEW_page]->active  <-- leaks OLD_page, underflows NEW_page

In addition, concurrent writes or discards (including
make_discard_request() when raid5_discard_unsupported is set, which never
checks conf->quiesce) can lose BitDirty/BitNeedSync updates during
llbitmap_resize_merge() or dereference freed llbitmap->pctl if
llbitmap_expand_pages() reallocates it.

[Severity: Medium]
Can a RAID10 discard also race with the chunksize and chunkshift update
here?

size_store() does not call mddev_suspend(), and raid_end_discard_bio()
calls allow_barrier(conf) before bio_endio(master_bio):

CPU0                              CPU1
raid_end_discard_bio()
  allow_barrier(conf)
                                  size_store() -> ... -> llbitmap_resize()
                                    raid10_quiesce(mddev, 1)
                                    llbitmap_prepare_resize()
                                    llbitmap->chunksize =3D new_size
                                    llbitmap->chunkshift =3D new_shift
  bio_endio(master_bio)
    llbitmap_end_discard()
      put pctl[NEW_page]->active  <-- leaks OLD_page, underflows NEW_page

If the array is degraded (where md_llbitmap_daemon_fn() returns without
draining pctl->active) or llbitmap_suspend_timeout() times out,
llbitmap_end_discard() computes page_start and page_end with the new
geometry, leaking the old page's percpu_ref and underflowing the new one.
If llbitmap_expand_pages() also frees llbitmap->pctl, this becomes a
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-9-yukuai@kernel.org?part=3D1
