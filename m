Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492639;
	b=p+tQjeQbcGaPOeq1y9IialPZf/TZwAPc0OyLC7Dj9TtvHH8BE0h94FI8oEqnf9R9GGnV
	 iR7zMEEznPQb3onYbK3lmX5bjgDskQhw635bFAPKx5lVg4k+ZQQ+/s3+h5rz4CXVcOkU7
	 KyVIWXbkNzn0ve20Ry70lbMUQoaIwwPWvS+lokseFQ3FNzCbGwPQVEoK57xFkn3xmRJfc
	 okH2rfoh7ryBXV4f81WcqQhtQ3Kc16S9hwBYae7j54wdbWuGtY0L7UPxM5dhyIKZSChu2
	 HeHpIKkL1WOXKKcU9pZU1+VizI4r1GEsZqvqsx5v/+apmBK4tQYtiQ6Uo+6CcyCOf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Uz5Y7XXpXUCM1mLOKIkPM8s4ZaZdz0UPHpp2z+WCMIs=;
	b=tRRe+9sOIonCTHBkfrmRfq1twzOIu2uA71kvyGbTqlv/TfGfMeguL9f0JOElt/YsuMrW
	 Zz6Yg2H+y70eeSX0vyr9ZllG060bu3Ue86bczjtpVOcdeQi3+UL4wtz6+LIILChY1dGdv
	 5u3yNxVErN/jI6daQ/tLhZqTMfIDAivCThGuvA2MRLUdQmICuG60kmCFfhjajvYtMK4fQ
	 u7GM7WezumM5uvqusYd/zIRZtlz/pMwfO84mPx7bNZiuE9RAg5n7OXj7H/r1+owoPrAZ4
	 Bzvvw0aAHfKkgJ+LWyovoZpVzYI8dO9d7Ltd61nM3iSt98mSS95v0cYZ7tFOYQGs16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mj0qNowr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D38606A329
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 07:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mj0qNowr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84CE1F01565;
	Thu, 17 Dec 2026 07:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492639;
	bh=Uz5Y7XXpXUCM1mLOKIkPM8s4ZaZdz0UPHpp2z+WCMIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mj0qNowr+NP3KSoZvLGhOZFem2WHLMXInN2SMs3Ac1+laefDg6yY32YatUtoygTQI
	 JlI7jcxLwkzum2iGJlYztpy3tGpp5t+qFqbChXiDuN8NRxmHfi7fXPfXQRNZERJJ/d
	 S3HCPRRhrccTmqSLe45AhexE3xKtk8bqh5Lzm855pFoznxcLKVq9SZpyO/KHVpKVOB
	 CwJbh5BBOc6RH+sZmFwuf80oM206E9dT5RmYm9SLKoJcSqwKDC2pFsI0VbkgrUrGxS
	 Ec7UT+avbY8phN7aEQulJ5BfoN3kLBIfHvyH1Z2QrYQasQ8QybLp6pN2osYbBlFZbW
	 4ImUrLt2ewbPg==
Message-ID: <sashiko-outbox-274689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] md: add polled clone and suspend deferral
 infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fengnan Chang" <changfengnan@bytedance.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261217065839.3994629-3-changfengnan@bytedance.com>
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
 <20261217065839.3994629-3-changfengnan@bytedance.com>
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
Date: Thu, 17 Dec 2026 07:30:38 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] md: premature MD_POLL_READY publication races with lower DM
  submission
- [Medium] md: start_time sentinel leaks inflight IO accounting when
  jiffies is 0
- [Medium] md: use-after-free in md_finish_polled_group() after
  bio_endio()
- [Medium] md: deadlock calling bio_split_to_limits() under active_io
- [Medium] md: O(N) IRQ-off list scan in md_suspend_defer_work_fn()
- [Low] md: commit message misses dm-raid REQ_POLLED change in
  md_handle_request()
--

commit 28f6b65c625eadd9ec26bca02443d17e7c73c4c8
Author: Fengnan Chang <changfengnan@bytedance.com>

