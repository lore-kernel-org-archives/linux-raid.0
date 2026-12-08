Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700329;
	b=juqu4+xtEU4qQXDVyoyexWhZc+H/86VE0dBQVWBUyin7aWcVz/s375Czy0wQ4jZ34r2U
	 /aa7AM9/KReke1cqlM0C+L5MRH6yufe8ppC+CSvGN49Tmvn8Y5wEkYiQRU4bI3XMSS/yt
	 XDJSTc+Id157fF9BLKeMBs2kY7uTBz6PLod68lGJCWmolxZAspAV9iv8YLWePUBA4WJBA
	 G0d5C3n3PLuyab8zNfBM58qs2y9cJwQFgYWFCKUVftUGNDbZf4AHo4xmZeSNEJWBdcvt3
	 acOUqcLWAxgYhimgVdjPw8V38c/oh/HhoGEh7uZhQude/9q3qvIpIES6ncYxE8jRIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700329;
	h=DMARC-Filter:DKIM-Signature:References:In-Reply-To:Received:Reply-To:
	 Subject:Message-Id:Cc:Mime-Version:X-Original-From:To:Date:User-Agent:
	 Content-Transfer-Encoding:From:Content-Type:X-Lms-Return-Path;
	bh=bTN7wy/4+7J7ONeFcuoYJC1NUHOwvT43UgWJaSw86gk=;
	b=2usxhGHRFqCcfa7JgdUX8hSLDChaK0CIViCf/9gVdtmjT4jelH4DLUSb7/h/6/48dV1K
	 VV5VDHz/dkfmHMqpZ/ZKSlDFRj569lsySSTPolJy3JRZe/IVqrC/9BpbkJZiu5OynYEIi
	 /Sg66E7+rtAnYqnG3lYCu1jvZyKsZFnOW15SQj72aCSNJ9D7FZSvGZKYmIIS8r4Z5UjTe
	 vhHhRQjl7OAwqNy+ctTV7elU5ywgWljwO9ROxVfeZ+pP5zZJ7A3Z5b9ZYn/fOdjRqyZZ4
	 iDIkkZLKq2DnwkxX/sKWmvQSZ1KSq/6/awiYmTZV2dQ7Hvvu2m78fayvF1rzi/u8Ofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=IC5oTpfJ;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F73B606A32D
	for <linux-raid@vger.kernel.org>; Tue,  8 Dec 2026 03:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F73B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=IC5oTpfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796700318;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=bTN7wy/4+7J7ONeFcuoYJC1NUHOwvT43UgWJaSw86gk=;
 b=IC5oTpfJH2/qIgb2tJDWbKJYSi8MB85Xb+e2VX0gMzu6h8ln9wEBk7Q5iG/VqYaJ2uHN4r
 ypHr+S9+DgEUzAKGnTWdCw5ZFI/dB00W6StV7CvZJw3SDng6DFeGaSZgaOdQ/U1VCFxCjJ
 aucHjQ7hLxAQOn8yS9fE9t1cirfJtGjA10OYQ3DFbTHh/cma4TBxPO/xwpeCJs+P38VHIz
 xzT5jCJRmhMz+H1aVkJ1fyfaZ72i8X9z+fD4/yE1NNkKo9auctVKrqNhghc2rm3P0rVqbD
 MuSCALW0Fxfowq9HD2l6c/C8TY1iMVgls/qkElCOsWobr0Oo/OM8Xevr9AT8XQ==
References: <179665754767.1181434.2769941940308082551@gmail.com>
In-Reply-To: <179665754767.1181434.2769941940308082551@gmail.com>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 03:25:16 +0000
Reply-To: yukuai@fygo.io
Subject: Re: [PATCH] md: Clear MD_CLOSING when array_state_store() fails to take the lock
Message-Id: <1668648f-dc08-48b8-9e72-ed7a313307da@fygo.io>
Cc: <linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: yu kuai <yukuai@fygo.io>
To: "Alex Guo" <alexguo1023@gmail.com>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Tue, 8 Dec 2026 11:25:13 +0800
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
From: "yu kuai" <yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b17789d+d3780f+vger.kernel.org+yukuai@fygo.io>

=E5=9C=A8 2026/12/7 23:32, Alex Guo =E5=86=99=E9=81=93:

> array_state_store() sets MD_CLOSING through
> mddev_set_closing_and_sync_blockdev() for the "clear", "readonly",
> "inactive" and "read-auto" requests, and clears it again at the end of th=
e
> function. The early return when mddev_lock() fails skips that. mddev_lock=
()
> uses mutex_lock_interruptible(), so a signal sent to the writer while
> another operation holds reconfig_mutex makes it return -EINTR with
> MD_CLOSING still set.
>
> The array stays live but can no longer be opened (md_open() returns
> -ENODEV when MD_CLOSING is set), and later array_state writes and the
> STOP_ARRAY and SET_READONLY ioctls fail with -EBUSY. The array is stuck
> until it is reassembled or the machine is rebooted.
>
> Jump to the existing clear at the end of the function when mddev_lock()
> fails, as md_ioctl() does for its own error exits.
>
> Fixes: 99b902ac1725 ("md: sync blockdev before stopping raid or setting r=
eadonly")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Already fixed:

[PATCH v4] md: don't leak MD_CLOSING when array_state write is=20
interrupted - Jack Wang=20
<https://lore.kernel.org/all/20261112091533.145342-1-jinpu.wang@cloud.ionos=
.com/>

> ---
>
> Similar fixes:
>    9674f54e41ff md: Don't clear MD_CLOSING when the raid is about to stop
>      (same flag, same exit-path discipline)
>    md_ioctl() clears MD_CLOSING at its out: label (md.c:8567) for its err=
or paths.
>
>   drivers/md/md.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a802..d9643692e636 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -4719,7 +4719,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>   	}
>   	err =3D mddev_lock(mddev);
>   	if (err)
> -		return err;
> +		goto out_closing;
>  =20
>   	switch (st) {
>   	case inactive:
> @@ -4792,6 +4792,7 @@ array_state_store(struct mddev *mddev, const char *=
buf, size_t len)
>   	}
>   	mddev_unlock(mddev);
>  =20
> +out_closing:
>   	if (st =3D=3D readonly || st =3D=3D read_auto || st =3D=3D inactive ||
>   	    (err && st =3D=3D clear))
>   		clear_bit(MD_CLOSING, &mddev->flags);

--=20
Thanks,
Kuai
