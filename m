Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319969;
	b=A9b8TlFoLNwpgyI7Zwv1RTvCTn3Bgu2ga4IBuJX6Lu08bg9IYhZWPLa1njw48FP2g7PZ
	 DDFYdcT2tiZ5tn9OZiLs+WcQ68yL8/Do9WrfVB/mhYKM8wNc24+04Erw54TrSRmBOiqIV
	 X/c6UfIhwA0VxZFk3+oOMXBXVc4Dq2iF1M7rZXE/KRCKhFB0XYppEH2xvrWVLTgjwRWjL
	 DFduYy/uVg9G1FGmKPkcQGD00iXe7gXVsd3/ktzGTv0NX4tlA2AlWouuuOeSg9tAmn0Fs
	 Bhw3btGUY9aLz3suznNzodcQJg0UveAOAtPBJRY7PmTTvs5WROoMlUrU4b90hRogC7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KSqHkMhzacsDWPCy57XajPjHbaoIUTQMP+LMygrthCo=;
	b=ZhxAa0FLIHGCDM/UrAMF2OhRuBT8LokdeREeNh0q14d+bpZ5n7KeGDPLmaTSAxtF/Z0G
	 g7jk44A5yFMQCcSBlcO0r+a+zm4KvsrIyGwO55Bp+YBohTY+GiclNcgDoagE73Dk6Iree
	 JjEBuBhJLPxPxuo0+CiLNsDNRrBCdZ17MiRo3HfhhLfw69S+Acd44cUqodQASgMhq9sUO
	 w2xQk6lCgMowdVor/ow8EOr0vmgxnN9FoFKk+UXr1h0jq8sK4BSIy8FbCz2yPdGsTEpue
	 lAKKRgQD050n2IBBpWtTpgqiL91ySBXIqQxh8pkEzU/7v+MBKn6MtxpdbneXLQB6QaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1ObEK5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877C5606A32C
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 17:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1ObEK5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178E91F000C1;
	Thu,  3 Dec 2026 17:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319969;
	bh=KSqHkMhzacsDWPCy57XajPjHbaoIUTQMP+LMygrthCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L1ObEK5HsOo25hbms3ZxH+spxJuu8zEM2TUsvhIxRw7wxakS4LkzT9qhMPC0aca2B
	 Bf4iAJg8wuwqY7u6c3Jphi8WvfgbFWR0dU8Td+pXIhotxRoFbFEor+FwsZlJmVz8FL
	 Qj01gNlMFWo9RSpcTbVVYZ4kdpB1MU1YOc3F8GujbRPkX6MvKBCZtwSzu7ZNf8tDcT
	 9IzaGmXi2v3dqZTc4tRvDg/tj3teJxb+CWU9rVUUxhZLnSDrnAWnO/AklZePtRBDAG
	 MTWURnv+pVvBoKJY1BGQBtA5hbSIrIWtk5ABD846ApkBIDj9Xbz7WCUelBnm27woiS
	 wCi3k1E/B6D0w==
Message-ID: <sashiko-outbox-248300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: validate v1 dev_number while loading superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179621082761.2397410.3913367575512805215@skku.edu>
References: <179621082761.2397410.3913367575512805215@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 17:46:08 +0000
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] md: super_1_load() desc_nr=3D-1 causes dev_roles[-1] OOB and
  stale dev_number
- [Low] md: Fixes tag cites 1da177e4c3f4 instead of introducing commit
  31b65a0d3894
- [Low] md: two-step write to rdev->desc_nr in super_1_load() races with
  RCU readers
--

commit 141b0781ca4e4bf71f443a15d7441d9cc5894d2a
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

> md: validate v1 dev_number while loading superblock
>
> super_1_load() copies dev_number to rdev->desc_nr without checking it
> against the dev_roles array described by max_dev. Assembly normally catch=
es
> this later in super_1_validate(), but an array configured through sysfs c=
an
> reach super_1_sync() without that validation and index past dev_roles.
>
> Normalize an invalid descriptor number when the superblock is loaded. The
> normal rdev binding path will then assign a valid free descriptor number.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

[Severity: Low]
In 1da177e4c3f4 ("Linux-2.6.12-rc2"), super_1_load() did not assign
rdev->desc_nr; that assignment was moved there later.  Should this tag
instead be:

  Fixes: 31b65a0d3894 ("[PATCH] md: set desc_nr correctly for version-1 sup=
erblocks")

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 47da9edc1c606..5a6c87942bfd8 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -1914,6 +1914,9 @@ static int super_1_load(struct md_rdev *rdev, struc=
t md_rdev *refdev, int minor_
>  		return -EINVAL;
> =20
>  	rdev->desc_nr =3D le32_to_cpu(sb->dev_number);
> +	if (rdev->desc_nr < 0 ||
> +	    rdev->desc_nr >=3D le32_to_cpu(sb->max_dev))
> +		rdev->desc_nr =3D -1;
> =20
>  	if (!rdev->bb_page) {
>  		rdev->bb_page =3D alloc_page(GFP_KERNEL);

[Severity: High]
Can setting rdev->desc_nr to -1 here cause an out-of-bounds write to
sb->dev_roles[-1] in super_1_sync()?

super_1_load() is also called on already-bound rdevs in analyze_sbs() and
read_rdev(), which do not call bind_rdev_to_array() afterward.  During
assembly of a device with an out-of-range sb->dev_number, analyze_sbs()
reloads the superblock and resets rdev->desc_nr back to -1.

Because rdev->desc_nr is signed, -1 bypasses the rdev->desc_nr >=3D
mddev->max_disks check in analyze_sbs() that previously kicked the device,
and super_1_validate() leaves it bound with rdev->desc_nr =3D=3D -1.

When super_1_sync() runs, sb->dev_roles[-1] overwrites sb->pad3 on every
member disk, causing later super_1_load() calls to reject even healthy
disks when check_new_feature is enabled.  does_sb_need_changing() and
check_sb_changes() also read sb->dev_roles[-1] out of bounds.

Separately, super_1_sync() never writes sb->dev_number, so an invalid
on-disk dev_number stays stale even on the sysfs path after
bind_rdev_to_array() assigns a valid descriptor.  Returning -EINVAL from
super_1_load() on an out-of-range sb->dev_number avoids both issues.

[Severity: Low]
Can writing the unvalidated sb->dev_number directly into rdev->desc_nr
before clamping it to -1 race with concurrent RCU readers?

analyze_sbs() and read_rdev() call super_1_load() on already-bound rdevs
while holding only mddev->reconfig_mutex, whereas md_seq_show() reads
rdev->desc_nr under mddev->lock and rcu_read_lock():

CPU0                                CPU1
analyze_sbs()
  super_1_load()
    rdev->desc_nr =3D le32_to_cpu(...)
                                    md_seq_show()
                                      rcu_read_lock()
                                      seq_printf(..., rdev->desc_nr)
                                        <-- reads unvalidated value
    rdev->desc_nr =3D -1

This transiently exposes the out-of-range descriptor number to /proc/mdstat
(and similarly to GET_DISK_INFO via md_find_rdev_nr_rcu() during clustered
reloads) and triggers a KCSAN data race.  Validating into a local variable
before updating rdev->desc_nr avoids publishing the invalid value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179621082761.239741=
0.3913367575512805215@skku.edu?part=3D1
