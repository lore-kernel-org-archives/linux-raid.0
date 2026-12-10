Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893941;
	b=krUtstoJjFvJhdeQu1HrM2P79vLXIMzKMO/QI5Uq8AdBYV5BwhG5NvfMN0JJ8Ipcv+jT
	 4taZxNmagS8qwyCxudLUmrok6dUHggFoGw8fnt3jfAy31d0GLy6rgRTkFF9eO+InlKPKy
	 UYK2EQMrgCZgpBDcKMyG4o5OLzvQAFlp+wYQgb1nD62JlbbMTUrrj7dneZOU2b5rIJcFW
	 7XIX5w/oIj4j2vW+FyeMygnGDJ3JVgy9xhBhmyaSKiXomOfBDPjD8pP1CU79brOdfkP9K
	 4c2aBPH4Xw88qKFXSzQNVbTq6ul+GGeu+8kDRP2zcMxYdFljVM00QGu3wN5wT2f5rkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+A+3DMNayrwIp2DteuQUttSMDZ56+KoGlNcLOjtRFM=;
	b=bRlW7bsPKsgunoZd7ofopxzTwtw+1+vs+FS9iMD0pVXC3bg6T7HP0I2ZiFBEoakH86Cj
	 iinl4L/BhhLf0j3QrgzNnGdurIXTsl0eMCwA2xFjguKsKs2l8zuqmm3tuqbNMWsoRKI0T
	 NROCOycjC48vxkflk8Stp5//l36147g9OYnu3bCruxBXsh5BtEVPC/hsFDbWCUcACju5e
	 11eKmyCjQMDsu/oyMJ1Y/+Coz6uIGKxqfEKkWIBQ+J//rrTqw45+cnWw3rSMkAvVkcZBV
	 e7zvxaFcgUwMLp3ouKLjJv0cBFmPeXbgxtHu2csfnhMFbS3TMX4pThAfCiCFDNMWMQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYDaGLyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DF0606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYDaGLyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8421F00936;
	Thu, 10 Dec 2026 09:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893940;
	bh=B+A+3DMNayrwIp2DteuQUttSMDZ56+KoGlNcLOjtRFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYDaGLyVIaX+4ZzHt4a10QoPcP39GlOuGHDBKGISWh4KkyHbtdzJHdKZo2NCM0aSs
	 b09HRSohXblj0hnMwgPKy8zPljx9UjQ4VT+Zs3jb0lCIx2H+6gFuCQoXIhYptXlf9G
	 l552iuVP0LuNMVI1jz+O0MTtKqDkobaU9kJT/hJCywP6lpWepVqtW50bm3X0saAtpp
	 pAFNTiX1l+jlpN6WoV/0HciOsXstTZgaWjPLnV9U3JUxlCfqjZBEWdJc3Mx3dDwRep
	 n6tD12WpL91j9IYMjYvOlKYWtBL8AVX23zPKc9sZmQ1u5kscfWE6rPk//7d/CfThiF
	 7pHPBzv1zX9dw==
Message-ID: <sashiko-outbox-260639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid5: use core discard handling for RAID5 and RAID6
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-23-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-23-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:12:20 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] md/raid5: raid5_run() sets MD_FAST_DISCARD ignoring discard
  safety gate
- [Critical] md/raid5: direct core discards bypass stripe cache, sync,
  and quiesce
- [Critical] md/raid5: raid5_map_sector() lacks reshape checks and
  geometry locking
- [High] md/raid5: build failure from missing MD_FAST_DISCARD and
  map_sector
- [High] md/raid5: raid5_run() sets MD_FAST_DISCARD for RAID4 without
  map_sector
- [High] md/raid5: MD_FAST_DISCARD becomes stale across runtime journal
  and PPL changes
- [Medium] md/raid5: raid5_free() fails to clear MD_FAST_DISCARD on
  teardown and takeover
- [Medium] md/raid5: 32-bit int overflow and sector_div() truncation in
  raid5_map_sector()
--

commit 3897b1717c845911480eec34b8c96d346a814bab
Author: Yu Kuai <yukuai@fygo.io>

md/raid5: use core discard handling for RAID5 and RAID6

This commit enables MD_FAST_DISCARD in raid5_run() for arrays without a
journal or PPL, and adds a raid5_map_sector() callback to translate
full-stripe offsets to member disk sectors for RAID5 and RAID6.

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index d52adf81065a7..86620c4c9cb0d 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -8313,6 +8313,9 @@ static int raid5_run(struct mddev *mddev)
>  	if (ret)
>  		goto abort;
> =20
> +	assign_bit(MD_FAST_DISCARD, &mddev->flags,
> +		   !conf->log && !raid5_has_ppl(conf));
> +
>  	return 0;
>  abort:
>  	md_unregister_thread(mddev, &mddev->thread);

[Severity: High]
Does this build without the core MD_FAST_DISCARD and map_sector changes?

MD_FAST_DISCARD is not declared in enum mddev_flags in drivers/md/md.h,
and struct md_personality has no map_sector member for raid5_personality
and raid6_personality to initialize.  In addition, md_handle_request() in
drivers/md/md.c has no fast-discard path that checks MD_FAST_DISCARD or
calls pers->map_sector().

[Severity: Critical]
Can setting MD_FAST_DISCARD here bypass conf->raid5_discard_unsupported
and corrupt parity?

raid5_set_limits() always advertises max_hw_discard_sectors =3D UINT_MAX so
ID_LLBITMAP sees discards, while recording unsafe setups in
conf->raid5_discard_unsupported (including the default
devices_handle_discard_safely =3D false).