md: add polled clone and suspend deferral infrastructure

This commit adds core MD infrastructure for polled I/O clones and suspend
deferral so bitmap-less striping personalities can support polling.

> RAID0 is wired up in the next patch; until a personality sets
> supports_poll, this commit introduces no behavioral change.

[Severity: Low]
Is this claim accurate for dm-raid?  Bio-based DM targets inherit
BLK_FEAT_POLL via dm_set_stacking_limits() and forward REQ_POLLED bios
through raid_map() into md_handle_request().  Because mddev->poll_enabled is
always false for DM arrays, md_handle_request() now clears REQ_POLLED on
those bios immediately even before any MD personality sets supports_poll.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a8028..3584c90ca4009 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c

[ ... ]

> +static void md_suspend_defer_work_fn(struct work_struct *work)
> +{
> +	struct mddev *mddev =3D container_of(work, struct mddev,
> +					   suspend_defer_work);
> +	struct bio_list bios, requeue;
> +	struct bio *bio;
> +	unsigned long flags;
> +
> +	bio_list_init(&bios);
> +	bio_list_init(&requeue);
> +	spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
> +	bio_list_merge_init(&bios, &mddev->suspend_defer_bios);
> +	spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
> +
> +	while ((bio =3D bio_list_pop(&bios)) !=3D NULL) {
> +		if (is_suspended(mddev, bio)) {
> +			bio_list_add(&requeue, bio);
> +			continue;
> +		}
> +		submit_bio_noacct(bio);
> +		cond_resched();
> +	}
> +
> +	if (!bio_list_empty(&requeue)) {
> +		bool retry =3D false;
> +
> +		spin_lock_irqsave(&mddev->suspend_defer_lock, flags);
> +		bio_list_merge_head(&mddev->suspend_defer_bios, &requeue);
> +		bio_list_for_each(bio, &mddev->suspend_defer_bios) {
> +			if (!is_suspended(mddev, bio)) {
> +				retry =3D true;
> +				break;
> +			}
> +		}
> +		if (retry)
> +			queue_work(md_defer_wq, &mddev->suspend_defer_work);
> +		spin_unlock_irqrestore(&mddev->suspend_defer_lock, flags);
> +	}
> +}

[Severity: Medium]
Can md_suspend_defer_work_fn() hold IRQs disabled for O(N) over an unbounded
list when suspend_lo..suspend_hi is active?

Because md_handle_request() defers rather than blocks non-NOWAIT writers on=
 a
poll-enabled array, suspend_defer_bios can grow without bound under range
suspension.  On every wakeup, the drain loop skips cond_resched() on the
continue path for all still-suspended bios, and then re-walks the entire
suspend_defer_bios list (including every bio just moved back from requeue,
and even when is_md_suspended(mddev) is true) under spin_lock_irqsave(),
causing IRQ latency spikes, lock contention, or softlockups.

[ ... ]

> @@ -428,6 +519,22 @@ bool md_handle_request(struct mddev *mddev, struct b=
io *bio)
>  		percpu_ref_put(&mddev->active_io);
>  		return true;
>  	}
> +	if (bio->bi_opf & REQ_POLLED) {
> +		bool skipped_split =3D md_bio_skip_split(mddev, bio);
> +
> +		/* The personality is stable while we hold active_io. */
> +		if (!READ_ONCE(mddev->poll_enabled) || !md_bio_can_poll(bio)) {
> +			bio_clear_polled(bio);
> +			if (skipped_split) {
> +				bio =3D bio_split_to_limits(bio);
> +				if (!bio) {
> +					percpu_ref_put(&mddev->active_io);
> +					return true;
> +				}
> +				bio->bi_opf &=3D ~REQ_NOMERGE;
> +			}
> +		}
> +	}

[Severity: Medium]
Can calling bio_split_to_limits() while holding mddev->active_io deadlock
against mddev_suspend() and disk->bio_split?

