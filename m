Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771189;
	b=KqN7eAHw4sgjZtQM2wUbbWa4+Mvxx6lsn9v9DiczuZQ/qem9ZGgXLE/v9M3pAU4GXlf8
	 Ej7UCHJT7EB5Qnz/R4rreY107/B+uZA/4Ac9VjnGTmeJiwjxtkzmO6/9xtzTXwpAFOrTF
	 R+VXgGpdLJ9OFU+SLVD5F4gg2zKXT1webb+74BETuekvCHI48kxCcEBH/19o28NSMgAPn
	 53ynvlO05UkOluJbNI1zMnasoEx0n1xPvn77mBxQieREB47JhE3ZL1miC8b08ZZlrOJp1
	 yuK5fzCu0hDCJkWbUuzdtflO3hdeWrHLeaBHxzeD2H9yWLWz7VamnfY9KUP+MYYJyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2dAuGuixYEXAhtJHngTRCGXKEbRgjXoMqImdvqdV0nQ=;
	b=oXIFjH+NCPEinkGkOsFOcW6f2KZFh2QS1e7UZSEyvbkp0+2TUgBrnZj7iCZlFKtytgHa
	 sBrTZz2eL7lL1NM8+Xsh3aNHzE/nTo1pMkAsJR5/5RlGIzOUkYKINQ/JaTVVk8b4sIOZG
	 n7YWepvLDeCe/OBJ1Mn70yoSD8u5jvo5pSStAP6Y10gvdJae+c3rsgKPUDZPy/ikAo+Vi
	 x3IXTCnL/0THZkmi5X2NBahNi4o2vQ1gqeNZzOhLKT/e+P8t7TgwSMaQxX4CsyIL90avA
	 j2o9iqLpgknqvpb2kG/zgPHxtpOn3YBsMthv4EVt8asWXlfGU8pjlVSkjgYmmxWAGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw48PpvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE948606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 12:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw48PpvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071F21F000D9;
	Sun, 20 Dec 2026 12:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771189;
	bh=2dAuGuixYEXAhtJHngTRCGXKEbRgjXoMqImdvqdV0nQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uw48PpvDmkLcbB7eAXRFeMOKjaA0PRucocDg0uwwdKDYM3Uc4JtvOm4BLpyAmW1k0
	 Ww4ZqWzudFf5Ld2I1i0IolrftBDn82oWyJM32I/Y+hyESpQVPn2jC7bUf/XPPsgscN
	 F2XJCXyoFqm/mIHcfFt2DpEOzs8UDAJ6GL7MWfCIpoa2o1glKL6UrAw07a1rzEXaIv
	 ZiceXGo+dL2O0hxBplgphhm/ZZzx/oy0QQJ4aEfPwGWvhfxJyv8f6EE1EBns1Qe9mj
	 v/4ojjQmuBGWTnbZ4Q66HP7Xj1cDLJb1SgKG9Ju8YObyYsQj6wlEF87kz+Y3BfrzkM
	 s1SbPP3v03VGQ==
Message-ID: <sashiko-outbox-280357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] md/raid10: fix deadlock between resize and a
 failed write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykola Marzhan" <mykola@meshstor.io>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261220122702.238346-2-mykola@meshstor.io>
References: <20261220122702.238346-1-mykola@meshstor.io>
 <20261220122702.238346-2-mykola@meshstor.io>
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
Date: Sun, 20 Dec 2026 12:53:08 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] md/raid10: freeze_array() in raid10_quiesce() underflows bitmap
  counters
- [High] md/raid10: raid10_quiesce() allows split I/O and raid10d to
  bypass barrier
- [High] md/raid10: raid10_quiesce() breaks drain contract in recovery,
  cluster, detach
- [High] md/raid10: raid10_quiesce() breaks __md_stop_writes() and
  re-arms timer
- [Medium] md/raid10: raid10_quiesce() causes UAF of llbitmap->pctl on
  resize
- [Medium] md/raid10: raid10_quiesce() mismatches llbitmap percpu_ref on
  reshape finish