Previously, raid5_discard_limits() and make_discard_request() blocked
unsafe member discards.  Ignoring conf->raid5_discard_unsupported here
(and on dm-raid where raid5_set_limits() is skipped) sends raw discards to
unsafe drives, silently corrupting parity and breaking ID_LLBITMAP discards.

[Severity: High]
Will raid5_run() also set MD_FAST_DISCARD on RAID4 arrays even though
raid4_personality has no .map_sector?

raid4_personality shares .run =3D raid5_run, so RAID4 arrays without a
journal or PPL will run with MD_FAST_DISCARD set and pers->map_sector
NULL.  Any discard on a RAID4 array can trigger a NULL pointer dereference
unless raid5_run() excludes conf->level =3D=3D 4 or sets raid4's .map_secto=
r.

[Severity: High]
Can MD_FAST_DISCARD go stale when a journal or PPL is added or removed at
runtime?

If MD_HAS_JOURNAL is set at assembly with a missing journal disk,
conf->log stays NULL and raid5_run() sets MD_FAST_DISCARD; hot-adding the
journal in raid5_add_disk() then starts conf->log without clearing it.
Enabling PPL in raid5_change_consistency_policy() also leaves it set.

Direct core discards then bypass the active write-back journal or PPL,
risking stale-data resurrection or RAID5 write-hole corruption.
Conversely, disabling PPL or removing a journal disk in
raid5_remove_disk() never re-evaluates MD_FAST_DISCARD.

[Severity: Medium]
Should raid5_free() clear MD_FAST_DISCARD when detaching the personality?

mddev->flags is preserved across level_store() takeovers (such as RAID5 to
RAID0 or RAID1) and md_run() bitmap_abort unwinds, and neither raid0.c nor
raid1.c includes MD_FAST_DISCARD in UNSUPPORTED_MDDEV_FLAGS.  A target
personality without .map_sector can then inherit a stale MD_FAST_DISCARD.

[ ... ]

> @@ -9266,6 +9269,21 @@ static sector_t raid5_bitmap_array_sectors(struct =
mddev *mddev, bool previous)
>  	return raid5_size(mddev, mddev->dev_sectors, conf->raid_disks);
>  }
> =20
> +static sector_t raid5_map_sector(struct mddev *mddev, struct md_rdev *rd=
ev,
> +				 sector_t offset)
> +{
> +	struct r5conf *conf =3D mddev->private;
> +	sector_t stripe_sectors =3D conf->chunk_sectors *
> +				 (conf->raid_disks - conf->max_degraded);
> +	sector_t stripe =3D offset;
> +
> +	if (sector_div(stripe, stripe_sectors))
> +		return MaxSector;
> +
> +	/* A complete data stripe occupies one chunk on every member. */
> +	return stripe * conf->chunk_sectors + rdev->data_offset;
> +}

[Severity: Critical]
How does a direct core discard stay coherent with the RAID5/6 stripe
cache, active I/O, and quiesce?

Processed stripes stay hashed in conf->stripe_hashtbl with R5_UPTODATE
pages, which handle_stripe_clean_event() clears and unhashes on discard.
Bypassing the cache leaves stale pages behind, so reads return old data
and partial RMW writes corrupt parity against zeroed disk blocks.

Direct discards also skip make_discard_request()'s waits on STRIPE_SYNCING
and overlapping toread/towrite bios under sh->stripe_lock, racing with
active writes and background resync, check, or recovery.

In addition, raid5_quiesce() only drains active_stripes and
active_aligned_reads, leaving core-submitted discards untracked and able
to stay in flight past quiesce during raid5_start_reshape().

[Severity: Critical]
What prevents raid5_map_sector() from mapping discards with stale or torn
reshape geometry?

During a reshape (conf->reshape_progress !=3D MaxSector), stripes use either
old geometry with data_offset or new geometry with new_data_offset.
Without a reshape check, raid5_map_sector() combines new geometry with old
data_offset and discards wrong physical sectors.

It also lacks read_seqcount_begin/retry(&conf->gen_lock) and a local
snapshot of conf->chunk_sectors.  raid5_start_reshape() updates geometry
under gen_lock before updating mddev->reshape_position, and on 2-drive
RAID5 arrays raid5_check_reshape() mutates conf->chunk_sectors live:

CPU0                              CPU1
raid5_map_sector()
  stripe_sectors =3D
    conf->chunk_sectors * ...
  sector_div(stripe, ...)
                                  chunk_size_store()
                                    raid5_check_reshape()
                                      conf->chunk_sectors =3D new_chunk
  return stripe *
    conf->chunk_sectors + ...  <-- wrong sector discarded

Similarly, end_reshape() updates rdev->data_offset before smp_wmb() and
clearing reshape_progress, while raid5_map_sector() has no paired
smp_rmb() before reading rdev->data_offset.

[Severity: Medium]
Can stripe_sectors overflow 32-bit int and truncate in sector_div()?

conf->chunk_sectors, conf->raid_disks, and conf->max_degraded are all
32-bit ints, so the product overflows signed 32-bit arithmetic before
widening to sector_t.  In addition, sector_div() expands to do_div(),
which truncates the divisor to uint32_t.

With large chunk sizes and high disk counts (for example, 2 GiB chunks
across 1024 data disks), stripe_sectors wraps to 0 and triggers a
divide-by-zero panic or maps to the wrong member sector.  Computing the
product in u64 and using div64_u64_rem() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-23-yukuai@kernel.org?part=3D1
