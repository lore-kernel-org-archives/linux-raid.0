Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417013;
	b=UdknaHzg9bJk3hoMisYUEHhJEVTdcRsivkuk1SNcx701Q01MkAHhBgvC2Buhxd6UCIEz
	 qxebUwzP1SiTyWS4tbC4yFmHDS5dgEuoTLnIsOSQc1tfrMN0Lz6LMHsF2sOGwRFIXHwQA
	 jxHiTvzNi6EFR5AjlJPtBkmXcRaZodZV6krvfxDJmLb5r5ErEzOXroI8/79DFJpw5yOAV
	 d+VvtXSZ36v8u3cFEk3KR4oK/jnu/T1Hws7H1g2qOiZqVFAVHxahQbtqw76us+RgpbPoW
	 638bPQr1Y30FR+w6wFIxJIVMQCOIT64j0NL2pmvEYIb8/0oVQunKb55AgO26++pi1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZdzNWYZMG8THox45x+5j4fU2rzptR+/ktlMfAo46axQ=;
	b=D+7ajQDI86+Wh6FGY/F5oR4IarbbRDqEVDoOEAZqJQoHNct9H8ohQ4FzXYN0CdEfDKJC
	 jzrvMANPXGi2cTZ6XBZf29Wa2UY2GXpCN5APkKXjRFHNQqhnAY3Z329NYPBDVYrxZHmHb
	 p2hTJXH7Rk4egArM6NiRJqY+Ssnjhpd2cw3zBMs/ZGXfdzUR1OFNdmINNgHnZqc5DlCq9
	 aj4TVOG0azRn28VrY4NxlArZgl8VUJONRVv6Ek9HGQSTG5ppgUtHsve0525DzPSEem1vk
	 pBtSc2PJXRy2lldb9MZ+0sOaUp6Cl5mqLadgnGIqiZYrJQQKYaRFnuhnHEqYfVBt9Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWBSakTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7948C606A31F;
	Wed, 16 Dec 2026 10:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWBSakTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B0C1F01567;
	Wed, 16 Dec 2026 10:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417013;
	bh=ZdzNWYZMG8THox45x+5j4fU2rzptR+/ktlMfAo46axQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FWBSakTPzH3k7CEzH8XhOS5ZFqVRIdGNG31RU7qZUB5sZx9OsGYscbuirKqxGDY/H
	 yQOeL8ePSlinUjZG1NSlvkE2du2BQEwyfS4wDWhV4XcIoNLK91gOCrm/cGZXkWUQuH
	 TsOJ+g0CPnmf3GmY7NQULSE8Sy0snyF6mP6LTMylc0VdsvnlLvu1nGgzPM5IbMnQSg
	 OxbWHO4FqGEKA6nW0h7L3c/mRdBJPFrobwVwXFL9faZtg2JkvZykoFiP9c5lv2wnoT
	 Ci1G1TbvuKMffMrsphOWZAA7lYnaCji2PwirUJVuLoDpKKsP92Fq0FvahbjQvol8Nd
	 tyXXeidN78icQ==
Message-ID: <sashiko-outbox-272750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2 19/19] md/raid5: clear bio status after waiting
 for reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, "Sasha
 Levin" <sashal@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>, dm-devel@lists.linux.dev
In-Reply-To: <a8fcff6907df56623d2dafaf3943226e171136a7.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
 <a8fcff6907df56623d2dafaf3943226e171136a7.1797408897.git.yunye.zhao@linux.alibaba.com>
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
Date: Wed, 16 Dec 2026 10:30:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] md/raid5: clearing front_bio->bi_status drops chained bio
  errors
- [High] md: md_submit_flush_data() fails PREFLUSH writes on
  STRIPE_WAIT_RESHAPE
- [High] md/raid5: CPU busy-loop in md_handle_request() on interrupted
  reshape
- [Medium] md/raid5: chunk_aligned_read() split leaks bio on
  STRIPE_WAIT_RESHAPE
- [Low] md/raid5: data race on clone bi->bi_status in
  make_stripe_request()
--

commit 336a30d4fe6f724971d3f35f091b9c24ad1c2c9c
Author: Yunye Zhao <yunye.zhao@linux.alibaba.com>

md/raid5: clear bio status after waiting for reshape

This commit saves the incoming bio in front_bio before md_account_bio()
and resets front_bio->bi_status to BLK_STS_OK after wait_for_completion()
in the STRIPE_WAIT_RESHAPE path of raid5_make_request().

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index 1bf829fd57091..5a91b5c93e829 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c

[ ... ]

> @@ -6252,6 +6253,7 @@ static bool raid5_make_request(struct mddev *mddev,=
 struct bio * bi)
>  			md_write_end(mddev);
>  		return true;
>  	}
> +	front_bio =3D bi;
>  	md_account_bio(mddev, &bi);
> =20
>  	/*

[Severity: Medium]
Can front_bio point to a split bio from chunk_aligned_read() instead of
the original bio, leaking the split bio on STRIPE_WAIT_RESHAPE?

In raid5_start_reshape(), mddev_resume() runs before
mddev->reshape_position is updated while MD_RECOVERY_RUNNING is still
clear.  A multi-chunk READ can pass the mddev->reshape_position =3D=3D
MaxSector check, get split by chunk_aligned_read(), and then hit
STRIPE_WAIT_RESHAPE:

CPU0                              CPU1
raid5_start_reshape()
  mddev_resume(mddev)
                                  md_handle_request(mddev, orig_bio)
                                    raid5_make_request(mddev, orig_bio)
                                      chunk_aligned_read()
                                        split =3D bio_split(orig_bio, ...)
                                        bio_chain(split, orig_bio)
                                        submit_bio_noacct(orig_bio)
                                        return split  /* fallback */
  mddev->reshape_position =3D ...
                                      make_stripe_request(..., split)
                                        return STRIPE_WAIT_RESHAPE
                                      return false  <-- split leaked

