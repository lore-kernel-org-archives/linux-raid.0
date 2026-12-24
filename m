Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106331;
	b=ZmMMJL90fY7IVk6juPFlBowRtkrEZd6JFDL6Jpr1AOyWN/9Q+uJVC3MCgvjNgUEcIfT0
	 w0Vd2NpTBqE5nqSJ5LsFNpgnSapu53tiDE2dk1UWcTDqrgNfCm57kovdG9HIypWva72og
	 FYy3xYGVyCdncgdqiPFhufcQjBK/uFBxG2pe77PorVOWNDwRN2TonAfJ6tPLwlF8BAJUm
	 0kW/JkzQDnTFycjSBqZCyBOaMgJHVYopiy4jgUIX3VURUO0lu7Pd02DHpimslKFtfCAJ2
	 zzxJqPW2iCr+vy2Z/EIElphyyP+OO22apKtf6DWw4vrd/MKqVlDNYNfiJOMnKdrogng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OQA9w4EDSz9eEqpN9GfwU6gG3QeScUZSmtvlVx5VzzE=;
	b=WkHpWGCJ+bGj5He23ryMyTUmr75slsGEocACjBwMM0lwX3XiSNyx5+q//vgiAEB0QTaH
	 YXPXvZF/lz9hYC+ZoaB/eyGLy4K9hAGdOmh3PP0SsF7dZUxsBO1vWtFO1aZ+cripWh/LG
	 XHZi4Z1mzI7Vbd0GNdOG90/iUmLqrqEWD4DGGSvooWywoE3aI2SCpCVKKkEJvusjeOTkm
	 2NXWSKFGIFBxYa9+MQMxo+DSLr340HTKQ1bv9UtwIA+5p+GEodwCwytgMrnhfkO92Gw7M
	 hulHb/BGMWiXP3jR3SBsdI18y9B8yQmQDCKu0MCVbjx8UwiDAYmErdonz4PSGYxsE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJuw3zBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D49B606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJuw3zBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED36F1F000D9;
	Thu, 24 Dec 2026 09:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106331;
	bh=OQA9w4EDSz9eEqpN9GfwU6gG3QeScUZSmtvlVx5VzzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJuw3zBPRpdFQlVc1Y065VZjHcDg5k7D0UZnId7sFo9iZp0PHWIwQG9TQHG9vYoWg
	 BXU7yEUsdaBNwUVvauW4VPkQOhsl0vTP8f0iBE81ymsdjovjmyJF8/3sLJtQqrUy5F
	 lOuTXQc9yBGI9S2GTympHTYedGa6ZxM6QA4TIfVhKAPd4sJTfmC1cAAKipC0kmV2Ed
	 0e2UUuqkCix3WcfkOsU+kF+PBjPGcESChxlhGee0W5nQWhvGqOuOtuW1NVO6YAT7fZ
	 kzgK4Ues2swW+/tTEqR+ggZB1IfPaMK/5P2L1cV0VTj8f44rrobZzD/O+0kY2jYWQd
	 VpY/SFXQErm2g==
Message-ID: <sashiko-outbox-287169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] md/raid5-ppl: check entries_count when loading a
 PPL header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Scott Moeller" <disclosure@exposition.systems>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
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
Date: Thu, 24 Dec 2026 09:58:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid5-ppl: ppl_conf->signature clobbered before
  entries_count check
--

commit f4d17c87d25395fa713afc542086f84ba48a9ddd
Author: Scott Moeller <disclosure@exposition.systems>

md/raid5-ppl: check entries_count when loading a PPL header

This commit validates pplhdr->entries_count against PPL_HDR_MAX_ENTRIES in
ppl_load_distributed(), rolling back to prev_pplhdr when the count is out of
range.

> diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
> index 9dc3e5ee80309..4638141a54b65 100644
> --- a/drivers/md/raid5-ppl.c
> +++ b/drivers/md/raid5-ppl.c
> @@ -1131,6 +1131,15 @@ static int ppl_load_distributed(struct ppl_log *lo=
g)
>  			break;
>  		}
> =20
> +		if (le32_to_cpu(pplhdr->entries_count) > PPL_HDR_MAX_ENTRIES) {
> +			pr_debug("%s: invalid ppl entries_count: %u (offset: %llu)\n",
> +				 __func__, le32_to_cpu(pplhdr->entries_count),
> +				 (unsigned long long)pplhdr_offset);
> +			pplhdr =3D prev_pplhdr;
> +			pplhdr_offset =3D prev_pplhdr_offset;
> +			break;
> +		}

[Severity: Medium]
For external metadata arrays, can a rejected header still overwrite
ppl_conf->signature before this check runs?

Right above this hunk, the mddev->external branch assigns
ppl_conf->signature =3D signature from the candidate header.  If a header h=
as a
valid checksum, a different signature, and an out-of-range entries_count,
rolling back to prev_pplhdr leaves ppl_conf->signature clobbered.

ppl_write_empty_header() then writes the rejected signature to disk, and
ppl_load() fails with -EINVAL on the signature mismatch across member drives
instead of ignoring the header like a bad checksum.

Moving the entries_count check right after the checksum check, before stori=
ng
ppl_conf->signature, would match the bad-checksum path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PVGPbcZciVcvvw7C07T=
G8NvsEab6emF1M37W@exposition.systems?part=3D3
