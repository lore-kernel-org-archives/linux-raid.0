Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458544;
	b=FIPNFaaWBNrrYSp3d+fDWNZ2SR+ofw4ouuDQ4hp33M4VZfvupFoaPoVMDoBZG0T0lQJL
	 hSJyOCKV/q17h83nuGEt4eVQGtxQsfqk8ZzQp+18cZO/ZlsQNoJFBrv5eHkF84rlh6bM+
	 kjAlzGXfdPKByX7RdSEHpt/9nsUVzUYJbZDNd09/sS4or9ZgXpnyrUCaG2PRQcEPDes0c
	 qijui3qMFm/hRoftDdqwnbz0Sdl2AT+O4LGfEz64OAcOs0tAyRJu07DcmlMUW18Gdm7EC
	 FsMZzkCEfU2yslJ4UZGTR4EV62+Pj6XIcxN81uMDZ/sU317MiQSAinIi1ygXC1E8XGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQmSMtSCZ2eQicsCbeGznlJKh29EW4t//Q6LGfpwnkc=;
	b=mrCu/ISACvRqrilMZxqdGfxQRQm5j/jSIqO+pTdFxSNpgAFsql6oWwqyeKIF8xCiYAu4
	 tThpsSf0UJ75wmRToDe4QQdeDDzG+zPwMvLVtdh7AVX8Hdk3JVRkyMzd+f7vWerNNpZka
	 tqSw6XXl0drK48/XeJMV8H0Ok1VASsZIqvOns1apSSj0UhER3s3vE1U8y9pPaJfqD/h3c
	 zcIZVa23XhjJJxn+LH9J7o6jXZZghmC3k7/zmHXWcBX69kw10cCrEotxSDBrSYakezDvX
	 eshhc5pZechdtnzupxCVlmY/ZzlzrPR5mjZyRbR5zi/VlrTsaI3MUrUZo1W3Cl2tP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0dJKLkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A8C606A31F
	for <linux-raid@vger.kernel.org>; Mon, 28 Dec 2026 11:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0dJKLkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57F81F000D9;
	Mon, 28 Dec 2026 11:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458543;
	bh=PQmSMtSCZ2eQicsCbeGznlJKh29EW4t//Q6LGfpwnkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S0dJKLkMQ3PuFNa0ot7u2vVk4l2dth5oxGXaqPtE0DlXLWYnHOR2xH7MrdPSetwYT
	 vlQFSPhNIo54MVkv7CndAQL6/sdeN0KJZLD8x+R1jnaugG8xsAuhfFxuaCvfOjvxwn
	 Xsn1+7dOJCXuhhpSsfOVh1wjwa3SAJH8cLxCTK7S6R7P/NDM6FycGgMYkik4eYlUuT
	 y9jNyV9yuOiD5ToZM2qLQj67EfJNZRK70YCGzJTbTFrWCCtywnWKAOcFLEdhCU3ah8
	 yuJTZvHxVD78kXVQuuS3L0OzHxUhIqrbC6Vra+aoCee0m6ab8Ai9lyrqVk7Y2D/nGW
	 44PGux+jmTarQ==
Message-ID: <sashiko-outbox-290336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: suspend the array when stopping it through sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261228113512.254620-1-omermetekaya0@gmail.com>
References: <20261228113512.254620-1-omermetekaya0@gmail.com>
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
Date: Mon, 28 Dec 2026 11:49:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] md: AB-BA deadlock between del_gendisk() and bio in
  md_handle_request()
- [Medium] md: missing memalloc_noio_save() across suspended
  array_state_store()
- [Low] md: incorrect Fixes trailer citing 1b0a2d950ee2 instead of
  76fed01420bb
--

commit eb99784285e8e33401e4468c67a88bced2b5c045
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