Returning false drops split without completing or freeing it, while
md_handle_request() retries orig_bio even though chunk_aligned_read()
already queued orig_bio on current->bio_list.  The retry clears
orig_bio->bi_next, corrupting current->bio_list, double-submits orig_bio,
and lets the two completions drop orig_bio->__bi_remaining to 0 with
BLK_STS_OK even though the first chunk in split was never read.

> @@ -6314,6 +6316,7 @@ static bool raid5_make_request(struct mddev *mddev,=
 struct bio * bi)
>  		bio_endio(bi);
> =20
>  		wait_for_completion(&done);
> +		front_bio->bi_status =3D BLK_STS_OK;
>  		return false;
>  	}

[Severity: High]
Can unconditionally clearing front_bio->bi_status wipe real I/O errors
from an earlier split child bio?

When md_submit_bio() splits an oversized bio via bio_split_to_limits(),
__bio_split_to_limits() chains split onto the remainder bio and submits
split first.  When the queued remainder enters raid5_make_request(),
front_bio is that chained parent bio.

If split fails (for example synchronously on a REQ_RAHEAD stripe-cache
miss in make_stripe_request()), __bio_chain_endio() records BLK_STS_IOERR
in parent->bi_status.  Overwriting front_bio->bi_status with BLK_STS_OK
wipes that error, so once the remainder retries and succeeds, the parent
bio completes with BLK_STS_OK.  That silently drops write errors and lets
read endio handlers such as __read_end_io() and iomap_read_end_io() mark
split's unread folios uptodate via bio_for_each_folio_all().

There is also a concurrent race where BLK_STS_RESOURCE transiently blocks
error propagation from an in-flight split child:

CPU0                              CPU1
raid5_make_request()
  make_stripe_request()
    bi->bi_status =3D BLK_STS_RESOURCE
  bio_endio(bi)
    md_end_clone_io()
      orig_bio->bi_status =3D BLK_STS_RESOURCE
                                  __bio_chain_endio(split)
                                    /* parent->bi_status !=3D 0 */
                                    /* drops BLK_STS_IOERR */
  front_bio->bi_status =3D BLK_STS_OK  <-- error lost

In addition, writing front_bio->bi_status here and in md_end_clone_io()
without locking races with __bio_chain_endio() reading and writing
parent->bi_status.  Neither md_handle_request() nor dm-raid
DM_MAPIO_REQUEUE checks orig_bio->bi_status for BLK_STS_RESOURCE, so
skipping status propagation in md_end_clone_io() when reshape_completion
is non-NULL (and removing the unused BLK_STS_RESOURCE store in
make_stripe_request()) avoids polluting orig_bio->bi_status.

[Severity: High]
Will returning false on STRIPE_WAIT_RESHAPE cause md_submit_flush_data()
to fail native MD REQ_PREFLUSH writes with EIO?

On a native MD RAID-4/5/6 array without a journal or PPL, a write bio
with REQ_PREFLUSH and data goes through md_flush_request() into
md_submit_flush_data(), which clears REQ_PREFLUSH and calls
mddev->pers->make_request() directly without a retry loop:

drivers/md/md.c:md_submit_flush_data() {
    ...
		if (WARN_ON_ONCE(!mddev->pers->make_request(mddev, bio)))
			bio_io_error(bio);;
    ...
}

Because make_stripe_request() returns STRIPE_WAIT_RESHAPE for all native
MD arrays (!mddev_is_dm(mddev)) whenever reshape_interrupted(mddev) is
true, raid5_make_request() returns false here, triggering WARN_ON_ONCE
and failing valid flush-data writes (such as filesystem journal commits)
with EIO.

[Severity: High]
Does returning false on STRIPE_WAIT_RESHAPE without checking
is_md_suspended() cause a tight CPU busy-loop on native MD arrays?

When reshape is frozen on a live native MD array (for example via
sync_action), MD_RECOVERY_FROZEN makes reshape_interrupted(mddev) true
while is_suspended(mddev, bio) remains false.  Any bio hitting
LOC_INSIDE_RESHAPE or an R5_Overlap collision takes STRIPE_WAIT_RESHAPE
instead of sleeping in wait_woken().

If no earlier stripes were attached to the clone bio, bio_endio(bi)
completes done inline so wait_for_completion(&done) returns immediately.
md_handle_request() then jumps back to check_suspended and re-enters
raid5_make_request() without sleeping or calling cond_resched(), spinning
at 100% CPU while repeatedly taking conf->device_lock in
get_reshape_loc().  When earlier stripes were already attached, it
re-submits those stripes in an infinite loop.  Native MD should only
return STRIPE_WAIT_RESHAPE when is_md_suspended(mddev) is true.

[Severity: Low]
Is there a data race on the clone bio's bi_status in
make_stripe_request()?

For a multi-stripe bio, once an earlier stripe is attached to the clone
bio and released, it can fail asynchronously on another CPU while
make_stripe_request() processes a later stripe:

CPU0                              CPU1
make_stripe_request()             handle_failed_stripe()
  bi->bi_status =3D BLK_STS_RESOURCE  bio_io_error(bi)
                                      bi->bi_status =3D BLK_STS_IOERR

Both CPUs perform unsynchronized plain writes of different values to the
same bi->bi_status field, triggering KCSAN data-race reports.  Removing
the unused BLK_STS_RESOURCE assignment in make_stripe_request()
eliminates the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797408897.gi=
t.yunye.zhao@linux.alibaba.com?part=3D19
