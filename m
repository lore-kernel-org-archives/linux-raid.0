Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256991;
	b=VNsfENDOPtrmCyxlUPKBzw9eEAJb+/9fbXPJNUOAW/LIXvBexH1CsOlcuGTSh7P8Z3Sb
	 XkEQmjwGXLw359huOwi7Fo8G/9wvKSEgX+Vgxkx13gF7MjVttFufxYX+wa7G48ATZHfts
	 rsQq/qBMcyeyOy495jj0Z4+cb8RKFpcNN8pnpmIuNykJvmwht4+qzu9PHyfMo3D04waQ5
	 w9ZoA3acSIQ1GQgiQZ1uHzPy0eZTmEEBqP33xw+s/idnUgSXhcHF10kiq0zDbAnq9Topj
	 MRNZ7SoEurNASGluWcgno93IXA2XsEiUFrACQ4/pyyyTnChrYzkrq6vaHda96LXMqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DIgTPoe9nsdwLPRojIEKYKaypKpuviDt8JBkSY3fb4M=;
	b=w5Ch4i9R7BrKAV7fQh4Fg1UrILq4jhXM/whYlGGiD8CaGW6n36wuaNsFrDuRRxRrE0xB
	 dgKMwrVRcetg2M61GbSKPIjmQUKysR8pXhk03xMVpADbXIUM4+pBwFBo1rjYTLwFaPYp2
	 GW+LzMh9wBvtP3Q8NfS8NyN6ISjfxTgHcDz/zXu2A8vkn2MioQnY6M5xRAmyBOCpQETrb
	 jXtk7Z9Xcqrcd1RqpOfdAMBuplyYIDq5oLwxf1sLd1YyQ1c8brkZlEug4fpPcS2E2DfAh
	 f60uKvnxlepULmDI6aOV5kQi7l0aMw3Fohx/wiX9fot2/RIPeVN6/b6QvlZBxUGB3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RISfTeti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC93606A327
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 14:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RISfTeti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250641F01569;
	Mon, 14 Dec 2026 14:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256991;
	bh=DIgTPoe9nsdwLPRojIEKYKaypKpuviDt8JBkSY3fb4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RISfTetinedxIL+8NmePsPtT/4QBZnqjjluT0P65Tmj+ru4qEYC/g3d8TvMXgetnc
	 PtAiceisyEgTs9dFkqTfkQYKRx6V55Np6kE4BrsE5Ju3IcffGW83Ks18ycvkzXUOQu
	 w7vS02a8A0bXdsz84EOIaRRLbQXpX83sHvxvNR1A2bf+GNI+ld7c1m2INyZxOOYhg7
	 4604yz5AwJYC0GXrsLIjK9GZmo/BdXD5uP2ZlQ5tcQKGD3TK0IUbZFlqr3lbOYz5Ae
	 x6PaJ8tq5ZxxV0DmemfhS4jDf8PARyON/ZAvVb1PLng8Gb1adQwtP2/wexJhyjIdM/
	 8rqM8o5s1Xeug==
Message-ID: <sashiko-outbox-268662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid5: share the stripe_head slab caches between
 arrays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261214-feat-raid5-stripe-slab-v1-1-90726e6aa2f1@linux.dev>
References: <20261214-feat-raid5-stripe-slab-v1-1-90726e6aa2f1@linux.dev>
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
Date: Mon, 14 Dec 2026 14:03:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] md/raid5: reclaim deadlock in raid5_get_stripe_cache()
- [Low] md/raid5: stale two-cache-names comment left in struct r5conf
--

commit f8bef0e732be0c654fc9d165c9881758ca0cb8cf
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

md/raid5: share the stripe_head slab caches between arrays

This commit replaces the per-array stripe_head slab caches with shared
global caches keyed by device count, kept until module unload so that
stopping or reshaping an array avoids calling kmem_cache_destroy().

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index d52adf81065a7..3d40bc912ce16 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -2417,24 +2417,69 @@ static int grow_one_stripe(struct r5conf *conf, g=
fp_t gfp)
[ ... ]
> +static struct kmem_cache *raid5_get_stripe_cache(int devs)
> +{
> +	struct raid5_stripe_cache *sc;
> +	struct kmem_cache *cache =3D NULL;
> +	char name[32];
> +
> +	mutex_lock(&raid5_stripe_caches_lock);
> +	list_for_each_entry(sc, &raid5_stripe_caches, list) {
> +		if (sc->devs =3D=3D devs) {
> +			cache =3D sc->cache;
> +			goto out;
> +		}
> +	}
> +
> +	sc =3D kmalloc_obj(*sc);
> +	if (!sc)
> +		goto out;
> +	snprintf(name, sizeof(name), "raid5_stripe-%d", devs);
> +	sc->cache =3D kmem_cache_create(name,
> +				      struct_size_t(struct stripe_head, dev, devs),
> +				      0, 0, NULL);

[Severity: Medium]
Can holding raid5_stripe_caches_lock across GFP_KERNEL allocations cause a
reclaim deadlock?

Callers such as raid5_store_stripe_size() suspend an array with
mddev_suspend_and_lock() and enter memalloc_noio_save() before calling
grow_stripes() -> raid5_get_stripe_cache(), which acquires
raid5_stripe_caches_lock even on a cache hit.  Meanwhile, a caller on
another array without memalloc_noio_save() (such as raid5_run() ->
setup_conf() -> grow_stripes()) can hold raid5_stripe_caches_lock on a
cache miss while kmalloc_obj() or kmem_cache_create() enters direct
reclaim:

CPU0 (Array A)                    CPU1 (Array B)
----                              ----
raid5_store_stripe_size()         raid5_run()
  mddev_suspend_and_lock(A)         ... -> raid5_get_stripe_cache()
  memalloc_noio_save()                mutex_lock(&raid5_stripe_caches_lock)
  ... -> raid5_get_stripe_cache()     kmem_cache_create() [GFP_KERNEL]
                                        <direct reclaim I/O to A>
                                          md_handle_request(A)
                                            wait_event(!is_suspended(A))
    mutex_lock(&raid5_stripe_caches_lock)
      <-- ABBA deadlock

Both administrative threads then hang permanently, and the suspended array
remains blocked for all incoming non-REQ_NOWAIT I/O.

Wrapping the allocations under raid5_stripe_caches_lock with
memalloc_noio_save() / memalloc_noio_restore() would prevent direct
reclaim I/O while the mutex is held.

[ ... ]

> diff --git a/drivers/md/raid5.h b/drivers/md/raid5.h
> index 94b3e2c947ba9..76f255e0bcf08 100644
> --- a/drivers/md/raid5.h
> +++ b/drivers/md/raid5.h
> @@ -628,8 +628,6 @@ struct r5conf {
>  	/* unfortunately we need two cache names as we temporarily have
>  	 * two caches.
>  	 */
> -	int			active_name;
> -	char			cache_name[2][48];
>  	struct kmem_cache	*slab_cache; /* for allocating stripes */

[Severity: Low]
This comment about two cache names is now stale after removing
active_name and cache_name[] and can be removed as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-raid5=
-stripe-slab-v1-1-90726e6aa2f1@linux.dev?part=3D1
