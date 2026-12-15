Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329414;
	b=rkF6Y+I+47GMqCccMKlF65Sd70b2HMEfbpMJj+xKe1FatIOHJpMp8VgqzK+S069068bH
	 1L1YCclwcEiZVLV3Hg9BQ4eICG6AnQhE2fm+QeImal91KyGALaIHl1MPcUDnwswGi1cuK
	 saPwg86ZQtZbfmB1oUOr8kSnXq0PfLKKCsTC7p2ctF7Wtx0wyOs9xXjiXn841Z4IemVol
	 fcscpxGlLEKNVjikH1ZT55dGpwlrMDFyl+/JuzNivgBuUhVmrwGAcsRPHH4u8/V4xZ1L3
	 o9y//9xOEQRJK4XcZ1/fJHzkvQvUv0k9YS6n5E5DeQ3PuT1c35/fL+XleXeyAIxb++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=taTwUXeO3TdohknxnLAP1rY3P+oJL81gakTsi6NiK+8=;
	b=smwXC1V6N/d+M9jIi+KhcToGEZhj8Kx4HN+pYJCifbSbnVSxtYa3VTXxDxG2hBMw5dq4
	 mDQq6g2EJZmctgjR2H7NimVvggFdrbhmYcWDItZgxbfQwrixXvcs6Qk/M94DnoqKG6MQE
	 d3kaiBHMCL/Suf3hGbybrSUWz4SubBevi6Ip4fqEgW0cFCQ+nu+qYulvdd+C3mSsbh9r6
	 cy9FqrGUJezWSkKYOaQ+ucpYd8xYI2NH432J6YDLBVSWBmJzCfeLvWNSzzyqLBD+jBSf5
	 Es0ks1BORy49/3L7Mg+yAUenBl1jn24CSsu7CP11qBfci+eH0hlS5QssQaAAgYCmO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AomH5F0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD92606A31D;
	Tue, 15 Dec 2026 10:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AomH5F0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A8F1F00936;
	Tue, 15 Dec 2026 10:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329414;
	bh=taTwUXeO3TdohknxnLAP1rY3P+oJL81gakTsi6NiK+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AomH5F0d15aXixUmBcoi+w9Ev209qcLnzfC10xdu/fAS28KA7BrQXNUO1Yv+iEZqr
	 Doc30I+zDU/I9WOyJ9aSK6911f4JCHtOvY65wSjm7JcPZUYC47IhBTUGYyT+dNo6Vr
	 npAY+XqWFMeyjOpJmNm0lFDDeGYSBFAd9fCKN6Zz7fBMvIA/njKjTdTmosO1asuCum
	 lUDtG3mTbhuopPoBlEGIMSqFvNkx7wLwJGkFO2D0kBFDS6GlYrs0UquC5YYzquWx0j
	 8CqxZ11h1vZxYkQa3To2Y20eUHO9ArAtP5W0f+Jm011vmy6gx4bWmcMISc1Gn7Qnui
	 7gEe0eouwWBeQ==
Message-ID: <sashiko-outbox-270362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 17/17] md/raid5: clear bio status after waiting
 for reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-18-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-12-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-16-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-17-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-18-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:10:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] md/raid5: unconditional front_bio->bi_status clear drops
  chained bio errors
- [High] md: md_submit_flush_data() fails PREFLUSH writes on
  STRIPE_WAIT_RESHAPE
- [High] md/raid5: CPU busy-loop in md_handle_request() on interrupted
  reshape
- [Medium] md/raid5: chunk_aligned_read() split leaks bio on
  STRIPE_WAIT_RESHAPE
--

commit b30ad9ada15a336cf13574c51a845e00a488ff3a
Author: Yunye Zhao <yunye.zhao@linux.alibaba.com>

md/raid5: clear bio status after waiting for reshape

This patch saves the incoming bio in front_bio before md_account_bio()
and resets front_bio->bi_status to BLK_STS_OK after waiting for
completion in the STRIPE_WAIT_RESHAPE path of raid5_make_request().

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

[Severity: Medium]
Can front_bio be a split bio from chunk_aligned_read() rather than the
original bio, leaking the split bio and double-submitting the remainder
on STRIPE_WAIT_RESHAPE?

raid5_make_request() checks mddev->reshape_position =3D=3D MaxSector before
calling chunk_aligned_read().  During raid5_start_reshape(),
mddev_resume() runs before mddev->reshape_position is updated (leaving
MD_RECOVERY_RUNNING clear):

