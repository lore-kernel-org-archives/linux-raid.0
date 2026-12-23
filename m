Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020701;
	b=uVyRVazujgp0BD6DGMPVx7sPFweiPZtlMEmIge6xABdbBg2PrJnG+WHODOiU6kvTxfp1
	 QsaRrjismWLtqShD0TM8pigqlkko9+Pcfiee/7nGS5x0Ih7HKMeHhP+gtid4QgpDflNRG
	 cZ54/vl1lCyHU/YQgWIn6QiQoSbnSg29RST+oDlTgqKl8aUet+wP8nmAbxmSTB5wq9/6a
	 maoCZVHZNJKr9Cbn4jtpCZcySR0a5ZZ9YiirR3ikixuPl9a7Ttwdzsq97Y9pPxyLZ52eX
	 DFNUKdBHM9R2snnvfhbnWGpS2r7ElT9tWEkMJAZ3QpRKVZLszMDMEwQByKJz6VLwfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2BSzzHoX5jQfBvKQI909ZqTXRopW+faa/8nnEUQGwrs=;
	b=R4WqbkIGDSrwSCE1lNbAA2vVDpwrB7Z5PYk4jJsuqdk5nCoTz945Tkkl9eGtFxDNx0c/
	 8xK2kqBEWGbj3HaZLcoVdK2ouyiv9pgL9Vm2Lh+vu5jcz/5XF7VSaH/Ss9tAKubskyH2p
	 U90DC0cMOn7OTW/7N3EyK7PgGKgomnTnbBYMHb2YeT4sCdqnhnMqg4QxuRbIDrY8xt297
	 6ioF8rvP6+LCjl0VP9v+M6RJFivrpN5ZIQj1bH1skU4FHFoRBaa8w+aO4AiTaHN1wNRfw
	 ge0kLvIbNuFpJ+f0868ZGlhQ/PZDeXjILNrm8uWP2Xa/Us6O/J+Wn9RATMf2OCMbU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5VFh93d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04DF606A333
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5VFh93d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F3A1F000DA;
	Wed, 23 Dec 2026 10:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020701;
	bh=2BSzzHoX5jQfBvKQI909ZqTXRopW+faa/8nnEUQGwrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5VFh93dniQA0NNZNFiiFV51af7wZvcg2Cj/ORPFd5ANKO7eMpg4pcU5uxCho3zWB
	 0tL0PxUj/BpuFop/UThIcuEZC0lt6HAz8zg0vbDROcyPSfaE9Y8Ms4DyKrJ7YDyi3a
	 d6eP52bOqcn0IV72ZmJhcMi+tuH6Nc04boT86s4w6XayBJHLNbn51LanjhNbVjwSzQ
	 gOa8jk1YnERxABtVxmdX8i+ixVgHr24Wun+n1RMYXCntCJW31eTzTAUf4Mr1d/HRgI
	 INpn9fLrZd53FTQ8FkTpOS4HCts222FZL1aY4MtImILCPc53iJijmLCaKFRkWfIC3o
	 VtOfcuBUjt2SQ==
Message-ID: <sashiko-outbox-285899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] md/raid10: fix wrong data offset for frozen
 reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261223095654.847848-6-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
 <20261223095654.847848-6-dayou5941@163.com>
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
Date: Wed, 23 Dec 2026 10:11:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] md/raid10: stale data_offset during clustered md_reload_sb()
  reshape finish
- [Medium] md/raid10: missing smp_rmb() and READ_ONCE() in
  choose_data_offset()
--

commit f839bee94a95299acd4c8954d09c00b46788576a
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix wrong data offset for frozen reshape

This commit changes choose_data_offset() to check whether
conf->reshape_progress equals MaxSector instead of testing
MD_RECOVERY_RESHAPE, so that I/O during a frozen reshape continues to use
new_data_offset for already-moved blocks.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 5c7dedf7a54dd..88f94ba52c2e1 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1067,7 +1067,16 @@ static void unfreeze_array(struct r10conf *conf)
>  static sector_t choose_data_offset(struct r10bio *r10_bio,
>  				   struct md_rdev *rdev)
>  {
> -	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
> +	struct r10conf *conf =3D rdev->mddev->private;
> +
> +	/*
> +	 * R10BIO_Previous is set by raid10_find_phys() if the data of the
> +	 * bio is not moved by reshape yet. Check conf->reshape_progress
> +	 * instead of MD_RECOVERY_RESHAPE, since the latter is cleared once
> +	 * the sync thread is stopped, while the reshape is not finished yet,
> +	 * for example by writing 'frozen' to sync_action.
> +	 */
> +	if (conf->reshape_progress =3D=3D MaxSector ||
>  	    test_bit(R10BIO_Previous, &r10_bio->state))
>  		return rdev->data_offset;
>  	else

[Severity: High]
Can this direct concurrent local I/O on a clustered RAID10 array to a stale
rdev->data_offset while md_reload_sb() is finishing a reshape?

When a data-offset-changing reshape finishes, a remote cluster node runs
process_metadata_update() -> md_reload_sb() without suspending local I/O.
md_reload_sb() reloads only disk nr before calling check_sb_changes(), which
sets conf->reshape_progress to MaxSector before reloading the other disks:

CPU0 (md_reload_sb)                  CPU1 (local I/O)
read_rdev(mddev, rdev_nr)
check_sb_changes()
  raid10_update_reshape_pos()
    conf->reshape_progress =3D
      MaxSector
                                     choose_data_offset(..., rdev_other)
                                       conf->reshape_progress =3D=3D MaxSec=
tor
                                       return rdev_other->data_offset
                                       <-- stale pre-reshape offset
rdev_for_each_rcu(rdev, mddev)
  read_rdev(mddev, rdev)

Previously, MD_RECOVERY_RESHAPE stayed set until resync_lockres was
released, so choose_data_offset() kept returning rdev->new_data_offset.
With this regression, I/O to all other disks uses the stale pre-reshape
rdev->data_offset during the read_rdev() loop, corrupting data.

Similarly, on remote reshape start, check_sb_changes() ->
raid10_update_reshape_pos() moves conf->reshape_progress away from MaxSector
before rdev->new_data_offset is reloaded on the other disks.

[Severity: Medium]
Does choose_data_offset() need READ_ONCE() and a pairing smp_rmb() when
checking conf->reshape_progress?

end_reshape() runs concurrently with normal I/O from raid10_sync_request()
without freezing or suspending the array.  It calls md_finish_reshape() to
update rdev->data_offset, executes smp_wmb(), and then sets
conf->reshape_progress to MaxSector:

CPU0 (end_reshape)                CPU1 (normal I/O)
md_finish_reshape()
  rdev->data_offset =3D
    rdev->new_data_offset
smp_wmb()
conf->reshape_progress =3D
  MaxSector
                                  choose_data_offset()
                                    load rdev->data_offset (stale)
                                    load conf->reshape_progress (MaxSector)
                                    return stale rdev->data_offset
                                    <-- wrong data offset

Without a read barrier, a weakly ordered CPU (or compiler hoisting of
rdev->data_offset) can observe conf->reshape_progress =3D=3D MaxSector with=
 the
stale pre-reshape rdev->data_offset, causing silent data corruption.  On
32-bit platforms with 64-bit sector_t, plain loads can also tear.

RAID5's use_new_offset() in drivers/md/raid5.c reads conf->reshape_progress
and executes smp_rmb() before returning so the updated rdev->data_offset is
visible.  Reading conf->reshape_progress with READ_ONCE() followed by
smp_rmb() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095654.8478=
48-1-dayou5941@163.com?part=3D5