If a non-NOWAIT REQ_POLLED bio skips splitting in md_submit_bio() and a
concurrent level_store() switches to a non-polling personality, the bio
acquires mddev->active_io and then performs a blocking GFP_NOIO allocation
from disk->bio_split inside bio_split_to_limits().  This inverts the normal
ordering where md_submit_bio() splits before acquiring active_io:

CPU0                     CPU1                     CPU2
----                     ----                     ----
percpu_ref_tryget_live(
  &mddev->active_io)
                         bio_split_to_limits()
                           (exhausts bio_split)
                                                  mddev_suspend()
                                                    percpu_ref_kill(
                                                      &mddev->active_io)
                                                    wait(active_io =3D=3D 0)
                         md_handle_request()
                           wait_event(sb_wait)
bio_split_to_limits()
  mempool_alloc(
    &disk->bio_split)
    <-- deadlock

Dropping mddev->active_io before calling bio_split_to_limits() would avoid
this resource-ordering inversion.

[ ... ]

> +static void md_finish_polled_group(struct md_poll_io *head)
> +{
> +	struct bio *orig_bio =3D head->orig_bio;
> +	struct mddev *mddev =3D head->mddev;
> +	struct md_poll_io *io, *next;
> +
> +	orig_bio->bi_private =3D head->orig_private;
> +	if (head->start_time)
> +		bio_end_io_acct(orig_bio, head->start_time);
> +
> +	for (io =3D head; io; io =3D next) {
> +		next =3D io->poll_next;
> +		bio_put(&io->bio_clone);
> +	}
> +
> +	bio_endio(orig_bio);
> +	percpu_ref_put(&mddev->active_io);
> +}

[Severity: Medium]
Can calling bio_endio(orig_bio) before percpu_ref_put(&mddev->active_io)
cause a use-after-free on mddev during sysfs array teardown?

When md_finish_polled_group() runs from lower-device completion context,
neither q->q_usage_counter nor mddev->active is held.  Writing "clear" to
array_state_store() does not call mddev_suspend(), so it never waits for
mddev->active_io to reach zero before destroying mddev:

CPU0 (softirq / lower endio)          CPU1 (opener / sysfs)
md_end_polled_clone()
  md_finish_polled_group()
    bio_endio(orig_bio)
                                      (opener wakes up, closes bdev)
                                      array_state_store("clear")
                                        do_md_stop(mddev, 0)
                                        del_gendisk()
                                        mddev_put() -> mddev_destroy()
                                          percpu_ref_exit(&mddev->active_io)
                                          kfree(mddev)
    percpu_ref_put(&mddev->active_io)
      <-- use-after-free

Moving percpu_ref_put(&mddev->active_io) before bio_endio(orig_bio) closes
this window.

[ ... ]