- [Medium] md/raid10: use-after-free and leak of queued read-error bios
  on sysfs stop
- [Medium] md/raid10: commit log omits introduced bitmap write-hang
  regression
- [Medium] md/raid10: O(N*M) wakeup storm in allow_barrier() during
  raid10_quiesce()
- [Medium] md/raid10: freeze_array() misaccounts queued sync bios and
  can miss wakeup
- [Low] md/raid10: wake_up() held under write_seqlock_irq() in
  unfreeze_array()
--

commit 65aac80d10741c52e83ce2969136ffff7ea8cfca
Author: Mykola Marzhan <mykola@meshstor.io>

md/raid10: fix deadlock between resize and a failed write

This commit switches raid10_quiesce() from raise_barrier()/lower_barrier() =
to
freeze_array()/unfreeze_array() so resizing an array does not deadlock wait=
ing
for failed writes queued for a superblock update.

> Use freeze_array() instead, as raid1_quiesce() does. It does not wait
> for writes that are queued for the superblock update. It also submits
> the writes on pending_bio_list, which the next patch needs.
>
> Reproduced on md-7.5 in a VM: one write error during a resize hangs both
> the write and the resize. With this patch both complete.

[Severity: Medium]
Should the commit message disclose the newly introduced write-hang regressi=
on
and avoid equating raid10's freeze_array() with raid1's?

Unlike raid1's freeze_array(), which keeps a persistent array_frozen flag a=
nd
tracks nr_sync_pending, raid10's freeze_array() clears array_freeze_pending
before returning.  Also, the note below the --- tear-off line will be dropp=
ed
when the patch is applied, leaving the permanent commit log claiming both
operations complete while hiding the bitmap counter underflow and subsequent
write hang introduced for raid10.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 8a3bfd0421d37..01edde931cb0f 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -4093,9 +4093,9 @@ static void raid10_quiesce(struct mddev *mddev, int=
 quiesce)
>  	struct r10conf *conf =3D mddev->private;
> =20
>  	if (quiesce)
> -		raise_barrier(conf, 0);
> +		freeze_array(conf, 0);

[Severity: High]
Can switching raid10_quiesce() to freeze_array() cause bitmap_end_write() to
underflow the chunk counter and permanently hang future writes?

A failed write queued on conf->bio_end_io_list still holds an active
bitmap_start_write() reference because md_end_clone_io() -> md_bitmap_end()
has not run yet.  When __bitmap_resize() calls raid10_quiesce(mddev, 1),
freeze_array() returns immediately, and __bitmap_resize() replaces
bitmap->counts.bp with zeroed counters (copying only NEEDED chunks).

When raid10d later drains bio_end_io_list, bitmap_end_write() sets
NEEDED_MASK on a zeroed entry and executes (*bmc)--, wrapping the 16-bit
counter from 0x8000 to 0x7FFF (clearing NEEDED_MASK and setting COUNTER_MAX=
).
Every later write to that chunk then blocks forever on bitmap->overflow_wai=
t,
and if the bitmap page was not allocated, NEEDED_MASK is silently lost so a
re-added mirror skips resyncing the chunk.

[Severity: Medium]
Can this trigger a use-after-free of llbitmap->pctl during an online resize
with md-llbitmap enabled?

When growing chunks crosses a page boundary, llbitmap_resize() calls
raid10_quiesce(mddev, 1) and then llbitmap_expand_pages(), which frees
llbitmap->pctl before assigning the new array.  Because freeze_array() retu=
rns
with nr_pending > 0 while an error bio is queued, raid10d or a chunk-split
write bypassing wait_barrier() can locklessly dereference llbitmap->pctl:

CPU0                            CPU1 (raid10d)
llbitmap_resize()
  raid10_quiesce(mddev, 1)
    freeze_array(conf, 0)       /* returns with nr_pending =3D=3D nr_queued=
 */
  llbitmap_prepare_resize()
    llbitmap_expand_pages()
      kfree(llbitmap->pctl)
                                handle_write_completed()
                                  raid_end_bio_io()
                                    llbitmap_end_write()
                                      llbitmap_release_barrier()
                                        llbitmap->pctl[page_idx]
                                          <-- use-after-free
      llbitmap->pctl =3D pctl

