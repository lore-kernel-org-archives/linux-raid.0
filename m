Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894070;
	b=GmpJAwTBG7Xzl6Z0JwhxbkdbJzy/pEcdcUXCKgTaiYLwa/uQPIQInHj5GggSMgF3mV0i
	 jApwrUNei6OIMjqxV6BPPFf29JJaertA2G3wrlaT6rFuQo0pkFk+sPYMLDiH+64Nj8Xku
	 3FhpodJjZX9+e+nc/qnM4DtLQ1noLiGzZbMzsWnNHwZaAXxErQGDZL8iZXoyOE1f0RR/G
	 KNdnu6YJrliRavtXFV/v9pwWjYOFjy5XbF35q1O3weYOccEWrcRJ7051VREehnCvH9E0W
	 r+hTxu9y6K4c5DenS3P0Ck5ejtOqD6BAgMQS4FHxEFu17bxvkMESM3aCuRNJxOoCktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ere6ALCd80g9w0Z6CwZw8JBUPes4gyolRHjdFBJBFQ4=;
	b=g4YHcZa5cIoKbbUREeYXfYd000hy7+fjq6grw1TzrYFCeUj2UIpfyUmYc4vpkzENTZna
	 imEqDROq5ChC/akgeNoAdTyIOYvYM2S10v7AmQy23EClIEDuFSE5vNJwTl8b9EWqGVFYd
	 DmvcPhnYtgWqQDVHytvIyKbrOs7fOYCKvPH1DmEfoUNV1fa7LT/6DAEVPkzvkRhc6L8Xo
	 SjhroBdS7FLe5dp69fb+lrf1K9kL+Ez5crrAlMQolxuWhkHelAeep2klrTZVqHItpYQ45
	 MxUxlRlqMV9XaVr9kHvLTyW8/nKoA4uGiWapn1WfRrZVdvHdEHasqyZHT4cOsvoaIlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCXgKjj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A585606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCXgKjj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88BE21F00936;
	Thu, 10 Dec 2026 09:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894069;
	bh=Ere6ALCd80g9w0Z6CwZw8JBUPes4gyolRHjdFBJBFQ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WaCXgKjjpNxz5mvroUANOxE+9ycb3m2/j+9O1xGzvbFyO+XjDfJDo++wj2zphVvCx
	 LvbzMoRk67mJGDRZfUEUc1llBMMas6iqPd6iNfUX3JOZlvLLc9H2RJWjHf+E4oSOzK
	 KH/U91g8nVBVcSMj/FHJQ2JxWLE6eXWx7Hy6lzCUBQI0ST9JhSDgqRQLf0fXVyc4ip
	 ABg1tTi5ZCVnb65EUl4uxp0O2iMZl75VMOyWLtrnSxJK/fvj/5SfF9YDMN5IaHA9mF
	 v4v9DeW53JKtknkEMx91AbeEkAeDlkezjUh2TrZN1S0EDq+YqfEYoIhW6syOX1Hvp7
	 Uz9ASC4kCbh6A==
Message-ID: <sashiko-outbox-260642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-llbitmap: skip load state walk for single-disk
 RAID1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-6-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-6-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:14:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] md/md-llbitmap: llbitmap_load() drops BITMAP_STALE on
  single-disk RAID1
- [High] md: llbitmap_load() skips state walk on 1-disk RAID1 with
  replacement
- [Medium] md: llbitmap_load() skips state reconciliation on single-disk
  RAID1
- [Medium] md/md-llbitmap: llbitmap_load() leaves single-disk RAID1
  states unreconciled
--

commit c6c652f7f4415ff29b68f9e4ca6e26184492846b
Author: Yu Kuai <yukuai@fygo.io>

md/md-llbitmap: skip load state walk for single-disk RAID1

This patch skips calling llbitmap_state_machine() from llbitmap_load()
when the array is a single-disk RAID1.

> diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
> index 1c9fcc746ec69..50aede8330191 100644
> --- a/drivers/md/md-llbitmap.c
> +++ b/drivers/md/md-llbitmap.c
> @@ -1509,7 +1509,8 @@ static int llbitmap_load(struct mddev *mddev)
>  		mutex_unlock(&mddev->bitmap_info.mutex);
>  		return ret;
>  	}
> -	llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1, action);
> +	if (mddev->level !=3D ID_RAID1 || mddev->raid_disks !=3D 1)
> +		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1, action);
>  	mutex_unlock(&mddev->bitmap_info.mutex);
>  	return 0;
>  }

[Severity: High]
Can clearing BITMAP_STALE before skipping BitmapActionStale lead to
silent mirror divergence if the array is later grown back to two disks?

llbitmap_load() clears BITMAP_STALE via test_and_clear_bit() before this
check, and llbitmap_update_sb() persists the cleared flag while
llbitmap->events_cleared stays 0.

If a 2-disk RAID1 loses a member, shrinks to 1 disk, reloads with a stale
bitmap, grows back to 2 disks, and re-adds the old disk,
super_1_validate() evaluates ev1 < md_bitmap_events_cleared(mddev) as
false and preserves rdev->saved_raid_disk >=3D 0.

raid1_add_disk() then leaves conf->fullsync at 0, so raid1_sync_request()
skips every BitClean chunk and marks the diverged member In_sync.
Advancing llbitmap->events_cleared to mddev->events would prevent
accepting the old disk without a full sync.

[Severity: High]
What happens on a single-disk RAID1 that has an active Replacement disk
in conf->mirrors[1]?

When a disk with rdev->saved_raid_disk >=3D 0 is added as a replacement,
super_1_sync() persists MD_FEATURE_RECOVERY_BITMAP.  If the array crashes
mid-replacement with BitDirty chunks on disk (or reloads with
BITMAP_STALE), setup_conf() leaves conf->fullsync at 0 and
mddev->degraded at 0.

Because llbitmap_load() skips converting BitDirty or stale BitClean
chunks to BitNeedSync, llbitmap_start_sync() sees mddev->degraded =3D=3D 0
and returns false for those chunks when recovery resumes.

raid1_sync_request() then skips copying them onto the replacement disk,
and raid1_spare_active() promotes the incomplete replacement to In_sync
while marking the original disk Faulty, causing silent data corruption.

[Severity: Medium]
Does skipping llbitmap_state_machine() leave loaded BitDirty chunks stuck
with pending_timer unarmed after an unclean shutdown?

On reassembly, llbitmap_alloc_pages() loads persisted BitDirty bytes
without arming pending_timer.  Overwrites to those chunks hit BitNone in
state_machine[BitDirty][BitmapActionStartwrite] and bypass mod_timer(),
leaving them dirty until another chunk is written or llbitmap_flush() runs.

Leftover BitDirty entries also cause llbitmap_set_page_dirty() to call
llbitmap_infect_dirty_bits() on sibling writes in the same io_size
subpage, turning BitUnwritten chunks dirty and losing the BitUnwritten
skip optimization if a second disk is later added.

[Severity: Medium]
Could skipping the load walk also leave persisted BitSyncing,
BitNeedSync, and invalid chunk states unreconciled on single-disk RAID1?

Shrinking a degraded 2-disk RAID1 to 1 disk via raid1_reshape() leaves
BitNeedSync chunks in the bitmap, and a crash during replacement recovery
or resync after raid1_sync_request() can leave BitSyncing on disk.

Because state_machine[BitSyncing] maps both BitmapActionStartwrite and
BitmapActionDaemon to BitNone, loaded BitSyncing chunks can never be
cleared by writes, md_llbitmap_daemon_fn(), or clean llbitmap_flush()
stops and remain permanently stuck as syncing in bits_show().

Leftover BitNeedSync chunks still cause md_llbitmap_daemon_fn() to
schedule MD_RECOVERY_SYNC because mddev->degraded is 0, and invalid
on-disk state bytes go unsanitized at load time.  Reconciling chunk
states on load without scheduling recovery would avoid these stuck states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-6-yukuai@kernel.org?part=3D1
