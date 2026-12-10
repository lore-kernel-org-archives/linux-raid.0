Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894037;
	b=YbdBpl5Cd6/REeoLhYdEko24BBJBykLDqEpoCorC9QDJFHI3QC65awmfoFf2hK8jht9x
	 oOQq1tQWYDI3nMERf9f1ZAgU0LiSY1jia2Kn85x0cKVgrXRC9yAHzc9KcXLdhiFpZifMK
	 StiavyFCBsEBZC69YsJZetp+PGtgvufTzu38wzmZylGERkzJ1sfT5yGKqrQLsFg5Q6YOd
	 VvEjxblXyuaHMHwtxMAFAQ4HSkqwVB9mIi6x540wxaKIat6ejBnAD3byoBb5a9RC+PE2x
	 lazbvlgtel8LRiBov3UFN8xpY43/pN4oRiLjJjv8gQNhreHmI4SfhXdkgAomOJpUcHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HpyRWKHC6+/u0LIfcND+jPGZmUkfD3UTqZCiXVu80DM=;
	b=aepvkx4zQoBodIGpXdmYG8PoroW3fPD8NM+lX0hK/QsF2hs8VIGdWoxJwKB/UuHQutQZ
	 C2LycX9OWBqLtoKd5kr2gBO2Hewyw7fTt3JiIV3V/MNd+wn7zLXOpIoPALvwLAbHpR7IO
	 SzT7D7X0xZGlVoQGDtE3CtQCcGTcTzOl7t/kGmtdbqtooBXqnUTsXXwx6R6Lg348BdXg8
	 vbC5vyPbX2DCnlTLRAqPqDhKbZ+rd2U3gQLKpIJrq9rgl//Dnem3wY+gEMC6/UL+ac2ER
	 CtOrwbH+072bf6pxO6beQB70tcT8ghXuOIvULlj15AUgMSZsf6PRmrTaR5JtWzyBvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ona58hDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5682606A687
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ona58hDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561191F0092B;
	Thu, 10 Dec 2026 09:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894037;
	bh=HpyRWKHC6+/u0LIfcND+jPGZmUkfD3UTqZCiXVu80DM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ona58hDblG4f4ZCpEtcXIFAAQ9qyMQbyW1Sy9tyQdYll5KkVgPdVaBTnZBJHPt8v/
	 nJ6UM36/j5jgUjEbXSa/GHh5neerePkhlFGfISEfXe3c0pPmR1eCdvklTSx8ua/RfW
	 8iLgFjCWHcYzwi5beb+uIobcLNIV+RpB8ZupEepVp+aJ+8f9AtB97OryabjDf0gB7y
	 nFX3gFxkG6FIsRiTiL2IoybBaW3Vg5NzDdYscDGKWgrpwrnFOdRKvAIwUv69WoM/rQ
	 00c4eAMXsvlZ/zygdl6BfNLndOGpZO3OW5x8TYk18ztec8pF/QO6snWHkGzOPlnTBy
	 gpTzGyGVrZJXw==
Message-ID: <sashiko-outbox-260641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid10: use core discard handling for near layouts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-22-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-22-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:13:57 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/raid10: build fails due to missing MD_FAST_DISCARD and
  map_sector
- [High] md/raid10: MD_FAST_DISCARD not updated across online layout
  reshapes
- [High] md/raid10: mddev_is_clustered() always false in raid10_run()
- [Medium] md/raid10: raid10_map_sector() and MD_FAST_DISCARD ignore
  reshape state
- [Medium] md/raid10: MD_FAST_DISCARD left set on raid10_run() error and
  raid10_free()
--

commit ac2a0536cd3ee56fa506fd92c21ada3e18866282
Author: Yu Kuai <yukuai@fygo.io>

md/raid10: use core discard handling for near layouts

This commit sets MD_FAST_DISCARD for non-clustered RAID10 near layouts in
raid10_run() and adds a raid10_map_sector() callback to
raid10_personality to map array offsets to contiguous member ranges.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..d2963c9cbe9fa 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -4044,6 +4044,9 @@ static int raid10_run(struct mddev *mddev)
>  	md_set_array_sectors(mddev, size);
>  	mddev->resync_max_sectors =3D size;
>  	set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
> +	assign_bit(MD_FAST_DISCARD, &mddev->flags,
> +		   !mddev_is_clustered(mddev) &&
> +		   conf->geo.far_copies =3D=3D 1 && !conf->geo.far_offset);
> =20
>  	if (md_integrity_register(mddev))
>  		goto out_free_conf;

[Severity: High]
Are the prerequisite MD core changes missing from this tree?

