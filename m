Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492101;
	b=h4awRwRnRgeGV0eHaJtZ7RN7g1OHhWuNcN36tPW4cYiR9uJR7RaCJndSd2WzbQxHuCp3
	 EbY3jKKbSouK2p+yYn57Lef1kV477MRuLc7srJKHOJvDwOh3vMwPfslTsPB3/ICSX4KnS
	 tBZ6UroyxWcCPCW3kZRuxTE+m+5wqQQThvyqYghFq3Odlb67kgZGzoBQyTiE/XnBlMs66
	 bKx22/pWfH3q5bVx/xv15qZliDtcclpm0lpq3KXZAtzKyeW0pmTxnAI0flvVbQXC5jUaI
	 EYxKzIyaGGRXKLQdNhYNfLlgc1K3DetfBqlw/eSxKT7gxEA6bs5z1+acBQQARREnFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eVmfsxHROKfv/uKjVmHMThlePtZyg8sGFr2WzlX7/jQ=;
	b=d9KJofLZnHX0XBP5z8e35Y01YhV3IGOtdW9tn8ojhPI7P42tvMaGke7JNe7bMgFtQRFP
	 GX+ONcryLGVe7C45vWHSnYjpT177+UMu//pcll1YO9C2CgBD8d5WBG8S1LcVCaqwzKfjj
	 GwIUe9ij2l4JYSpOv55W0nOFrEnYfOCz1RRFwdKASZWUaOwEeg+0CpVr3bePhW+HLbgv6
	 CyBpTl6yagWdqfGw5jPQSvEUh2Ky0dgqx1AZp0XK6IsofnLg+Zh2j3zOOqgcZE7E9cFQx
	 Y3jlS+ye3Y1/9p+w5ufhxL8vAP46/lUgLwetdg3WlHQgadgpFlFpf2Ap/79f/Ky51gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6GMjpCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD0C606A6BA
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 07:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6GMjpCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ADC81F01569;
	Thu, 17 Dec 2026 07:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492101;
	bh=eVmfsxHROKfv/uKjVmHMThlePtZyg8sGFr2WzlX7/jQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6GMjpCSeKBjv99HRc/SJcTSZnK1onG9uiEI8leL0xhxt8Et5J5L+C8ua7BHQBwSH
	 63UhzNm/M8G1Fus0dQiI5rXBSW8mOQ2WeKOjH5iHWEr6ix2PRsPTufUJAYm7wh+xwI
	 w56bxDPMv0ejm5bT013HwiZWdoaESmo/kFnTv7j4DL78pC/KKq+m8bsxX38F5251ON
	 hH6vLuTorReDSCM4OMgB6utvn6NoIqbTCeMgI1T5Y1XcyiRY/0tZBTgTYXqfGoYSRh
	 GGif5EhHaQzh9s1E2hvqAECTQ+Mq2MObrmPFS7rlTuPSB/9eax5CPTehmDA6clgMnX
	 unrnDAQqP1l9A==
Message-ID: <sashiko-outbox-274674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] md/raid0: support single- and cross-chunk I/O
 polling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fengnan Chang" <changfengnan@bytedance.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261217065839.3994629-4-changfengnan@bytedance.com>
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
 <20261217065839.3994629-4-changfengnan@bytedance.com>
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
Date: Thu, 17 Dec 2026 07:21:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] md/raid0: raid0_rdev_can_poll() ignores blk-mq HCTX_TYPE_POLL
  queue count
- [Medium] md/raid0: eager clone alloc and O(N^2) scan before
  multi-stripe IRQ fallback
- [Medium] md/raid0: incomplete member limit checks in
  raid0_make_polled_request()
- [Low] md/raid0: plain read of member max_sectors races with sysfs
  updates
- [Low] md/raid0: TOCTOU race between raid0_rdev_can_poll() and deferred
  clone submit
--

