Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179717;
	b=gztxu0/Rm70UfnteHYYYFalIp5Wg/yZpjqEJm9VZgkjt4Di0UfqDx41vfpFqNJKisAXo
	 p6c0yhp2raV91Ggc5KH+MYvGcENFNJdCc6PspqG/yAye2gQtr0cNQ/GhBIIaOTu0V2eAT
	 b12HVtNe+EKMwKs2YYSnfBH1Ypx5P5AwzhoyCujmL7AVobIC3KIxvPr3+Phoa1aQQrqha
	 TJ98DTZIH141uVeAIdEK91WvnQeWHvrY3jRh4LwezXd5CIzFuz1ZtoPkFi8OFVpAQNw+0
	 DFns/rits/WElozaoUCc93KZTDA+LTViek+jR9T4yR5QbsIqAnnMb4iEJpVlbgVWD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ssy6VSKCxuqLnFJe3coCB3Ww9vet6Z3L+q9aNVpQo+s=;
	b=VfQwE6T95GtLj2U+GUEf4XOaPds/DY8RRLRt6L0FioJg6aHDF6yxxzs9w9OfUQ935aY5
	 uuTDOBOdwe3r0QPvfszWGqFqpiyWbXAGa65cDNPqoLiefePyV7w/xHBCueLK85baDNcBB
	 ZrOO4yNYss/0EJl2dnSgWRemNcnYs0QhsffZeebeRTSOjdQB8g0Xj9Nu4gm5uU4jJnZIw
	 TRvzsuJ27POx+mdY/GWPHB4eReq4aYZ3gvmCINBq37eTnvcbjbwPxNXzEYTufBX7d2Q0u
	 i4HDy2NCE1BF1xw4Psw/ZPsIYBQamJw55s5QrzIRJocvRZ6ErUsYqCRr4YaUy6tBINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATRlBaOL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B133606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATRlBaOL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DCF1F00936;
	Sun, 13 Dec 2026 16:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179717;
	bh=ssy6VSKCxuqLnFJe3coCB3Ww9vet6Z3L+q9aNVpQo+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ATRlBaOLrjhLLIveT5QyrHfiMCz44fLvRX8gLSGXETiOIPU+Wr8dwedWjygZJUlLx
	 ac0tPzt6i+1O7lnnugh3NttyZ/2MIvq6ys5S69CuFsXk1arW/6gNlrV4xHTzOdvSmO
	 H+ODFTQMEh7mMbuUSdk1zI5V2lSV72hr3QlMtDNdCBnP/kUM0gdqjqAXk8xvCogWuy
	 XtQ8z32cnKfl+8Qwg7BO7W5BBEYXFvpYwTQJJcnOGD4get1VGHuamKJX5TaZhHQ75P
	 NPvmlQ6HTD0uozE1lUXC3XGzeV/kZ5P0NdN886g2XCsDEShTW45dymUpg546HTEp89
	 9e6KkKWhw1E0Q==
Message-ID: <sashiko-outbox-266967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded
 array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykola Marzhan" <mykola@meshstor.io>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261213161404.488349-1-mykola@meshstor.io>
References: <20261213161404.488349-1-mykola@meshstor.io>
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
Date: Sun, 13 Dec 2026 16:35:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md/md-bitmap: NEEDED_MASK stays stuck after RAID10 recovery
  or RAID1 shrink
- [Medium] md/md-bitmap: Bitmap_sync re-add demoted to full rebuild on
  degraded arrays
- [Low] md/md-bitmap: missing Fixes tag for 6a07997fc34a in
  bitmap_load() fix
--

commit cf125cc7bc2947faef8a71dc5cbf03dff10c6db4
Author: Mykola Marzhan <mykola@meshstor.io>