MD_FAST_DISCARD is not declared in enum mddev_flags in drivers/md/md.h,
and struct md_personality has no map_sector member for raid10_personality
below.  Without those definitions and the core discard path in
drivers/md/md.c, drivers/md/raid10.c fails to compile when
CONFIG_MD_RAID10 is enabled.

[Severity: High]
Can mddev_is_clustered(mddev) ever be true inside raid10_run()?

In md_run(), pers->run(mddev) runs before md_bitmap_create(mddev), which
is the only path that initializes mddev->cluster_info (via
md_bitmap_read_sb() -> md_setup_cluster() -> join()) and
mddev->bitmap_info.nodes.

Every clustered near-layout RAID10 array therefore gets MD_FAST_DISCARD
set.  Discards then bypass raid10_make_request() and its area_resyncing()
coordination, risking cross-node mirror divergence and data corruption
during remote resync.

[Severity: High]
Should MD_FAST_DISCARD also be updated across online layout reshapes?

raid10_check_reshape() allows online reshapes between near layout and
offset layout (far_copies > 1 && far_offset !=3D 0), but neither
raid10_start_reshape() nor raid10_finish_reshape() updates
MD_FAST_DISCARD.

After a near-to-offset reshape finishes, MD_FAST_DISCARD stays set even
though raid10_map_sector() ignores far_copies, far_offset, and stride,
discarding wrong member sectors and silently corrupting live data.
Reshaping from offset to near also leaves MD_FAST_DISCARD cleared.

[Severity: Medium]
Can MD_FAST_DISCARD remain set in mddev->flags after raid10_run() fails
or after raid10_free()?

raid10_run() sets MD_FAST_DISCARD before the reshape offset check that
can jump to out_free_conf, and neither out_free_conf nor raid10_free()
(used by md_run()'s bitmap_abort path and do_md_stop(mddev, 2)) clears
it.

If level_store() then switches the inactive array to another personality
that does not clear MD_FAST_DISCARD or implement map_sector, the stale
flag can trigger a NULL pointer dereference or misrouted discards unless
the missing MD core code clears MD_FAST_DISCARD on stop or startup.

> @@ -5053,6 +5056,29 @@ static sector_t raid10_bitmap_sync_size(struct mdd=
ev *mddev, bool previous)
>  	return raid10_size(mddev, 0, conf->geo.raid_disks);
>  }
> =20
> +static sector_t raid10_map_sector(struct mddev *mddev, struct md_rdev *r=
dev,
> +				  sector_t offset)
> +{
> +	struct r10conf *conf =3D mddev->private;
> +	struct geom *geo =3D &conf->geo;
> +	sector_t stripe =3D (offset >> geo->chunk_shift) * geo->near_copies;
> +	int disk =3D rdev->raid_disk;
> +	int first_disk;
> +	int copy;
> +
> +	first_disk =3D sector_div(stripe, geo->raid_disks);
> +	if (disk < first_disk)
> +		stripe++;
> +
> +	copy =3D disk - first_disk;
> +	if (copy < 0)
> +		copy +=3D geo->raid_disks;
> +
> +	return (stripe << geo->chunk_shift) +
> +	       (copy < geo->near_copies ? offset & geo->chunk_mask : 0) +
> +	       rdev->data_offset;
> +}

[Severity: Medium]
Is raid10_map_sector() safe while a reshape is active, interrupted, or
finishing?

raid10_run() sets MD_FAST_DISCARD without checking
conf->reshape_progress =3D=3D MaxSector, and raid10_start_reshape() updates
conf->geo without clearing it.

During an active or interrupted reshape (md_reap_sync_thread() clears
MD_RECOVERY_RESHAPE even on MD_RECOVERY_INTR), the two halves use
conf->prev + rdev->data_offset and conf->geo + rdev->new_data_offset.

raid10_map_sector() always combines conf->geo with rdev->data_offset
without conf->device_lock or wait_barrier(), mapping discards to wrong
sectors and racing with end_reshape() updating rdev->data_offset:

CPU0                                CPU1
raid10_map_sector()                 end_reshape()
  geo =3D &conf->geo                    spin_lock_irq(&conf->device_lock)
  ...                                 conf->prev =3D conf->geo
                                      md_finish_reshape()
                                        rdev->data_offset =3D new_data_offs=
et
  ... + rdev->data_offset  <-- data race / wrong offset
                                      conf->reshape_progress =3D MaxSector
                                      spin_unlock_irq(&conf->device_lock)

Unless the missing MD core caller gates fast discard on
mddev->reshape_position =3D=3D MaxSector rather than only MD_FAST_DISCARD or
MD_RECOVERY_RESHAPE, this can discard live user data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-22-yukuai@kernel.org?part=3D1
