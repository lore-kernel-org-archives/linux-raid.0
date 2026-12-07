Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660933;
	b=i/9OIMv17RIrZ2PPzpY7zGVLQEZ5Cgx822u+pL5IM0pes4LRtdqUIsWBO3bcohz/SmWb
	 itFAVdGnbXXbyzaPZeq6K60XNgheu2JgbusgXarnkoHYdIPDiMP8np7l2oT5A6yOm4C6S
	 FdO1KuX+RB29BvllMvx755hZh3bv11sEyLcEHT3GTACM0yG8yXIaCbY28szomboasQ0uw
	 ry7PCy3cxyuiHRna4GGMgyrCpb/bdp4Ab8S0p+mfDWm/VFNfrOlJXJSG8cAFk6FkRTZ7n
	 CsWv5BQTcLvYvYaF/hbK4aU2u8c285J3h9frcI+wu6tlNt7v8bz/40UjqlWP5i38kEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hB3PQfjYvAXVi/PLrILOpLOf7FoT1NqpiEnYwBJKC9M=;
	b=uJxYuXaxjTOV1BQj9cgshgcfHkK6wrnKeKHyHwu1MNGBmaY8cmu9t+rtSNc2zdWmw9q4
	 7dL43xXCdE7Pl0H5GP7Tn1fpTYT2dtr3DRUB3XRTnpDE4086gRugQSIHXstq+U1J2OWWz
	 3MxhOcOoUg/jNZ2JWne5i1wCaSX0rY3xLqwcIQC6Mb77S0jUioBNX3qk9XW6kzYs6H/tB
	 4x5R+kVrkpg5S8SfI4tuOyvtj2NR71Kn6vnlRUmqBr2VjAhXHKZxXJX7w1pBDUPs9Pq2D
	 olgRNUmVlFd5D6URkd73h7dpjJUZFyc9jAYI/DKfGSVzLZ0zInhcdI2zQMNhLamMKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWA5u5nE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5B3606A321
	for <linux-raid@vger.kernel.org>; Mon,  7 Dec 2026 16:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWA5u5nE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214FA1F00A10;
	Mon,  7 Dec 2026 16:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660933;
	bh=hB3PQfjYvAXVi/PLrILOpLOf7FoT1NqpiEnYwBJKC9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iWA5u5nEdDXAKeVaJIsQyxEv+5IAEBheW2qyJBAfl4DzgLqDcMBT73eW3UnPLmYaN
	 BPoM/rnAQiYg0Fo+29QgTBnblJx/pNqAgKqf64pwwBqEbyLbtEkn9weUIdwT2sFTJx
	 Tivo673bG9baMSsT4t7a/4ZVb1u0C2xqgYXwRJ3h9X5SIeaeW5aDV3b0lrHlTFug3Y
	 X4ZjHPsFhhKKIa6xI490PFZiG72M67KrSxlflgHyuglAwOVTw71WEnbheRDJEpxR2Y
	 8LFws4rZNteCeUoTjoJzBJxrTPEhWy8H5e7sdc+grITBZbHG9QubN5RZB76+Y0HG6Y
	 mXkbdBteY7YnA==
Message-ID: <sashiko-outbox-254474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: Clear MD_CLOSING when array_state_store() fails to
 take the lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179665754767.1181434.2769941940308082551@gmail.com>
References: <179665754767.1181434.2769941940308082551@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:28:52 +0000
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] md: array_state_store() clears unowned MD_CLOSING on
  mddev_lock() failure
- [Low] md: commit message references nonexistent SET_READONLY ioctl
--

commit 911f58dd25e307579353cbb9920e50447f6030d0
Author: Alex Guo <alexguo1023@gmail.com>

md: Clear MD_CLOSING when array_state_store() fails to take the lock

This commit changes array_state_store() to jump to a new out_closing
label instead of returning directly when mddev_lock() fails, so that
MD_CLOSING is cleared on lock failure.

> The array stays live but can no longer be opened (md_open() returns
> -ENODEV when MD_CLOSING is set), and later array_state writes and the
> STOP_ARRAY and SET_READONLY ioctls fail with -EBUSY.

[Severity: Low]
This isn't a bug, but there is no SET_READONLY ioctl; the ioctl paired
with STOP_ARRAY in md_ioctl() is STOP_ARRAY_RO.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 47da9edc1c606..de5e31f3abece 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -4730,7 +4730,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>  	}
>  	err =3D mddev_lock(mddev);
>  	if (err)
> -		return err;
> +		goto out_closing;
> =20
>  	switch (st) {
>  	case inactive:
> @@ -4803,6 +4803,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>  	}
>  	mddev_unlock(mddev);
> =20
> +out_closing:
>  	if (st =3D=3D readonly || st =3D=3D read_auto || st =3D=3D inactive ||
>  	    (err && st =3D=3D clear))
>  		clear_bit(MD_CLOSING, &mddev->flags);

[Severity: Medium]
Can this clear MD_CLOSING when the current array_state_store() call
never set it?

Unlike md_ioctl(), array_state_store() skips
mddev_set_closing_and_sync_blockdev() when !mddev->pers, or for readonly
and read_auto when !md_is_rdwr(mddev).  When mddev_lock() then fails,
jumping to out_closing clears MD_CLOSING unconditionally for those
states:

CPU0                                 CPU1
array_state_store("clear")
  mddev_set_closing_and_sync_blockdev()
  mddev_lock()
  do_md_stop()
                                     array_state_store("readonly")
                                       !md_is_rdwr() -> skip set_closing
                                       mddev_lock() -> -EINTR
                                       goto out_closing
                                       clear_bit(MD_CLOSING)
                                         <-- clears CPU0's bit
    __md_stop()

Once MD_CLOSING is cleared during do_md_stop(), md_open() can succeed
and submit I/O while __md_stop() tears down mddev->private and
mddev->pers, risking a use-after-free or NULL pointer dereference.  The
same jump also clears the MD_CLOSING bit preserved by md_clean() when
mddev_lock() returns -ENODEV on a deleted array.

Tracking whether this call set MD_CLOSING in a local bool and gating
clear_bit() at out_closing on it would avoid clearing another caller's
flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179665754767.118143=
4.2769941940308082551@gmail.com?part=3D1