commit 7aea21473aacdfb50193a9c5b149fdc1e21b1631
Author: Fengnan Chang <changfengnan@bytedance.com>

md/raid0: support single- and cross-chunk I/O polling

This commit enables I/O polling on MD RAID0 by advertising BLK_FEAT_POLL
in raid0_set_limits(), setting raid0_personality.supports_poll, and
adding raid0_make_polled_request() to build and submit per-chunk polled
clones with IRQ fallback.

> diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
> index 453e8abda22ba..6f03e1e0b8ee4 100644
> --- a/drivers/md/raid0.c
> +++ b/drivers/md/raid0.c

[ ... ]

> +static bool raid0_rdev_can_poll(struct block_device *bdev)
> +{
> +	return !!(READ_ONCE(bdev_get_queue(bdev)->limits.features) &
> +		  BLK_FEAT_POLL);
> +}

[Severity: Medium]
Should raid0_rdev_can_poll() also check whether a blk-mq member actually
has HCTX_TYPE_POLL queues?

blk_mq_alloc_queue() sets BLK_FEAT_POLL whenever set->nr_maps >
HCTX_TYPE_POLL even if map[HCTX_TYPE_POLL].nr_queues is 0 (for example
UFS hosts where poll_queues defaults to 0, or NVMe PCI after a reset
reduces queues to 1).  blk_mq_submit_bio() gates REQ_POLLED on
blk_mq_can_poll(q), which requires both BLK_FEAT_POLL and a non-zero
HCTX_TYPE_POLL queue count.

Without that check, raid0_set_limits() advertises polling on the array
and raid0_make_polled_request() submits polled clones that
blk_mq_submit_bio() immediately fails with BLK_STS_NOTSUPP instead of
falling back to IRQ.  On cross-chunk writes spanning a polling-capable
member and a 0-poll-queue member, the first chunk can also commit before
the second fails.

[ ... ]

> +		if (unlikely(!raid0_rdev_can_poll(tmp_dev->bdev)))
> +			goto fallback_irq;

[Severity: Low]
Can a concurrent member queue reconfiguration race with
raid0_rdev_can_poll() before the deferred clones are submitted?

Because current->bio_list is non-NULL during raid0_make_request(),
md_submit_polled_clones() defers clone dispatch until after
raid0_make_request() returns, and the member queue's q_usage_counter is
not held across the check:

CPU0                                    CPU1
raid0_make_polled_request()
  raid0_rdev_can_poll() -> true
  md_submit_polled_clones()
    submit_bio_noacct()  (deferred)
                                        blk_mq_update_nr_hw_queues()
                                          drops poll queues to 0
blk_mq_submit_bio()
  !blk_mq_can_poll(q)
  bio_endio_status(..., BLK_STS_NOTSUPP)  <-- propagated to orig_bio

md_end_polled_clone() propagates BLK_STS_NOTSUPP directly to orig_bio
instead of falling back to IRQ.  Lowering member max_sectors in the same
window also lets blk_mq_submit_bio() split and demote the clone to IRQ
while orig_bio->bi_cookie stays MD_POLL_READY.

> +		/* Re-check member max_sectors in case it was lowered via sysfs. */
> +		rdev_max =3D queue_max_sectors(bdev_get_queue(tmp_dev->bdev));

[Severity: Low]
Does this plain read of q->limits.max_sectors race with concurrent sysfs
updates?

raid0_make_polled_request() does not hold the member queue's limits_lock
or q_usage_counter, while writing /sys/block/<member>/queue/max_sectors_kb
calls queue_limits_commit_update_frozen() on the member queue and
overwrites q->limits =3D *lim.  Using READ_ONCE() on limits.max_sectors
would avoid a KCSAN data race and match raid0_rdev_can_poll().

> +		if (unlikely((md_max && piece_len > md_max) ||
> +			     (rdev_max && piece_len > rdev_max)))
> +			goto fallback_irq;

[Severity: Medium]
Are md_max and rdev_max sufficient here now that md_submit_bio() skips
bio_split_to_limits()?