A split write hitting stop_waiting_barrier() can race the same window via
llbitmap_raise_barrier().

[Severity: Medium]
Will llbitmap_reshape_finish() mismatch per-page percpu_ref counts when a
write is queued across reshape completion?

raid10_finish_reshape() calls llbitmap_reshape_finish(), which relies on
raid10_quiesce(mddev, 1) to drain active writes before updating
llbitmap->chunkshift.  If a failed write remains queued on conf->retry_list=
 or
conf->bio_end_io_list, raid10d later runs llbitmap_end_write() with the new
chunkshift, calling percpu_ref_put() on the wrong page index.

Whenever the old and new page indices differ, the old page's active ref lea=
ks
permanently (causing llbitmap_suspend_timeout() to time out forever) while =
the
new page's active ref underflows.

[Severity: High]
Does calling freeze_array(conf, 0) let chunk-split I/Os and raid10d bypass
conf->barrier while the array is supposed to be quiesced?

Unlike raid1, raid10 has no persistent array_frozen flag; freeze_array() cl=
ears
array_freeze_pending before returning.  When a queued error bio leaves
conf->nr_pending non-zero, any bio split across a chunk boundary in
raid10_make_request() populates current->bio_list[0] and satisfies
stop_waiting_barrier(), entering the quiesced section.

In addition, raid10d is not paused during quiesce:

CPU0                            CPU1 (raid10d)
raid10_quiesce(mddev, 1)
  freeze_array(conf, 0)         /* nr_pending =3D=3D nr_queued =3D=3D 1 */
  /* caller assumes quiesced */
                                pop r10_bio from retry_list (nr_queued =3D =
0)
                                handle_read_error()
                                  freeze_array(conf, 1)  /* 1 =3D=3D 0 + 1 =
*/
                                  fix_read_error()       <-- sync I/O
                                  raid10_read_request()  <-- bypasses barri=
er

In raid10_read_request(), stop_waiting_barrier() admits raid10d via the
thread->tsk =3D=3D current check, so normal and error-recovery I/O run
concurrently with quiesced operations such as bitmap resize.

[Severity: High]
Does returning from raid10_quiesce(mddev, 1) with queued error bios break t=
he
drain contract required by spare recovery, clustered resync, and array deta=
ch?

In md_sync_position(), recovery calls quiesce(1)/quiesce(0) so every prior
write completes bitmap_end_write() and sets NEEDED_MASK before
__bitmap_start_sync() scans the bitmap; with queued writes left behind,
recovery can skip dirty chunks and leave the new spare silently out of sync.

In md-cluster.c, process_suspend_info() relies on quiesce() to drain local =
I/O
before a remote node resyncs a range, but raid10d can still run
narrow_write_error() or fix_read_error() against that range.  In
mddev_detach(), unsuspended sysfs stops immediately unregister raid10d after
quiesce(), stranding queued r10_bios before __md_stop() frees conf.

[Severity: High]
Can __md_stop_writes() mark the array clean prematurely and leave
mddev->safemode_timer re-armed after timer_delete_sync()?

Callers such as md_notify_reboot(), md_set_readonly(), and dm-raid's
raid_postsuspend() invoke __md_stop_writes() without suspending mddev.
Because freeze_array(conf, 0) returns while failed writes sit on
conf->retry_list or conf->bio_end_io_list, __md_stop_writes() flushes the
bitmap and writes a clean superblock clearing MD_SB_CHANGE_PENDING.

When raid10d then drains those lists, handle_write_completed() can submit n=
ew
writes in narrow_write_error() after the array was marked clean or read-onl=
y,
and close_write() -> md_write_end() calls mod_timer(&mddev->safemode_timer)
after timer_delete_sync() already ran.  No later teardown path deletes
safemode_timer before mddev is freed, risking a use-after-free in
md_safemode_timeout().

