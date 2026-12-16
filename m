Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419484;
	b=Cq9mqNdP2RDeA2MNkwZ4U3SE40WGe38GHQx6wVOuMhRAKlJffVasqpbhvNzX/I7tr76c
	 47I6/Rn8I07SmnyI2rROVMKwC95eoi0PxY3qimU7iFOvSgtrr/MH8AuhxYkzVdsceEAQM
	 y2qD145bkjiLkC+YUyLWWMIAjLzSRFJnhhkK/a8sun81XgRJC9Db0QVedWI+qLJqAoZS3
	 GLO8WeEspSACubzRbnPmLkO8sFWWlTIgLyyJ+oOEM/7yOAoucgQ2/j6ZR5abGDLSOUua3
	 lfbZz3WrS37kT1pHylO6JM99zoCynD2AD0S66yQ6Jkq8/45LYFcxdanBlcklsmFwUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10b2177s1Pv9xpjCrhzGRgfqtomsSvmK/plwccXAxGM=;
	b=nuoPI3H8NoOPdZI3FG5WMf01KS/WifYFcCw5hilCU/7aGyekBdAFSql6Hm9pejyhjHXv
	 fMcTciG9O59RLLegJ+TDQlRF7eGSG4lEW2FmapCgA94Sb5i5JvYQEmGKMXNfR132WJGpi
	 L3l2jrMv59TGdWh4+HhntmaOFhgzFjbQ44sxOvKNTPg6hHu0+qqiO81D0UMJUervsJbF6
	 YzY4dWGJqbIpa5C231YRdFLVEZ0ru6u19FH/ZqJx+RikidRIxc5YuYgZEavRvuwVWeRHB
	 RC+DXzmIJZIY3cdGloS3/N6+CSAEqu4cbsVuoJEBEiXVjjOJ+FyxuVTJFQ4d1rJ6HFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYJtscHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE390606A31D
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 11:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYJtscHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB801F00936;
	Wed, 16 Dec 2026 11:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419484;
	bh=10b2177s1Pv9xpjCrhzGRgfqtomsSvmK/plwccXAxGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RYJtscHD866TKnLEjmb8JNEzpNzsW1D5No3lPlE0iKCqaKAWEEeZW5xUKz3GjNkxL
	 kghq/9QHtlxveRvjj09C1vqxhtZEn3m443b6Fl63sVQ6oDTZonchpFQqY4+epqhov6
	 lIey0lNLw0Uj7hB88bZWEt5i8EahvW1fi/pD+oxmMQxdK9hEaqS8IavKsS0ph0Vh6R
	 dkBEKzeokR0LKdTOtcYdHiv4gF4QN3+bO9jDvxkbs3rJIa7GYm1NVM4vNh3J8jXbqe
	 EevdZ8+D714/8oI2/lMETmtTS0A1HepEZFwFgeiOUxlTyoC2jy2mCKpypFd98vLVXd
	 t37Y+ECXVVmrg==
Message-ID: <sashiko-outbox-272859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] md: suspend the array instead of freezing the
 queue for limits updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jack Wang" <jinpu.wang@ionos.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261216104908.609655-3-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
 <20261216104908.609655-3-jinpu.wang@ionos.com>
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
Date: Wed, 16 Dec 2026 11:11:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: data race on q->limits during md_suspend_disk() sysfs
  limit updates
--

commit fb4e7f8f7b2ddc5bf9fab4b497ad2f4a5d3fd5eb
Author: Jack Wang <jinpu.wang@cloud.ionos.com>

md: suspend the array instead of freezing the queue for limits updates

This patch wires mddev_suspend() and mddev_resume() into md_fops so that
sysfs queue limit updates suspend the MD array instead of freezing the
block queue.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a8028..c9fa4e99569a7 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendisk=
 *disk, unsigned int clearing)
>  	return ret;
>  }
> =20
> +static int md_suspend_disk(struct gendisk *disk)
> +{
> +	return mddev_suspend(disk->private_data, true);
> +}
> +
> +static void md_resume_disk(struct gendisk *disk)
> +{
> +	mddev_resume(disk->private_data);
> +}
> +
>  static void md_free_disk(struct gendisk *disk)
>  {
>  	struct mddev *mddev =3D disk->private_data;
> @@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =3D
>  	.getgeo		=3D md_getgeo,
>  	.check_events	=3D md_check_events,
>  	.set_read_only	=3D md_set_read_only,
> +	.suspend	=3D md_suspend_disk,
> +	.resume		=3D md_resume_disk,
>  	.free_disk	=3D md_free_disk,
>  };

[Severity: Medium]
Can committing q->limits under mddev_suspend() race with concurrent
readers in bio_split_to_limits() and fail valid I/O with -EINVAL?

When md_fops.suspend is set, blk_disk_commit_limits() calls
queue_limits_commit_update() without freezing the queue.  Because
mddev_suspend() only drains mddev->active_io and sets mddev->suspended,
newly submitted bios still enter __submit_bio() and md_submit_bio() before
md_handle_request() checks is_suspended():

CPU0                              CPU1
queue_attr_store()
  blk_disk_suspend()
    mddev_suspend()               __submit_bio()
  blk_disk_commit_limits()          md_submit_bio()
    queue_limits_commit_update()      bio_split_to_limits()
      q->limits =3D *lim;                 get_max_io_size()
                                          lim->max_sectors  <-- data race
                                      md_handle_request()
                                        is_suspended()

queue_limits_commit_update() performs an unannotated struct copy
q->limits =3D *lim concurrently with unlocked plain reads of q->limits
(such as lim->max_sectors in get_max_io_size() and limits.features in
__submit_bio()), which triggers KCSAN data-race reports during sysfs
limit updates.

On non-word-atomic memcpy implementations (such as generic byte-wise
memcpy or rep movsb), updating max_sectors_kb across a byte boundary (for
example 64 KB to 128 KB) can transiently tear q->limits.max_sectors to 0.
Since bio_split_rw() has no zero guard, get_max_io_size() returns 0 and
bio_split_io_at() fails a valid read or write bio with BLK_STS_INVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104908.6096=
55-1-jinpu.wang@ionos.com?part=3D2