raid0_make_polled_request() only splits at mddev->chunk_sectors and
checks queue_max_sectors(), omitting member chunk_sectors,
virt_boundary_mask, max_segments, max_segment_size, seg_boundary_mask,
and dma_alignment.

When a clone violates one of those limits (for example virt_boundary_mask
on a PRP NVMe controller with vectored O_DIRECT I/O), blk_mq_submit_bio()
-> __bio_split_to_limits() -> bio_split_io_at() clears REQ_POLLED and
splits the clone into IRQ sub-bios with clone->bi_cookie =3D=3D
BLK_QC_T_NONE, while orig_bio->bi_cookie remains MD_POLL_READY.  Each
poll iteration then enters md_poll_bio() and runs two atomic try_cmpxchg
transitions on orig_bio->bi_cookie, bouncing its cacheline against the
remote IRQ completion CPU.

On arrays with heterogeneous dma_alignment, an unaligned
IORING_OP_WRITE_FIXED bio can also write chunk 0 before member 1 rejects
chunk 1 with -EINVAL in bio_split_io_at().

> +		/*
> +		 * Allow at most one polled clone per member disk: bios that
> +		 * wrap onto the same member disk benefit from blk_plug merging
> +		 * on the normal IRQ split path.
> +		 */
> +		for (io =3D head; io; io =3D io->poll_next) {
> +			if (unlikely(io->bio_clone.bi_bdev =3D=3D tmp_dev->bdev))
> +				goto fallback_irq;
> +		}
> +
> +		io =3D md_alloc_polled_clone(mddev, tmp_dev->bdev, bio);
> +		if (unlikely(!io)) {
> +			if (bio->bi_opf & REQ_NOWAIT) {
> +				md_free_polled_clones(head);
> +				bio_wouldblock_error(bio);
> +				return true;
> +			}
> +			goto fallback_irq;
> +		}
> +
> +		clone =3D &io->bio_clone;
> +		if (piece_len < bio_sectors(bio)) {
> +			if (unlikely(slow_trim)) {
> +				bio_trim(clone, offset, piece_len);
> +			} else {
> +				clone->bi_iter =3D iter;
> +				clone->bi_iter.bi_size =3D piece_len << SECTOR_SHIFT;
> +				bio_advance_iter(bio, &iter,
> +						 piece_len << SECTOR_SHIFT);
> +			}
> +		}
> +		clone->bi_iter.bi_sector =3D mapped_sector;
> +		mddev_trace_remap(mddev, clone, bio_sector);
> +
> +		if (!head)
> +			head =3D io;
> +		else
> +			tail->poll_next =3D io;
> +		tail =3D io;
> +		nr_clones++;
> +
> +		bio_sector +=3D piece_len;
> +		offset +=3D piece_len;
> +		remaining -=3D piece_len;
> +	}
> +
> +	md_submit_polled_clones(mddev, bio, head, nr_clones);
> +	return true;
> +
> +fallback_irq:
> +	md_free_polled_clones(head);
> +	return false;

[Severity: Medium]
Can multi-stripe polled bios be rejected before allocating clones and
scanning the list?

Within a strip zone, map_sector() cycles round-robin across zone->nb_dev
distinct disks, so any bio spanning more than zone->nb_dev chunks is
guaranteed to wrap onto a repeated member disk.  Without an upfront
stripe-span check, every multi-stripe polled bio runs up to N iterations
of mapping, O(N^2) list scanning, clone allocation from poll_clone_set,
and spurious mddev_trace_remap() events before freeing all N clones at
fallback_irq.

Even on single-stripe bios, the inner list scan is O(N^2) on wide arrays,
and under bio_integrity() or bio_has_crypt_ctx(), bio_trim() walks from
offset 0 on each chunk for O(N^2 * bvecs) work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217065839.3994=
629-1-changfengnan@bytedance.com?part=3D3