> md: suspend the array when stopping it through sysfs
>
> md_end_clone_io() drops active_io after ending the original bio. Writing
> "clear" to array_state doesn't wait for that, unlike the STOP_ARRAY ioctl,
> so mddev can be freed before the reference is dropped:
>
>   BUG: KASAN: slab-use-after-free in raid_end_bio_io
>
> Suspend the array for "clear" and "inactive" too.
>
> Fixes: 1b0a2d950ee2 ("md: use new apis to suspend array for ioctls invole=
d array reconfiguration")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 1b0a2d950ee2 ("md: use
new apis to suspend array for ioctls involed array reconfiguration") only
suspended five non-stop ioctls and did not touch array_state_store() or
active_io completion.

Dropping active_io after bio_endio(orig_bio) was introduced in 76fed01420bb
("md: account io_acct_set usage with active_io"), so this should probably
be:

  Fixes: 76fed01420bb ("md: account io_acct_set usage with active_io")

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 73fe58cf261b8..70496de5fae32 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -4805,6 +4805,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>  {
>  	int err =3D 0;
>  	enum array_state st =3D match_word(buf, array_states);
> +	bool suspend =3D st =3D=3D clear || st =3D=3D inactive;
>  	bool set_closing =3D false;
> =20
>  	/* No lock dependent actions */
> @@ -4853,7 +4854,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>  		spin_unlock(&mddev->lock);
>  		return err ?: len;
>  	}
> -	err =3D mddev_lock(mddev);
> +	err =3D suspend ? mddev_suspend_and_lock(mddev) : mddev_lock(mddev);

[Severity: Medium]
Can suspending here without memalloc_noio_save() deadlock under memory
pressure?

Since commit bace2010dd7a ("md: scope memalloc_noio to allocation critical
sections"), callers that allocate while mddev is suspended must enter
PF_MEMALLOC_NOIO themselves, as md_ioctl() does for STOP_ARRAY.

When stopping a read-only or read-auto array, do_md_stop() calls
set_disk_ro() -> set_disk_ro_uevent() -> kobject_uevent_env(), which
allocates with GFP_KERNEL while mddev->pers is still set.  Direct reclaim
targeting the suspended array blocks in md_handle_request() and deadlocks.

Scoping the suspended section with memalloc_noio_save() and
memalloc_noio_restore() would prevent reclaim from re-entering the array.

[ ... ]

> @@ -4930,7 +4931,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>  			mddev->hold_active =3D 0;
>  		sysfs_notify_dirent_safe(mddev->sysfs_state);
>  	}
> -	mddev_unlock(mddev);
> +	suspend ? mddev_unlock_and_resume(mddev) : mddev_unlock(mddev);

[Severity: Medium]
Can calling mddev_unlock_and_resume() here deadlock when
legacy_async_del_gendisk is disabled?

For "clear", do_md_stop() sets MD_DELETED when !legacy_async_del_gendisk.
mddev_unlock_and_resume() calls mddev_unlock() before mddev_resume(), so
mddev_unlock() runs del_gendisk() while mddev->active_io is still dying:

CPU0                                   CPU1
----                                   ----
array_state_store() [clear]
  mddev_suspend_and_lock()
    percpu_ref_kill(&active_io)
                                       __submit_bio()
                                         bio_queue_enter()
                                         md_handle_request()
                                           wait_event(sb_wait,
                                             !is_suspended(...))
  do_md_stop(mddev, 0)
    set_bit(MD_DELETED, ...)
  mddev_unlock_and_resume()
    mddev_unlock()
      del_gendisk()
        blk_mq_freeze_queue_wait()     <-- waits for bio_queue_enter()
    mddev_resume()                     <-- never reached to wake sb_wait

A concurrent bio reaching md_handle_request() before __md_stop() clears
mddev->pers (for example background writeback on a partition not flushed by
sync_blockdev()) sleeps uninterruptibly on sb_wait while holding
q_usage_counter, wedging both tasks permanently.

Although md_ioctl(STOP_ARRAY) has the same mddev_unlock_and_resume()
ordering, this patch introduces the deadlock to the sysfs array_state
clear path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113512.2546=
20-1-omermetekaya0@gmail.com?part=3D1
