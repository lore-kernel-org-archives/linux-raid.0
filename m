Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625722;
	b=3BTJ7pfnJr4jZVKAmuYAnj4zbQ0YPv5S2T+VLs0Gpmy5qB5EBSOTQIfLBkD+Yb3JI3F8
	 dcKGeJHc3U2w+HiHNgNuerCi81DQ02tPmY/183u1Sxaz2Au1YsDfUZSkrroSSHQDQ7MN4
	 Qvd/ZZ4j/wLS9da82VtCh0F76Kc8U+19hPME5V6zYdSSth8CaxOPO/BZJtBceTYjR/eS7
	 r8F7XO5qXlYJIIlN65GKq5yt/xPqkzBz2BrdMljhrYplHkLZ7j8bAFsWge+ZpKUHs/OeT
	 GWIlRY4NZjL4AbYKSBrvxQsy9vs57yadbv+pwnEtgSarQ3qUsGjBZZYo6bKzaN3skjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JOxLQWyujWQzOkhxRlKXHKtPKOu4f6K/Q44xD4FuIIo=;
	b=QedYuJRTzvIbjPgS9GEkqrh/91Vea5KN/JhuT0G8VfJmKZtzHYOB2/b3lTfuyZRUn/Me
	 bEwVqG+/fGoW6hlB/0k05q9OrFDLRE2JZJARAUexYHpKKYIv0O6XIr/gK73B36brRRXaP
	 27Xe+vml1OIomIDgFGjVvkvzfVUP3U6PJOehSlK/ovLNHKv5gFeVJenRl82PHLLsUFhNG
	 g3mkE4F0lpe9RxZood+azmpNLSgq4xvehQEkLSJRU/qUOLhwAyl/syJFK3OxcFGwva5GW
	 DUn5pire+ZXGaOOiDVXkfwCkUQieyyME/U3bo+EpPjre1OpehK3NAIULS3Zhi3Gmj3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLKVAfhp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5699606A31F
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 10:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLKVAfhp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD3E1F000DA;
	Wed, 30 Dec 2026 10:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625722;
	bh=JOxLQWyujWQzOkhxRlKXHKtPKOu4f6K/Q44xD4FuIIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLKVAfhpdD9H4I50qpz9t7IR1urSzWeAmemOTGMVNu+6CvM9b3Vhk75I7Y8BtCZ4P
	 eTZOh31pQ12bhClfBtCVk9SjsW9lCNGI2xFzKv44PC7s9M63TSlkbniZ84EB1t7tUN
	 nqp6hfZM5ZymkdWaFbozV2niNdDAunXdbbWsPXrM7RT8afZnXW+cYSmx64BSQojwSR
	 DObAKOFZTNUeENJzx5dtZf5nWWj18RkyzckEOSRBT0EJW8m0kH6BWJhFpUiV6ybPvl
	 +RE65YDKmsmSIy+wy6GBrHBeSQl/+znzMNUgZb4fZqIdY3v5vDTY4my0lWC6YYnspx
	 OyW1CrN9ouGrw==
Message-ID: <sashiko-outbox-292678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/14] md/raid10: reject discard when reshape is
 frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261230095643.801655-5-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
 <20261230095643.801655-5-dayou5941@163.com>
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
Date: Wed, 30 Dec 2026 10:15:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: unmarked lockless reads of reshape_progress in
  raid10_handle_discard()
--

commit 573683b2b897a72a263b8888efabdc15529839a5
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: reject discard when reshape is frozen

This commit rejects discard requests in raid10_handle_discard() when
conf->reshape_progress is not MaxSector, in addition to checking
MD_RECOVERY_RESHAPE, so discards fall back to raid10_write_request()
while a reshape is frozen.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 62ba8442727af..ce768771e1bfb 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	unsigned int end_disk_index;
>  	unsigned int remainder;
> =20
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
> +	    conf->reshape_progress !=3D MaxSector)
>  		return -EAGAIN;
> =20
>  	wait_barrier(conf);
> @@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mdde=
v, struct bio *bio)
>  	 * Check reshape again to avoid reshape happens after checking
>  	 * MD_RECOVERY_RESHAPE and before wait_barrier
>  	 */
> -	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
> +	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
> +	    conf->reshape_progress !=3D MaxSector)
>  		goto out;
> =20
>  	if (geo->near_copies)

[Severity: Low]
Can these lockless reads of conf->reshape_progress race with concurrent
updates?

When a frozen reshape resumes, the sync thread starts without suspending
the array and updates conf->reshape_progress with plain writes in
reshape_request() after lower_barrier(), without holding
conf->device_lock:

CPU0                              CPU1
raid10_handle_discard()
  test_bit(MD_RECOVERY_RESHAPE)
    /* 0 (reshape is frozen) */
                                  md_start_sync()
                                    set_bit(MD_RECOVERY_RESHAPE)
                                    ...
                                    reshape_request()
                                      lower_barrier(conf)
  conf->reshape_progress          conf->reshape_progress +=3D sectors_done
    !=3D MaxSector  <-- data race

On clustered MD, check_sb_changes() -> raid10_update_reshape_pos() also
writes conf->reshape_progress without a barrier or conf->device_lock,
which races with the second check after wait_barrier() as well.

These concurrent plain accesses trigger KCSAN data-race warnings.
Using READ_ONCE() here (with matching WRITE_ONCE() on the writers) or
protecting conf->reshape_progress with conf->device_lock would avoid
the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095643.8016=
55-1-dayou5941@163.com?part=3D4
