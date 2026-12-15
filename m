Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343258;
	b=CdfC/bOPh/SoTsG1byY7yzXeYykbr/M2Vfz8eLiijrQuuhRgMJeFfjvpwQzJ9Yj5qCh9
	 4fxsZyDkV/xGDAFkrwXl5wzhU9iD8uXjT1VC6kKrG5pO3af9owx+P+nyF9DfOtxPdRBFd
	 REB88DAWd0Qt3LBGxyhEHUuxKPHsdZ8Hiq3dd98KsrzZSuhlfp82q9oDUc6E4kLuJqJ3V
	 sFK2s/SOuiPxzN2l83umVD4Wmi8DGnCHcr/HMre7gossNTfmOeqRXRnXgemc9uhuIsqbW
	 Sc01ItXIK9GWQt1xh/XMCzu8ibE5ZYAq5+dlbOcRsSKTC4nnn5aAnHYn8N/8rXFqw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sDTixUnirDRiI8uNdNovCWGNpLQtFmvaqE/NNPIt7Lg=;
	b=gbas4MZJ2Zaso3BlXyRP8nEuvHaonUnD9PTa/WQP+OJEnOFQ6AygqLzesoy81Z4O3ShW
	 B8eAZZuEguXXGaTaTiQSJcvOb7pj0ArVouZGmP35wMrLi7inbZUMBV0nh1uHLS3c44a4N
	 PUur0M6lkZPXl7hpYfOQbwikqONnsb0LdR7DwvAhQ5gggKLG7a4+NlQeArt7n9y/n+9AX
	 UHYVfJ6QTQZuv8YIAmWBHO3A4NOVKbKYRddT1z6NoHUh6lMLFF/CntpMPK9OadFMumob9
	 K9fCHKSgiZ1DZS26j1dRzlscwJan5MpUzJKUqt5dbcoHxumeVU6I98IE7jGX5ZgMCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFoFZ638;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954D0606A336
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 14:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFoFZ638
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3ABC1F01569;
	Tue, 15 Dec 2026 14:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343258;
	bh=sDTixUnirDRiI8uNdNovCWGNpLQtFmvaqE/NNPIt7Lg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UFoFZ638yjTpef/X9bU5XbhSW4e8H72c+TV+89F0v2O4On2tS6oSda2cvYuREbUHe
	 rJnkS75FsLMCdLXmTzq7d/LzD/Jmi/KuE4KwG+iy+t+lady36ndPXUbpev4GEItuDY
	 R6XlS8kdtPhpWRFXxoMZjZQcdkVUjf6zuh7n0vNQOEczY9p4lHorkV9kJ5A1HBs84U
	 cspg006O1JRrUfNXDVLjzs49OhBedU2XnM5hO28Pg2Qkiyu/O0qFD1J5GV0b6C2URr
	 AlRZcjSx9CaRrHg1YeK4YY4cZk6RdOienJji1bqHdPGExtAoGP/aVar1Ql+ccxdcGC
	 8dOmhylcFDCwA==
Message-ID: <sashiko-outbox-270743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md/raid5: share the stripe_head slab caches between
 arrays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261215-feat-raid5-stripe-slab-v2-1-1c82143454e8@linux.dev>
References: <20261215-feat-raid5-stripe-slab-v2-1-1c82143454e8@linux.dev>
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
Date: Tue, 15 Dec 2026 14:00:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid5: raid5_init() error path omits
  raid5_destroy_stripe_caches()
--

commit 5b2e5b02337fc9adb9873a9fa88f29d15c3c2be8
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

md/raid5: share the stripe_head slab caches between arrays

This commit shares stripe_head slab caches across RAID4/5/6 arrays by
device count and defers destroying them until raid5_exit() on module
unload instead of tearing them down on array stop or reshape.

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index d52adf81065a7..26d5fd7e8dffc 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c

[ ... ]

> @@ -9415,6 +9461,7 @@ static void __exit raid5_exit(void)
>  	unregister_md_submodule(&raid4_personality.head);
>  	cpuhp_remove_multi_state(CPUHP_MD_RAID5_PREPARE);
>  	destroy_workqueue(raid5_wq);
> +	raid5_destroy_stripe_caches();
>  }
> =20
>  module_init(raid5_init);

[Severity: Low]
Can raid5_init() leak entries on raid5_stripe_caches if a later
register_md_submodule() call fails?

raid5_init() registers raid6, raid5, and raid4 personalities one by one.
Because try_module_get() in get_pers() succeeds while the module is
still initializing, a concurrent md_run() can bind to an earlier
personality and populate raid5_stripe_caches.

If a later register_md_submodule() fails, raid5_init() unwinds without
calling raid5_destroy_stripe_caches(), and do_init_module() skips
raid5_exit() on error.  That leaks the raid5_stripe_cache wrappers and
their kmem_cache instances permanently.

Calling raid5_destroy_stripe_caches() after destroy_workqueue(raid5_wq)
in the raid5_init() error path would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat-raid5=
-stripe-slab-v2-1-1c82143454e8@linux.dev?part=3D1
