Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419168;
	b=iw7z6TZpaDpdIQ8usqARCzu3EBAZNMg2fjKLFkY2qHtwQO3BOkxExA+IYS1AfDZgjD6Z
	 L+8bp6JH3x8AI5Mlv1/kkycRUm+SPueMoSQkwaTQ08bTGoBDIjoDhI8k/50U0s18epILe
	 Wp0+IkbJsyyAwvzCd5x4aBun55/ZDnLJm0B5oNQNfH8wcojO7h2/AZFdTupNPz2Pi+oOe
	 iWaJJaXcH3Nwei/iTuyuAC6Wk2qjAP8t46lHnFBG9MHgVI8c/KpVSeRwCLlUxMFQahykf
	 BRcTZnPAjZaL6Ow8alUKDSSTncdjOkSXOmKsQZxOLL6JmQuo45sO6s+GZdF9wcDEHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c9N/a/LxjiZev7aMsn+wZ9q2S8eJQDtlvvGAl2T50Sc=;
	b=iwI2PeaOQLBED1jIDjRlEA2EhZVQHH/VOdWIPni2m6Ug+CrstnYriO96XUetYvsxHW6u
	 3QSKOUZ2FN3QFCm6Z/8zxEe3SlaukWVHAU6upQgZ9tKaOqw8CxPHPHH+pjehQ6rKGW4G2
	 b/NLbUxFHnsJJ+18MkGxTVb5yRd60l73dMlqtDBDEFeRfY/pY2zIFz+t9EEOIXgX+IUDK
	 6KrpEpIVTB1E4jZXaazcKB/ExyCQqElU8rztpTYp7bl1GMcjBphxPOjJkvkJVtGxj8IN/
	 Qs9US6NpeuxuyD+TGnhj8c8ZYwPxxeNfjyeSDWsl+OvxVH0vWbbrA0dc+gfTvCXpJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdXg7JiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5771606A31F
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 11:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdXg7JiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198931F00936;
	Wed, 16 Dec 2026 11:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419168;
	bh=c9N/a/LxjiZev7aMsn+wZ9q2S8eJQDtlvvGAl2T50Sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FdXg7JiLqv5Qr0kSxl4/xxNKUVzBz6VV4wqrMYM91T+/xu9xr3j4weTCFG5NRJCJr
	 XgZ2DyRy5WQ1BCSiZ3Qit56N2qBPW83CKnkgiwPIqoKWr8S8RLx/04tfLC6vlroJvR
	 qLrEFulWfVAanmF0I5hlpjUota9KIxSdUjK35Vj4nj21x9PH66XgzpgmlemTXTWZNZ
	 TW5xpa5Sl9ZYH5BDsDi5Ce5BwLIwJkdPztqp4zdFOBU7S3gRSidRX5I3MiEmH8ugfB
	 D5VOgXByORxnSLNaOHg0fv+9StOyPegReq08+m0mnSeKVlLUEdVE4VjaIiZeaBEeew
	 DZaFH81YdzFEw==
Message-ID: <sashiko-outbox-272842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue
 limits updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jack Wang" <jinpu.wang@ionos.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261216104908.609655-2-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
 <20261216104908.609655-2-jinpu.wang@ionos.com>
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
Date: Wed, 16 Dec 2026 11:06:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] block: blk_disk_commit_limits() races with bio submission on
  q->limits
- [Low] block: undocumented concurrency and lock rules for
  fops->suspend/resume
--

commit 23902af691304d6ce418b815b16a6911da546f54
Author: Jack Wang <jinpu.wang@cloud.ionos.com>

block: suspend bio based disks around queue limits updates

This commit adds optional ->suspend() and ->resume() callbacks to
block_device_operations so sysfs queue limit updates can suspend
bio-based disks before taking q->limits_lock instead of freezing the
queue under q->limits_lock.

> diff --git a/block/blk.h b/block/blk.h
> index ed21724726223..980abf56078a9 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -661,6 +661,27 @@ void bdev_set_nr_sectors(struct block_device *bdev, =
sector_t sectors);

[ ... ]

> +static inline int blk_disk_commit_limits(struct gendisk *disk,
> +					 struct queue_limits *lim)
> +	__releases(&disk->queue->limits_lock)
> +{
> +	if (disk->fops->suspend)
> +		return queue_limits_commit_update(disk->queue, lim);
> +	return queue_limits_commit_update_frozen(disk->queue, lim);
> +}

[Severity: Medium]
Can calling queue_limits_commit_update() without freezing the queue race
with concurrent bio submissions reading q->limits?

Without blk_mq_freeze_queue(), bio_queue_enter() still succeeds while the
disk is suspended, so __submit_bio() reads disk->queue->limits.features
and enters disk->fops->submit_bio() concurrently with the plain struct
assignment q->limits =3D *lim in queue_limits_commit_update():

CPU0 (sysfs store)                CPU1 (bio submission)
blk_disk_suspend(disk)
queue_limits_start_update(q)
                                  __submit_bio()
                                    bio_queue_enter(bio) (succeeds)
                                    read limits.features
                                    md_submit_bio()
blk_disk_commit_limits()
  queue_limits_commit_update()
    q->limits =3D *lim                bio_split_to_limits(bio)  <-- data ra=
ce

In md, md_submit_bio() calls bio_split_to_limits() before
md_handle_request() checks for array suspension.  A concurrent store can
cause torn or inconsistent reads of q->limits, such as max_sectors tearing
to 0 and failing valid I/O with -EINVAL in bio_split_io_at().

Bios already split under old limits and parked at the driver suspend point
can also execute after blk_disk_resume() violating the newly committed
limits.

> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 0c20102306329..0011b7c0740fc 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1601,6 +1601,13 @@ struct block_device_operations {
>  			enum blk_unique_id id_type);
>  	int (*init_dma_buf_io_ctx)(struct block_device *,
>  				   struct dma_buf_io_ctx *);
> +	/*
> +	 * Optional, for bio based drivers that cannot be frozen under
> +	 * q->limits_lock: stop I/O around a sysfs limits update.  Called
> +	 * before q->limits_lock is taken, with no queue frozen.
> +	 */
> +	int (*suspend)(struct gendisk *disk);
> +	void (*resume)(struct gendisk *disk);
>  	struct module *owner;
>  	const struct pr_ops *pr_ops;

[Severity: Low]
Should this comment document the concurrency, lock ordering, and return
value contracts for ->suspend() and ->resume()?

queue_attr_store() and flag_store() call blk_disk_suspend() and
blk_disk_resume() with no outer lock held, so concurrent sysfs writes can
overlap.  Implementations must be thread-safe and refcount nested suspends
so one ->resume() does not unblock I/O while another update is in flight.

Both callers also run under kernfs active protection, which del_gendisk()
waits on, so ->suspend() and ->resume() must not acquire locks held across
del_gendisk() or q->limits_lock.

Both callbacks must also be set together, and ->suspend() must return 0 or
a negative errno since non-zero values are returned directly as the sysfs
store result without calling ->resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.6096=
55-1-jinpu.wang@ionos.com?part=3D1