[Severity: Medium]
Can stopping a raid10 array via sysfs array_state leak a queued read-error =
bio
or cause a use-after-free in raid10_end_read_request()?

array_state_store() reaches do_md_stop() -> __md_stop() -> mddev_detach()
without calling mddev_suspend(), and sync_blockdev() does not wait for
asynchronous readahead bios.  If a read error sits on conf->retry_list,
freeze_array(conf, 0) returns immediately and md_unregister_thread() stops
raid10d:

CPU0                            CPU1 (raid10d)
array_state_store()
  do_md_stop() -> __md_stop()
    mddev_detach()
      raid10_quiesce(mddev, 1)  /* returns with retry_list non-empty */
      raid10_quiesce(mddev, 0)
                                pop r10_bio from retry_list
                                handle_read_error()
                                  raid10_read_request()
                                    submit_bio_noacct(read_bio)
      md_unregister_thread()
    raid10_free_conf(conf)
    mddev->private =3D NULL
                                <softirq>
                                raid10_end_read_request()
                                  conf =3D r10_bio->mddev->private
                                    <-- NULL deref / use-after-free

If md_thread() instead sees kthread_should_stop() before invoking raid10d(),
the queued r10_bio is orphaned, leaking rdev->nr_pending and mddev->active_=
io
and leaving the page-cache folio locked forever.

[Severity: Medium]
Will setting conf->array_freeze_pending during raid10_quiesce() cause a wak=
eup
storm in allow_barrier() under active I/O?

With raise_barrier(), allow_barrier() only called wake_up_barrier() once wh=
en
nr_pending hit zero.  With freeze_array(), array_freeze_pending stays non-z=
ero
for the entire drain window, so every in-flight I/O completion wakes all
non-exclusive submitters waiting on conf->wait_barrier, forcing them to
contend on write_seqlock_irq(&conf->resync_lock) and re-sleep while
freeze_array() repeatedly takes conf->device_lock in flush_pending_writes().

On clustered raid10 peer nodes, process_suspend_info() calls raid10_quiesce=
()
every 32 MiB resync window during active I/O, turning a single wakeup per
quiesce into quadratic wakeup and lock contention.

[Severity: Medium]
Can freeze_array(conf, 0) hang permanently when a sync or reshape bio is
queued on conf->retry_list?

reschedule_retry() increments conf->nr_queued for sync, recovery, and resha=
pe
bios even though they do not increment conf->nr_pending.  When
raid10_quiesce(mddev, 1) is called with nr_pending =3D=3D 0 while a reshape=
 bio is
on conf->retry_list (for example from md_notify_reboot()), freeze_array()
sleeps waiting for nr_pending =3D=3D nr_queued:

CPU0                            CPU1 (raid10d)
md_notify_reboot()
  __md_stop_writes()
    raid10_quiesce(mddev, 1)
      freeze_array(conf, 0)
        /* nr_pending=3D0, nr_queued=3D1: sleeps */
                                pop reshape r10_bio from retry_list
                                conf->nr_queued--  /* now 0, no wake_up */
                                reshape_request_write()
                                  handle_reshape_read_error() < 0
                                    return;        /* skips put_buf() */
        /* stuck forever */

Because raid10d() decrements conf->nr_queued without waking conf->wait_barr=
ier
and the error abort path in reshape_request_write() skips put_buf() ->
lower_barrier(), freeze_array(conf, 0) never receives a wakeup.

>  	else
> -		lower_barrier(conf);
> +		unfreeze_array(conf);

[Severity: Low]
Does unfreeze_array() hold write_seqlock_irq(&conf->resync_lock) across
wake_up(&conf->wait_barrier), unlike lower_barrier()?

Keeping the seqlock held with interrupts disabled while waking all blocked
submitters forces woken threads on other CPUs to spin on resync_lock and
causes concurrent wait_barrier_nolock() callers to fail read_seqretry() and
fall back to the locked path.  Releasing resync_lock before wake_up(), as
lower_barrier() does, avoids extending that critical section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220122702.2383=
46-1-mykola@meshstor.io?part=3D1
