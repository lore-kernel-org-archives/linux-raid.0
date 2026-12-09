Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778415;
	b=qFk8gLOq4VFasjZi1Ykv99EGplOdkKc3vj7Nty6IgkXRxWr6hvmN9oL4lo54KScaHT2q
	 mFu+2bpR5Vn5x/RpdHh8wNxd4VUbwfLmfNXAiS5EKrkPEBs7zdxt+UR1fGER3fH+1lisc
	 lpwfA1Ha8E7WPdDhe6F9TuiPdFiJJMB1xajx+jU2mjj/dQQ5n9SmL7vxN154dk2Ra15Bm
	 djciCbiRyuBG9U479k8GsaWMHkNm//jsEOPyAt0zqGEBpybdt9NKwahaBIejjwU/khJfm
	 JeWOHXInBRtRv9xXefAmWVs+SZWcxJlGrP/AhdwIVNAjOj9ZAkdCoXEr6//tRpjjOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GnM4TCOs6EGoTFV3a8654DG/BOqrk57Uop5oOf/1fVc=;
	b=TQ0OmSggCC3ciP+Kfc3HLB8iDYBr3hGGHDBAm3hhJlPrL+uIwNt4YjXwEMcrM2bnDZMb
	 0FvGbqzxGA3tEljhaI9uSEliMZ4RFivjOzC9OKhl8pQBspAJumVIGyL0kxTksqXxiu/Gf
	 2LIqD+va0TJp6/ETP+zsQmxbkTtBU/if4ToTjbBN7r46tJh6VBZ2HWnmuflAQKt8NLJaH
	 xUkMGfcFSatAKBA+rCrt+b85KezqSfiw9sb7NjZAX43yS0LziOjve5cGsqL0igm0eeeYn
	 HfWD6Y6uxRJHCd9lLXMXioNQ1BbExcqGspn0yYDAh+nwG6kNltitpFJvaF3JM0ZaxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfsGFi8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAEA606A31D
	for <linux-raid@vger.kernel.org>; Wed,  9 Dec 2026 01:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfsGFi8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13FA1F00A11;
	Wed,  9 Dec 2026 01:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778414;
	bh=GnM4TCOs6EGoTFV3a8654DG/BOqrk57Uop5oOf/1fVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfsGFi8A9183ru0/pJ/ibPfO95gRESGHiesJPFY78dXk7ZXiWpZdsM75OlmpZCpAV
	 Bw+5lnP55Kw+QKWtWcA6niudhS7JjjdpRkesMAR/tQftiVzo7YIiQaYEj+N3cUbxK+
	 xH6bKv1ETjrPIoPV6SLcWrFY5d+MyjI6IzqHgrs+uQoHaFVSiCRSrXgIC8oaYfED9o
	 gS6l5NCh2QeEYJP1fYZ7RS10RwGm2KoAZoH9b9SH9U2DeGZGZK2NuNZgP+kENs2sDW
	 ALNj2068dKmYwiJjdBfm2JCl5t5r7tzS398C4nqrLr6zzg8MUYbBXiPkWHKsni5DT0
	 31/bRGbPUfjIw==
Message-ID: <sashiko-outbox-257756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid10: don't create an r10bio pool whose elements
 kmalloc can't serve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuai Liu" <847807867@qq.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <tencent_BDECC9A73581E10E88354FB4BBA748E7B00A@qq.com>
References: <6b154105.7375a9b9.1d867b.1105.GAE@google.com>
 <tencent_BDECC9A73581E10E88354FB4BBA748E7B00A@qq.com>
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
Date: Wed, 09 Dec 2026 01:06:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: create_r10bio_pool() bypasses and duplicates
  calc_r10bio_size()
--

commit 1a63cf6838a435a9cd69942b06aed2b6b5544356
Author: Shuai Liu <847807867@qq.com>

md/raid10: don't create an r10bio pool whose elements kmalloc can't serve

This commit rejects r10bio mempool creation in create_r10bio_pool() when the
computed element size exceeds KMALLOC_MAX_SIZE, computing the size in size_t
instead of int.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index 066c431544974..7603fd03247c3 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c
> @@ -110,7 +110,10 @@ static inline int calc_r10bio_size(unsigned int raid=
_disks)
> =20
>  static mempool_t *create_r10bio_pool(unsigned int raid_disks)
>  {
> -	int size =3D calc_r10bio_size(raid_disks);
> +	size_t size =3D offsetof(struct r10bio, devs[raid_disks]);
> +
> +	if (size > KMALLOC_MAX_SIZE)
> +		return NULL;
> =20
>  	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
>  }

[Severity: Low]
Could calc_r10bio_size() be updated to return size_t (for example using
struct_size_t()) and reused here instead of duplicating the calculation?

Bypassing calc_r10bio_size() duplicates the size formula across two
adjacent functions and leaves calc_r10bio_size() returning a truncated int
for its sole remaining caller, alloc_r10bio().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_BDECC9A7358=
1E10E88354FB4BBA748E7B00A@qq.com?part=3D1
