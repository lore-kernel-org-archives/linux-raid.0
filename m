Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116063;
	b=Db3ekOrdBmwUUwaOYa/OLild/cXfvEIAH3nBSP6lbDG4GZAGQZawa3Labwbm0wDrRJtY
	 6Cjtrb/F0TJxTzJCCANZvRcdOqkHSkBdiRdNk+rmmRAJfK8M6N/+HmfYv2dy2GX8MkQe1
	 pm69MedqliADu+9d0DMH5WyjAy16eoxEIIYb+BGt66eLjF19g4gYFQBuhdb9diw00D+x1
	 toIJGyB96bqDZKlQxPM++eobUFLe05cQNsS8qR3W7jhD9HSft/v7I4WMjSxP00bz6+ZoB
	 5hfYf+jrQtu9PUkJ24MonQcQOkL2kQaETMwimqj7WcATQ0SSkmR+Qwx+G/CvkZ0CyJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ikkv0Wl3mH95Vv3I50eDNL/v7Cg724T6+PJBx9Y6+Js=;
	b=TAwJxvCHXZ/nbHEtqxSREI/6/TA0/5pu4cW/Xs3Vna7GIzOWJFfq2Q3mtemr/VIWJ3UP
	 x09VH/kw34WZ0vD8SrSjrC0KYLcatdTxz8GpN5xp2zA3TBz+pkNMj9C7VFf+Mnrlu8Onw
	 jSKjwtz+gjqaBIbUZATghAWGpdCK/9hkSsQaRDrdJEtcFs0fUmTor3sC5VvcXjuovZ+5p
	 VBttj2CC+sJ5fC6Rtjlwrh1bw+PaOmGWemLENIFXQXi4bjsjVlPKe/Gd53Ioei+h4nvOQ
	 V3iGxrn9JeNAz2pmq28l0IregE74qnpsPVBiIYFu44S2J4qQ50wiS3iwFdymGQk/f4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMA1DPQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C79606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 12:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMA1DPQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417021F000D9;
	Thu, 24 Dec 2026 12:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116063;
	bh=Ikkv0Wl3mH95Vv3I50eDNL/v7Cg724T6+PJBx9Y6+Js=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMA1DPQWNNsWE/wemeWgH4hF219MaffKbvAsChrcomQ4MAlUu+db6OU2rJJqxxFPD
	 vZST/gyw4skdglrMJQIHs4khnxLTgrw6dogsIKIM6jUL7KZsRHyEMWcqu/bg79+Qpq
	 LB+cDQY3tHwbcBDjtzgJHul2PNKyKj0W4HaT774aQIv4dS5sn+O0NWO2hgfCCepq/W
	 KrMgFcM9JacpKkx3lACUSk14DtVKtycDOO1KZfevBs95VIKcLVk53/j7dZ16eHGFK0
	 4f5UYMTIKPgbYlCAiMMzlDx8+NYC7gUsNwNpgW32js+295waQvGaNslM5FCxurZAQR
	 z9mmqPC730WkQ==
Message-ID: <sashiko-outbox-287322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: don't take a member as in sync when its own
 superblock says spare
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261224-md-spare-in-sync-1@snowrabbit.org>
References: <20261224-md-spare-in-sync-1@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 12:41:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] md: super_1_validate() reshape exemption marks unrecovered
  spares In_sync
- [Medium] md: reshape exemption in super_1_validate() keeps stale
  spares active
- [Low] md: super_1_validate() forces MD_DISK_ROLE_SPARE when own sb
  says Faulty
- [Low] md: signed int overflow in super_1_validate() raid_disks -
  delta_disks
--

commit 544498e1bba2df02589bc4a70ddeb8e41c7fa3fa
Author: Showta Ishizaki <zakinko@snowrabbit.org>

md: don't take a member as in sync when its own superblock says spare