CPU0 (reshape)                    CPU1 (multi-chunk READ)
raid5_start_reshape()
  mddev_suspend()
  mddev_resume()
                                  md_handle_request(orig_bio)
                                    raid5_make_request(orig_bio)
                                      chunk_aligned_read()
                                        split =3D bio_split(orig_bio, ...)
                                        bio_chain(split, orig_bio)
                                        submit_bio_noacct(orig_bio)
                                        return split
                                      front_bio =3D split
  mddev->reshape_position =3D ...
                                      make_stripe_request(split)
                                        -> STRIPE_WAIT_RESHAPE
                                      return false  <-- split leaked
                                    goto check_suspended
                                      -> resubmits orig_bio

When raid5_read_one_chunk() falls back and returns split, returning
false leaks split from conf->bio_split and causes md_handle_request() to
resubmit the already-submitted orig_bio, risking bio corruption or
use-after-free.

Both completions of orig_bio then drop orig_bio->__bi_remaining to zero
and finish the read with BLK_STS_OK even though the first chunk in split
was never read.

[ ... ]

> @@ -6314,6 +6316,7 @@ static bool raid5_make_request(struct mddev *mddev,=
 struct bio * bi)
>  		bio_endio(bi);
> =20
>  		wait_for_completion(&done);
> +		front_bio->bi_status =3D BLK_STS_OK;
>  		return false;
>  	}

[Severity: High]
Can unconditionally clearing front_bio->bi_status drop real I/O errors
recorded on a chained parent bio?

md_submit_bio() splits oversized bios via bio_split_to_limits(), which
chains the front split onto the remainder bio with bio_chain(split, bio)
before the remainder enters raid5_make_request() as front_bio.

If an earlier split fails with BLK_STS_IOERR, __bio_chain_endio()
records it on front_bio->bi_status, and this patch overwrites it with
BLK_STS_OK.  When the retried remainder succeeds, failed writes are
silently lost and mpage_read_end_io() marks unread folios uptodate.

There is also an unsynchronized data race on front_bio->bi_status when a
chained child fails concurrently after md_end_clone_io() propagates
BLK_STS_RESOURCE:

CPU0 (raid5_make_request)         CPU1 (failed split child)
md_end_clone_io()
  orig_bio->bi_status =3D
    BLK_STS_RESOURCE
  complete(&done)
                                  __bio_chain_endio()
                                    if (bio->bi_status &&
                                        !parent->bi_status)  <-- skipped
                                      parent->bi_status =3D BLK_STS_IOERR
front_bio->bi_status =3D BLK_STS_OK  <-- error lost

Neither md_handle_request() nor dm-raid reads BLK_STS_RESOURCE from
orig_bio->bi_status, so skipping status propagation in md_end_clone_io()
when reshape_completion is non-NULL would avoid polluting
orig_bio->bi_status in the first place.

[Severity: High]
Can returning false on STRIPE_WAIT_RESHAPE cause md_submit_flush_data()
to trigger WARN_ON_ONCE and fail valid REQ_PREFLUSH writes with -EIO?

On native MD RAID-4/5/6 without a journal or PPL, a write bio carrying
REQ_PREFLUSH and data is queued via md_flush_request().  Once the disk
flushes finish, md_submit_flush_data() invokes make_request() directly
without retrying:

drivers/md/md.c:md_submit_flush_data() {
	...
	if (WARN_ON_ONCE(!mddev->pers->make_request(mddev, bio)))
		bio_io_error(bio);;
}

Because make_stripe_request() returns STRIPE_WAIT_RESHAPE whenever
reshape_interrupted(mddev) is true on native MD (!mddev_is_dm(mddev)),
raid5_make_request() returns false here and fails valid flush-data
writes (such as journal commits) with -EIO instead of retrying.

[Severity: High]
Can returning false on STRIPE_WAIT_RESHAPE trigger a 100% CPU busy-loop
in md_handle_request() when a native MD reshape is frozen?

Freezing a reshape (echo frozen > sync_action) makes
reshape_interrupted(mddev) true without suspending the array.  Any bio
hitting LOC_INSIDE_RESHAPE or R5_Overlap then returns
STRIPE_WAIT_RESHAPE without checking is_md_suspended(mddev).

When no earlier stripes were attached, bio_endio(bi) completes &done
synchronously so wait_for_completion(&done) never sleeps.  Because
is_suspended(mddev, bio) is false, md_handle_request() loops directly
back to check_suspended without sleeping or calling cond_resched():

drivers/md/md.c:md_handle_request() {
	...
	if (!mddev->pers->make_request(mddev, bio)) {
		percpu_ref_put(&mddev->active_io);
		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend)
			return false;
		goto check_suspended;
	}
}

This spins at 100% CPU (risking soft lockups) while hammering
conf->device_lock in get_reshape_loc() and starving unrelated I/O;
multi-stripe bios with earlier stripes attached also resubmit from
scratch.

Native MD should only return STRIPE_WAIT_RESHAPE when
is_md_suspended(mddev) is true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D17
