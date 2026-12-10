Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893768;
	b=Ac/4IRXTRa/MS24SNSQuFmUQMrzu4/h7B+c6hzu3aYnMrxJAw+RZPXt4gpAp7MEWggAt
	 KR2+uD+utMupaZPs2fSZnllGIHlP5dYfGOJwnSElvt8TpWbTT7avN18J2M5/ie107iR/v
	 6egkKy3mBiGc46f5bLuJnYYKQFnxfuVAw2RPf7Y9oGlk4NicPP8mhvN9qZy5a134rklHQ
	 d0q0oSPFYOBELiBQlv/Tr8Hc2cvg5dLUcDSkFKjcJCXfBiImu28KJ1XHTfejXrAJ8VZ4R
	 Y706Ta8lTyqnPRtqEE/BX0PWeubobMP3aDO4Fm6u2sExF7/B0hwyyQFlaMjhjkhqI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KeSB4210El9+lL/oqgNNSd5cnBeNK1We+lnOitpejtQ=;
	b=rV4qS8/+q6TO36jYB5EHvqZcTbZSJ1rxVev+b90+CM3kpnZXouP/WwQFNQ10ug/URrBu
	 lXjn1972lE3lmOvSp2QOpNBKChZvkxqVOUexjy2ThdFiLoFC9/zhe84ejGZnEfM0ncGmQ
	 CaK/GIMVMGa8RTH3tBc4RRAqbDxX8qzOMbhgESMpCL7JcTFr73enUegxP92P1BPHHfuib
	 fG4luCYwmsW/c24j16cLqocT3sMdpq+9ggd7FHPkhsFFr9ag0snw5jLRgR9r7S2vvFQ7P
	 W7w0daLkLM0z2r34cZpePK7D61rUV+gi2WFzfDmNJ0LYE3slvkC5TPzs6pFOEEo5QBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc3LisvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CAC606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc3LisvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B6A1F00A07;
	Thu, 10 Dec 2026 09:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893768;
	bh=KeSB4210El9+lL/oqgNNSd5cnBeNK1We+lnOitpejtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yc3LisvF5G2og6P1ZkW/LuAsOYb90e4+EI+QlPguq0WWbgJhqmG+ivB3mCsvbRDl4
	 el5+BAeBoBHnFyzigj/+8GOK6skjRJ21MgNooB41MQeHTbHINk/sBl/ZV+mitQqEw0
	 DbOUZoDZI7ZJDoxJIqwYqAeD2aWY3NHlePrcBc6z+kNwG14EUmKIT9819N9mC69yd/
	 qCnzIbPTYwyQoyRK1QhZ2lEWAPv+lmZBTlNGxCTMo8WdwSlWyRYH7He4snKmZKlJgy
	 eHj5gNayRpfyjJ0HzcCv18tV9V5cJsAn2WwcV7R8Kl4K1++TRgFYFtzC1t1h6QHdIg
	 ePNMJ2t1iPFeg==
Message-ID: <sashiko-outbox-260621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-llbitmap: rerun sync if writes race close_sync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-7-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-7-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:09:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/llbitmap: infinite recovery livelock during online disk
  replacement
- [High] md/llbitmap: broken RAID4/5/6 lazy recovery rerun and false
  degradation
- [High] md/llbitmap: missing check and intr guards clobber
  mddev->resync_offset
- [Medium] md/llbitmap: TOCTOU race between llbitmap_close_sync() and
  reap clears sync
- [Low] md/llbitmap: missing Fixes trailer for llbitmap_close_sync() bug
  fix
--

commit ff0d5f7080bb0c74132452d778dca45af762ea7d
Author: Yu Kuai <yukuai@fygo.io>

> md/md-llbitmap: rerun sync if writes race close_sync
>
> llbitmap can end a sync pass with chunks still left in need_sync state.
> This happens when writes race with the final Endsync transition in
> llbitmap_close_sync().
>
> When that happens md finalizes the resync thread even though llbitmap
> still has pending sync work, so no new pass is scheduled and users can
> observe need_sync bits that never transition to syncing until some later
> manual action retriggers synchronization.
>
> Only do this while the array is not degraded. Once a member is missing,
> those chunks should be handled by the real recovery path when a spare is
> added, not by keeping the sparse resync pass artificially alive.
>
> Detect leftover llbitmap sync work after BitmapActionEndsync and keep the
> sync operation open so md schedules another pass immediately on healthy
> arrays.
>
> Signed-off-by: Yu Kuai <yukuai@fygo.io>

[Severity: Low]
This looks like a bug fix for llbitmap_close_sync().  Should this
include:

  Fixes: 5ab829f1971d ("md/md-llbitmap: introduce new lockless bitmap")

> diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
> index 1c9fcc746ec69..fce225031def2 100644
> --- a/drivers/md/md-llbitmap.c
> +++ b/drivers/md/md-llbitmap.c

[ ... ]

> @@ -1840,6 +1862,19 @@ static void llbitmap_close_sync(struct mddev *mdde=
v)
> =20
>  	llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
>  			       BitmapActionEndsync);
> +	if (!mddev->degraded && llbitmap_has_sync_work(llbitmap)) {
> +		/*
> +		 * Writes can race with the final Endsync transition and leave
> +		 * sync work behind the just-finished pass. Keep the sync
> +		 * operation open so md will schedule another pass instead of
> +		 * finalizing this one as complete.
> +		 */
> +		if (test_bit(MD_RECOVERY_SYNC, &mddev->recovery))
> +			mddev->resync_offset =3D 0;
> +		mddev->curr_resync =3D MD_RESYNC_ACTIVE;
> +		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
> +		md_wakeup_thread(mddev->thread);
> +	}
>  }

[Severity: High]
Can overwriting mddev->curr_resync here cause an infinite recovery
livelock during online disk replacement?

During replacement on a healthy array, mddev->degraded is 0 and
md_do_sync() runs ACTION_RECOVER with MD_RECOVERY_SYNC clear.  Lowering
mddev->curr_resync to MD_RESYNC_ACTIVE skips md_finish_sync(), so the
replacement rdev never gets recovery_offset set to MaxSector.

In md_reap_sync_thread(), spare_active() then leaves the replacement
inactive and md_update_sb() sets its recovery_offset to dev_sectors.
Every next ACTION_RECOVER pass starts at dev_sectors =3D=3D max_sectors,
syncs nothing, and loops forever while suspending array I/O.

[Severity: High]
Does this fail to rerun raid456 lazy recovery and falsely degrade a
healthy array on the first pass?

On raid456, llbitmap_state_machine() triggers MD_RECOVERY_LAZY_RECOVER
instead of MD_RECOVERY_SYNC.  Because MD_RECOVERY_SYNC is clear,
resync_offset stays MaxSector and md_reap_sync_thread() then clears
MD_RECOVERY_LAZY_RECOVER, leaving BitNeedSync chunks permanently stuck.

On the first lazy recovery pass after assembly, recover_rdev starts with
recovery_offset =3D=3D 0.  Skipping md_finish_sync() stops
raid5_spare_active() from restoring In_sync, so raid5_calc_degraded()
marks the healthy array degraded.

[Severity: High]
Should this check MD_RECOVERY_INTR and MD_RECOVERY_CHECK before
resetting mddev->resync_offset to 0?

When resync or repair is interrupted, sync_request() calls
md_bitmap_end_sync() right before close_sync(), reverting BitSyncing
chunks to BitNeedSync.  Without a !MD_RECOVERY_INTR guard, this discards
the curr_resync checkpoint and resets resync_offset to 0.

action_store() also sets MD_RECOVERY_SYNC for read-only ACTION_CHECK.
Without checking MD_RECOVERY_CHECK, a check ending with any BitNeedSync
chunk clobbers resync_offset to 0, dirtying the superblock and turning a
read-only scrub into an unsolicited ACTION_RESYNC.

[Severity: Medium]
Can a concurrent write still lose its sync trigger in the window between
llbitmap_close_sync() and md_reap_sync_thread()?

llbitmap_has_sync_work() scans without quiescing writes, and
md_reap_sync_thread() clears the recovery bits much later after
synchronous superblock I/O:

CPU0 (sync_thread / md thread)     CPU1 (write I/O)
llbitmap_close_sync()
  llbitmap_has_sync_work() -> false
                                   llbitmap_start_write()
                                     llbitmap_write(BitNeedSync)
                                     set_bit(MD_RECOVERY_NEEDED)
                                     set_bit(MD_RECOVERY_SYNC)
md_finish_sync()
  resync_offset =3D MaxSector
md_reap_sync_thread()
  md_update_sb()
  clear_bit(MD_RECOVERY_SYNC)      <-- drops sync request
  clear_bit(MD_RECOVERY_LAZY_RECOVER)

When md_choose_sync_action() runs next, resync_offset is MaxSector and
the recovery flags were cleared, so the chunk stays stuck in BitNeedSync.

Rechecking pending bitmap sync work after md_reap_sync_thread() clears
the flags, or inside md_choose_sync_action() via a bitmap_ops hook,
would close this window without mutating md core sync state here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-7-yukuai@kernel.org?part=3D1
