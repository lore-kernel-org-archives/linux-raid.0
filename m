Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893925;
	b=Q054YIMGjNoiDnI6Nl1C7duzS/feOcCYpepGrPBeL4ikcak15QZtaVn7U7AVEfnECVet
	 xIrbF+54+utk/8Xfz9c60waf8uDr4XtF4yOXYKH96nBQzuO/f+v/+OYJVd2ogayNPlH1E
	 4E1jwWxRIYBtiKmghz975dpYR/tcrDMp5g8IKPf7a/E1ltJBWYAt6W+aCNesjWycQrvVg
	 9nvMSOKgaVgRpUqjH7ERLuCcOtQXYxH3M1sisSs5g9szJziL7UG07Xob3XHdBB0LX/rpf
	 wIkpgv35HiClvBQuIwpHxpG/7RAsud/N83+x5Ve5n2IAfnTTXZluKgEeCDoxAJ+r6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DbSSNeyIDogxdqQEwf589BbebXuPebDD0qgRdBw9Rvc=;
	b=1aP+TejifWt+WfbW05OFBwkuSBZDPHbdehAk/gerd+41EDDP8yslK6PDg3hTOB/z7Cjn
	 YJhA/+xNPpGsPphJRvubtZRkVaQDsq7t1+aWkukGK7Hq0bUaQ2HEryir+5KufZ5y82b/z
	 iOU39SyouE27DNH1ft3ylqmcEjVuChoVe5NgmbFMI8kexJIuLK+nipXceB7R2ilNwMYz3
	 tAtJu96ak6GgdcwdWaPwOnbcFr8CRK8kuHOgzq1f9b3YUjDAI0cEq1IkXyVJi0CzxweSc
	 gXwIP4psNJE04WzuDCB78b2OcnGer9ZN4Z7cQx7hcIx5G+aR9jj5D9ZulYrVl9HY5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMsaunc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82826606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 09:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMsaunc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097E11F0092B;
	Thu, 10 Dec 2026 09:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893925;
	bh=DbSSNeyIDogxdqQEwf589BbebXuPebDD0qgRdBw9Rvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SMsaunc8b4hL7osOuvd7Facf3U+SEZNlIFE+heQdNC66fb+Mq+7B6Rr2SMybE4Z1L
	 XDxMPjLNOVr1scl5iPc60iVvFcQOy4rsq1utdUCFhjL/dEEIMedhU/6EAnT2HYop1L
	 Ds9Z0RJ/zaWE/k4whqGbLs2meyurC4SfNlQ71HGTml2ZwLA8puWvrP8Ve3sZJpO+Fy
	 Ru5n1nEPoibtLrbjx/r7SX8Jq+3YpUwTseBbrX0dhYlwIOeNF0lukolvt3DEw1QJT3
	 O1DrWeNpHi8ObUGZDjHxLC537nYyI/BOeQhQjiuzgvN2tHmmGmY3pb7b+dBWiRo5le
	 VMcupH0GNEOeQ==
Message-ID: <sashiko-outbox-260638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid1: use core discard handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yu Kuai" <yukuai@kernel.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261210085356.413116-21-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
 <20261210085356.413116-21-yukuai@kernel.org>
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
Date: Thu, 10 Dec 2026 09:12:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/raid1: build failure due to missing MD_FAST_DISCARD and
  map_sector
- [High] md/raid1: mddev_is_clustered() is always false in raid1_run()
- [High] md/raid1: core discard bypasses RAID1 barriers, freeze_array(),
  and serialize
- [Medium] md/raid1: MD_FAST_DISCARD not cleared on takeover, stop, or
  run failure
- [Medium] md/raid1: MD_FAST_DISCARD bypasses MD_SERIALIZE_POLICY
  serialization
--

commit f9a149926a4998c2e9f0ee5b8b99519d0e96138a
Author: Yu Kuai <yukuai@fygo.io>

md/raid1: use core discard handling

This commit enables MD_FAST_DISCARD for non-clustered RAID1 arrays in
raid1_run() and adds a linear raid1_map_sector() callback so the MD core
can submit discard requests directly to active mirror members.

> diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
> index 894efb50c6d58..90fd45b60e1b6 100644
> --- a/drivers/md/raid1.c
> +++ b/drivers/md/raid1.c
> @@ -3225,6 +3225,8 @@ static int raid1_run(struct mddev *mddev)
>  	rcu_assign_pointer(conf->thread, NULL);
>  	mddev->private =3D conf;
>  	set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
> +	assign_bit(MD_FAST_DISCARD, &mddev->flags,
> +		   !mddev_is_clustered(mddev));

[Severity: High]
Can mddev_is_clustered(mddev) ever be true during raid1_run()?

In md_run(), pers->run(mddev) runs before md_bitmap_create(mddev), which
is where md_bitmap_read_sb() sets mddev->bitmap_info.nodes and calls
md_setup_cluster() -> join() to assign mddev->cluster_info.
!mddev_is_clustered(mddev) therefore always evaluates to true here,
enabling MD_FAST_DISCARD on clustered RAID1 arrays; dynamic clustered
bitmap attach or detach in update_array_info() and location_store() also
leaves the flag stale.

Once core fast-discard dispatch is active, discards on clustered RAID1
arrays will bypass raid1_write_request() and its
cluster_ops->area_resyncing() wait, racing with remote-node resync and
causing mirror divergence or data corruption.

[Severity: High]
Does routing RAID1 discards directly through the MD core bypass RAID1's
private synchronization in struct r1conf?

raid1_sync_request() uses raise_barrier() rather than mddev_suspend(), and
relies on raid1_write_request() calling wait_barrier() to track active I/O
in conf->nr_pending[].  A core discard neither increments conf->nr_pending[]
nor waits on conf->barrier[]:

CPU0 (raid1_sync_request)         CPU1 (core discard)
raise_barrier(conf, sector)
read old data from mirror 0
                                  map_sector() -> submit discard
                                    unmap mirror 0 and mirror 1
write old data to mirror 1        <-- mirror divergence

freeze_array() likewise drains only conf->nr_pending[], leaving core
discards invisible to handle_read_error() / fix_read_error(), replacement
promotion in raid1_remove_disk(), raid1_reshape(), and raid1_quiesce().

Direct core discards also bypass WriteErrorSeen bad-block avoidance and
raid1_add_bio_to_plug() bitmap-before-data ordering in
raid1_write_request().

[Severity: Medium]
Is MD_FAST_DISCARD cleared on personality takeover, stop, or run failure?

raid1_free() and the md_integrity_register() error path in raid1_run()
leave MD_FAST_DISCARD set, and UNSUPPORTED_MDDEV_FLAGS in
drivers/md/raid0.c and drivers/md/raid5.c does not include it.  After a
live takeover from RAID1 to RAID0 or RAID5, MD_FAST_DISCARD remains set
on an array whose personality does not implement map_sector, which can
cause a NULL pointer dereference or misrouted discards in core discard
dispatch.

[Severity: Medium]
What keeps discards serialized with overlapping writes when
MD_SERIALIZE_POLICY is enabled?

Previously, discard bios went through raid1_write_request() and called
wait_for_serialization(), releasing the range in raid1_end_write_request().
Setting MD_FAST_DISCARD here ignores MD_SERIALIZE_POLICY, and
serialize_policy_store() in drivers/md/md.c enables MD_SERIALIZE_POLICY at
runtime without clearing MD_FAST_DISCARD.  Overlapping writes and discards
can then execute in different orders across mirrors, causing silent mirror
divergence.

[ ... ]

> @@ -3418,6 +3426,7 @@ static struct md_personality raid1_personality =3D
>  	},
> =20
>  	.make_request	=3D raid1_make_request,
> +	.map_sector	=3D raid1_map_sector,

[Severity: High]
Does this build without a missing prerequisite MD core patch?

Neither MD_FAST_DISCARD in enum mddev_flags nor map_sector in struct
md_personality exists in drivers/md/md.h, and md_handle_request() in
drivers/md/md.c still dispatches all requests through ->make_request().
Building with CONFIG_MD_RAID1 enabled fails to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085356.4131=
16-21-yukuai@kernel.org?part=3D1