When super_1_validate() consults the freshest superblock for a behind membe=
r,
this commit demotes the device to MD_DISK_ROLE_SPARE if its own superblock
has no active slot, except for slots added by an active reshape.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 73fe58cf261b8..245171ebc40a5 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -2233,6 +2233,21 @@ static int super_1_validate(struct mddev *mddev, s=
truct md_rdev *freshest, struc
>  		role =3D le16_to_cpu(freshest_sb->dev_roles[rdev->desc_nr]);
>  		pr_debug("md: %s: rdev[%pg]: role=3D%d(0x%x) according to freshest %pg=
\n",
>  			 mdname(mddev), rdev->bdev, role, role, freshest->bdev);
> +
> +		/*
> +		 * The other way around, the freshest superblock can give a slot
> +		 * to a device whose own superblock has none yet, because the
> +		 * update that gave it the slot did not reach it. Then nothing on
> +		 * this device says that it was never recovered, and we must not
> +		 * set In_sync. Leave it as a spare, so that it is recovered from
> +		 * the start. Slots that a reshape adds are fine, they hold no
> +		 * data when the reshape starts.
> +		 */
> +		if (role < MD_DISK_ROLE_MAX &&
> +		    le16_to_cpu(sb->dev_roles[rdev->desc_nr]) >=3D MD_DISK_ROLE_MAX &&
> +		    (mddev->reshape_position =3D=3D MaxSector ||
> +		     role < mddev->raid_disks - mddev->delta_disks))
> +			role =3D MD_DISK_ROLE_SPARE;

[Severity: Medium]
Can this reshape exemption still mark an unrecovered spare In_sync once a
growing reshape has passed sector 0?

Growing reshapes (delta_disks > 0) start at reshape_position =3D=3D 0, so o=
nce
reshape_position > 0, stripes below it already hold data for the added slot=
s.

Because super_1_validate() skips the ev1 + 1 < mddev->events check when a
device's own superblock says MD_DISK_ROLE_SPARE, a stale spare whose desc_nr
was reused by bind_rdev_to_array() for a reshape-added disk adopts the acti=
ve
role, lacks MD_FEATURE_RECOVERY_OFFSET, and is marked In_sync.

That serves stale data and corrupts parity or mirrors.  Checking
mddev->reshape_position !=3D 0 || ev1 + 1 < mddev->events avoids this.

[Severity: Medium]
Does keeping a stale reshape-added spare active even at reshape_position =
=3D=3D 0
break data-offset-shifting reshapes?

super_1_sync() only writes MD_FEATURE_RESHAPE_ACTIVE and
MD_FEATURE_NEW_OFFSET once reshape_position !=3D MaxSector.  If power is lo=
st
during the initial md_update_sb() before the write reaches the added disk,
super_1_load() leaves rdev->new_data_offset equal to rdev->data_offset.

With raid_disk >=3D 0, raid10_run() and raid5_run() include the stale disk =
when
computing min_offset_diff, collapsing it to 0 and aborting assembly (-EIO in
raid10_run(), -EINVAL in raid5_run()).  Demoting it to spare instead lets t=
he
array assemble degraded and recover the spare afterward.

Removing the reshape exemption also avoids a mid-reshape case where a spare
assigned via slot_store() after reshape_position > 0 misses the superblock
write and is marked In_sync with unrecovered data and a wrong new_data_offs=
et.

[Severity: Low]
Should this preserve the device's own role instead of forcing
MD_DISK_ROLE_SPARE?

The >=3D MD_DISK_ROLE_MAX test also matches MD_DISK_ROLE_FAULTY and
MD_DISK_ROLE_JOURNAL.  Because super_1_validate() clears Faulty on entry, a
device whose own superblock records MD_DISK_ROLE_FAULTY would have Faulty
cleared and be promoted to an active spare instead of staying faulty.

[Severity: Low]
Could mddev->raid_disks - mddev->delta_disks overflow signed 32-bit int
arithmetic?

super_1_load() only rejects raid_disks =3D=3D 0 and leaves raid_disks and
delta_disks unbounded when reshape_position !=3D MaxSector.  A crafted or
corrupted superblock (e.g. raid_disks =3D 2, delta_disks =3D INT_MIN) trigg=
ers
a signed integer overflow under CONFIG_UBSAN_SIGNED_WRAP.

Widening the subtraction to s64 or bounding both in super_1_load() avoids i=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-md-spare-i=
n-sync-1@snowrabbit.org?part=3D1