> md/md-bitmap: keep dirty bits when starting a degraded array
>
> If a raid1 or raid10 array with a bitmap loses power during writes
> and is then started with one device of each mirror, the devices
> re-added later can be marked in sync although they differ.
>
> While the array is complete, events_cleared catches up with events
> within seconds of writing. After the power loss the array starts with
> one copy of the data, so there is nothing to resync and resync_offset
> is MaxSector. bitmap_load() then drops all dirty bits: on a degraded
> array it keeps them only if events_cleared differs from events, and
> otherwise drops those below resync_offset. The re-add skips the
> regions that were being written.
>
> raid1 has always set MaxSector in this case; raid10 only since
> commit 7cc75c4252e8 ("md/raid10: avoid resync when there is no room
> for redundancy").
>
> Remove the events_cleared check. It was added for a new or out-of-date
> bitmap, whose bits are all set; these bits now stay set until the
> array is complete. The missing devices need a full recovery anyway.
> The cost: if the array crashes before then, the mirrors that still
> have two copies are resynced in full.
>
> Fixes: 7cc75c4252e8 ("md/raid10: avoid resync when there is no room for r=
edundancy")
> Signed-off-by: Mykola Marzhan <mykola@meshstor.io>

[Severity: Low]
The events_cleared =3D=3D mddev->events check in bitmap_load() was introduc=
ed
by 6a07997fc34a ("[PATCH] md: improve handling of bitmap initialisation.").
Citing only 7cc75c4252e8 ("md/raid10: avoid resync when there is no room
for redundancy") prevents stable backporting to trees without that change.

Should this also include:

  Fixes: 6a07997fc34a ("[PATCH] md: improve handling of bitmap initialisati=
on.")

> diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
> index 4ba934de186cc..79c903cc2a943 100644
> --- a/drivers/md/md-bitmap.c
> +++ b/drivers/md/md-bitmap.c
> @@ -2237,8 +2237,7 @@ static int bitmap_load(struct mddev *mddev)
>  	}
>  	bitmap_close_sync(mddev);
> =20
> -	if (mddev->degraded =3D=3D 0
> -	    || bitmap->events_cleared =3D=3D mddev->events)
> +	if (mddev->degraded =3D=3D 0)
>  		/* no need to keep dirty bits to optimise a
>  		 * re-add of a missing device */
>  		start =3D mddev->resync_offset;

[Severity: Medium]
Can NEEDED_MASK stay stuck permanently after a degraded array becomes
complete?

When a clean degraded array loads a new or BITMAP_STALE bitmap, passing
start =3D 0 to md_bitmap_init_from_disk() sets NEEDED_MASK on every chunk.
Only __bitmap_start_sync() with degraded =3D=3D false clears NEEDED_MASK, a=
nd
bitmap_daemon_work() cannot clear counters while NEEDED_MASK is set.

On a degraded raid10 (e.g., 4-disk n2 missing one disk), recovery in
raid10_sync_request() only calls md_bitmap_start_sync() for virtual chunks
on the recovering disk via raid10_find_virt().  Once mddev->degraded hits
0, resync_offset is already MaxSector, so healthy-mirror chunks stay stuck.

Shrinking a degraded raid1 via raid1_reshape() similarly drops
mddev->degraded to 0 with no sync, leaving NEEDED_MASK set on all chunks.
Those stuck bits pin bitmap counter pages in memory and force unnecessary
full resyncs or rebuilds later.

[Severity: Medium]
Does removing the events_cleared check also demote incremental Bitmap_sync
re-adds on degraded multi-redundant arrays to full rebuilds?

When a clean degraded raid6 or 3-disk raid1 loads a new or stale bitmap,
every chunk now keeps NEEDED_MASK instead of clearing in
bitmap_daemon_work().  If a second surviving disk briefly drops and is
re-added with Bitmap_sync, md_bitmap_start_sync() defeats the skip path.

Because the first disk is still missing, still_degraded stays true during
that recovery, so __bitmap_start_sync() cannot clear NEEDED_MASK.  Repeated
transient disconnects then continue to trigger 100% full-array rebuilds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161404.4883=
49-1-mykola@meshstor.io?part=3D1
