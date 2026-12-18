Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627533;
	b=pmIdB29wdNL/igf2OuLzWSWUf7RYYjQHdByyLkS/Mi+Or+mKX5Sp7Vjr1tH9mFXX27GJ
	 4GIdb7q2hcEjpFMm6lMklMxuVqCKC0VmToeN3zuUhae7AC2jC/SBa6AW8wa2nw13lxAMx
	 IY2V46mp5JRKy74o7wN7dxDLTys4yOBQxzvm8gPGxXTCI666WV5QM3Sx3SuHp4aryV03Q
	 2Krrgi3HtATUbfZnnDTV1838Jry9Z7r2oM7vxfrs/y9hLGuQUr/noWDxTQeDnMTWUCZHI
	 HjkvwaP96EBvNli+qH0zIw7DWdd1Yof7nHC0gqcsgYP5TmN+dDiFV65cEe/NY45YgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWmwXKp1O/xMKnkCY4SaVL9JLOAjMMuydQc1YxZHxJc=;
	b=lcp+MA4bvyBeF66NZnwSBCjJEE0ubWA31Qweazv0WUQVNhMJI/Og9fX3MreFstwlhA4I
	 jnKWvf6luQe7dPp84xF4oOT/h+JHSDQtO3EpjRAPdgXrEDM2HsMdpFeJB5f61Mt8SUb3b
	 W0tT0ZZVfKeoYYvaLMiMDPdZqRwutwzDWgqrrj6uBCa0YSlUG0seBhAm9GUjv5UYF1Wh8
	 ykBqrOMv3ad2fjnXkVtviS6ORC46LrCzUsGJAFyd98v6ADns2YTzmVXZrD7nDMVJoQhCc
	 Iaq2mMxaaaXgmbrMiYc2RYLaxHqX7OWvEGfvgsF1V8hYaGGgLfnlEqYJnyO20OFT/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beHL1ClT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE72E606A331;
	Fri, 18 Dec 2026 20:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beHL1ClT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C501F000D9;
	Fri, 18 Dec 2026 20:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627533;
	bh=iWmwXKp1O/xMKnkCY4SaVL9JLOAjMMuydQc1YxZHxJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=beHL1ClTRNA7tpuq32OC5CAVeKor48uykRjurFeG3yvmV3vXLqlBGMsgbEa3Ox7hV
	 V0ayL3eCWOdczLOlGMk98ZQLJWyPji43AZwNq5Vd2HzUnMmIclN0h78zMUl0//js3j
	 hqw/Zh164iS0iDhX1YqJ3DTH483EtdXZH4uQBmsQPW+zsegNqictgo7x/D4VqW0/uG
	 7VXVBpeiMp3usc+x3nhTDis0NgM0QzcgAdFHdCydSGwyA5QnHLU5QeoCyT5AakELsZ
	 jUuhRxZdfUqBFcy5hWEh28clN36Nu+oiJv0ed054yPwl3tvMut/49AkMbaqbUKn4rT
	 4H+mW+wnL6V/w==
Message-ID: <sashiko-outbox-278664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] md: keep reporting FUA if a disk doesn't support it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>, dm-devel@lists.linux.dev, "Song Liu" <song@kernel.org>, "Yu
 Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, "Ni Xiao" <nixiao@fygo.io>, linux-raid@vger.kernel.org
In-Reply-To: <20261218-b4-block-fua-v1-2-32ee5a629b93@bacik.io>
References: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
 <20261218-b4-block-fua-v1-2-32ee5a629b93@bacik.io>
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
Date: Fri, 18 Dec 2026 20:58:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dm-raid: forcing BLK_FEAT_FUA collapses O_DSYNC write merging
  on non-FUA disks
- [Medium] dm-raid: raid_io_hints() fails to preserve FUA in
  multi-target DM tables
--

commit a855d28d217cc63b764a70b259d770acd9b2c68e
Author: Josef Bacik <josef@bacik.io>

md: keep reporting FUA if a disk doesn't support it

This commit adds mddev_stack_bdev() so md keeps BLK_FEAT_FUA set after
stacking member device limits, and sets BLK_FEAT_FUA in dm-raid's
raid_io_hints() to match.

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index aad6c8d28c5f9..c81c49aaa70c9 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c
> @@ -3827,6 +3827,9 @@ static void raid_io_hints(struct dm_target *ti, str=
uct queue_limits *limits)
>  		limits->io_min =3D chunk_size_bytes;
>  		limits->io_opt =3D chunk_size_bytes * mddev_data_stripes(rs);
>  	}
> +
> +	/* Always report FUA like md does, see mddev_stack_bdev(). */
> +	limits->features |=3D BLK_FEAT_FUA;
>  }

[Severity: High]
Can unconditionally setting BLK_FEAT_FUA in raid_io_hints() cause a severe
O_DSYNC write regression on dm-raid arrays over non-FUA disks?

Previously dm-raid did not advertise BLK_FEAT_FUA when its member disks had
a volatile write cache without native FUA, so synchronous O_DSYNC direct
writes sent mergeable writes followed by one flush.  With BLK_FEAT_FUA set,
blkdev_dio_fua() tags every write bio with REQ_FUA.

On RAID4/5/6, ops_run_io() then submits an individual 4 KiB REQ_FUA bio per
stripe_head on each written data and parity disk.  Since REQ_FUA is in
REQ_NOMERGE_FLAGS, this disables write merging and turns a 256 KiB
full-stripe write on 4+1 RAID5 (64 KiB chunks) into 80 unmergeable 4 KiB
requests, each taking fq->mq_flush_lock in blk_insert_flush() and
triggering extra post-flushes.

With a writeback journal (R5C_JOURNAL_MODE_WRITE_BACK), r5l_log_stripe()
also sets io->has_fua and io->has_flush, serializing journal io_units in
r5l_submit_current_io().

[Severity: Medium]
Does setting BLK_FEAT_FUA in raid_io_hints() hold up in a multi-target DM
table?

raid_target does not set DM_TARGET_SINGLETON, so dm-raid can share a table
with another target such as dm-linear.  In dm_calculate_queue_limits(),
io_hints() only modifies the per-target ti_limits before blk_stack_limits()
merges all targets into the table-wide limits.

With commit "block: don't report FUA if a stacked disk doesn't support it",
a sibling target backed by a volatile-write-cache disk without FUA clears
BLK_FEAT_FUA from the table limits regardless of target order, and
dm_table_set_restrictions() does not restore it because dm-raid does not
set flush_supported.  O_DSYNC direct writes to the dm-raid segment would
then fall back to md_end_flush() and still lose flush errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-block-f=
ua-v1-0-32ee5a629b93@bacik.io?part=3D2