> +void md_submit_polled_clones(struct mddev *mddev, struct bio *orig_bio,
> +			     struct md_poll_io *head, unsigned int nr_clones)
> +{
> +	struct md_poll_io *io;
> +
> +	percpu_ref_get(&mddev->active_io);
> +	if (blk_queue_io_stat(orig_bio->bi_bdev->bd_disk->queue))
> +		head->start_time =3D bio_start_io_acct(orig_bio);
> +	else
> +		head->start_time =3D 0;

[Severity: Medium]
Does using head->start_time =3D=3D 0 as the sentinel for disabled I/O stats=
 leak
the inflight counter when jiffies wraps through 0?

bio_start_io_acct() returns raw jiffies, which legitimately hits 0 five
minutes after boot on 32-bit kernels via INITIAL_JIFFIES.  For any polled b=
io
submitted during that tick, md_finish_polled_group() skips bio_end_io_acct(=
),
permanently leaking the per-CPU in_flight counter and leaving
/sys/block/md*/inflight stuck non-zero.  A separate bool flag in struct
md_poll_io would avoid overloading start_time.

[ ... ]

> +	if (likely(nr_clones =3D=3D 1)) {
> +		head->poll_head =3D head;
> +		/* Publish the clone to the poller that acquires the cookie. */
> +		smp_store_release(&orig_bio->bi_cookie, MD_POLL_READY);
> +		submit_bio_noacct(&head->bio_clone);
> +		return;
> +	}
> +
> +	/*
> +	 * Hold one extra reference across the submission loop: although child
> +	 * ->submit_bio calls are deferred via current->bio_list,
> +	 * submit_bio_noacct() can still complete a clone synchronously on
> +	 * validation or fault-injection errors before queuing it.
> +	 */
> +	atomic_set(&head->poll_remaining, nr_clones + 1);
> +	for (io =3D head; io; io =3D io->poll_next)
> +		io->poll_head =3D head;
> +	for (io =3D head; io; io =3D io->poll_next)
> +		submit_bio_noacct(&io->bio_clone);
> +
> +	/* Publish the group before dropping the submitter's guard reference. */
> +	smp_store_release(&orig_bio->bi_cookie, MD_POLL_READY);
> +	if (atomic_dec_and_test(&head->poll_remaining)) {
> +		if (xchg(&orig_bio->bi_cookie, BLK_QC_T_NONE) =3D=3D MD_POLL_READY)
> +			md_finish_polled_group(head);
> +	}
> +}
> +EXPORT_SYMBOL_GPL(md_submit_polled_clones);
> +
> +static int md_poll_bio(struct bio *bio, struct io_comp_batch *iob,
> +		       unsigned int flags)
> +{
> +	struct md_poll_io *head, *io;
> +	blk_qc_t cookie =3D MD_POLL_READY;
> +	int ret =3D 0;
> +
> +	if (!try_cmpxchg_acquire(&bio->bi_cookie, &cookie, MD_POLL_ACTIVE))
> +		return 0;
> +
> +	head =3D bio->bi_private;
> +	for (io =3D head; io; io =3D io->poll_next) {
> +		if (!READ_ONCE(io->poll_done))
> +			ret +=3D bio_poll(&io->bio_clone, iob,
> +					flags | BLK_POLL_ONESHOT);
> +	}

[Severity: High]
Can publishing MD_POLL_READY before child clones are submitted to lower
devices race with dm_queue_poll_io() and cause a NULL pointer dereference in
dm_poll_bio()?

Because bio slabs use SLAB_TYPESAFE_BY_RCU, iocb_bio_iopoll() can enter
md_poll_bio() on a recycled bio while it is still being submitted on another
CPU.  Here, orig_bio->bi_cookie is set to MD_POLL_READY before
submit_bio_noacct() runs (for nr_clones =3D=3D 1) and while clones are still
queued on current->bio_list[0] (for all clone counts).  When MD is stacked
over a poll-capable bio-based DM device, dm_queue_poll_io() sets
REQ_DM_POLL_LIST and bi_cookie before assigning bio->bi_private =3D io:

CPU0 (submitter)                      CPU1 (iocb_bio_iopoll)
md_submit_polled_clones()
  smp_store_release(&bi_cookie,
                    MD_POLL_READY)
  submit_bio_noacct(&bio_clone)
    (queued on current->bio_list)
                                      md_poll_bio()
                                        try_cmpxchg_acquire(bi_cookie,
                                          MD_POLL_READY -> MD_POLL_ACTIVE)
__submit_bio_noacct()
  dm_submit_bio(&bio_clone)
    dm_queue_poll_io()
      bi_opf |=3D REQ_DM_POLL_LIST
      bi_cookie =3D ~BLK_QC_T_NONE
                                        bio_poll(&bio_clone)
                                          dm_poll_bio()
                                            list =3D bio->bi_private (NULL)
                                            bio->bi_private =3D list->data
                                              <-- NULL pointer dereference
      bio->bi_private =3D io

If DM splits bio_clone across multiple targets, the same race can also
corrupt REQ_DM_POLL_LIST and bi_private, orphaning a dm_io reference and
permanently hanging orig_bio and mddev->active_io.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217065839.3994=
629-1-changfengnan@bytedance.com?part=3D2
