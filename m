Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512543;
	b=dqGAEwvXN/9geAykDPaUlUVhj46QP9HLYEzGZL35K+pB8yZjDIEJgq3tOIYM0Qrqu/6n
	 5p8zRu+nsn7QrlSyDXUmDZDCvAmUUAH01NA3tz2WBwm4Nl7iJrapQN9JbVostLakuSPhT
	 171U+F6QUiEFqBous8iKTW6N5HiPDKhC6aNirM4K2m4LqVp443MISJYT2xIi9yTEwg5mV
	 25Jrey8S11D+7df7helRIs3aRaBxe/CIvXcKAlpS7bXq1xzOavEUyycJoQaPAkdvjBlaX
	 LLXZSBH/yazu7smyPbJ9mlKl/RsUnxUiQD3Wb7ApPSIGaus5ieRY1yXpuaxfpyDuyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sylDxoinYaSRpL9EJyJBoDjIUgIprt37wqUIFkwmRj8=;
	b=gRvvZIDTIznIq+rNg91FzHhx0kHgG1uB0I42HUf2lnqYXU0ZXTwWcH6n46yUKhLL+izj
	 17X/V+S2a1fuKcj4unzjKQ4wW3WMGXt9jII2oxpneGV9wp0sRdlAfGGLBrlkZXChgJJ5E
	 5Wtx9jyH3fZUMUnBysQf2nxzFRcmE83fM3waTcP77y5uDyYZySTGoZcoHexThZx4Zkdx4
	 aJqyBhr5zpHcvp+qTppLmTowXp+u4P9y0CN4kMnFNqeEcSgJnYemNAhnCmjPRSh0KWKsW
	 ba2O55JNN1L1HBN3G7WaoroPkvKuNMhGkbVQwOd1OvW3RjpAfo8bjp/zk0Q0UXlt1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/LhSVKj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A90606A68D
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 02:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/LhSVKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E473A1F000D9;
	Tue, 29 Dec 2026 02:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512543;
	bh=sylDxoinYaSRpL9EJyJBoDjIUgIprt37wqUIFkwmRj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/LhSVKjNwf15gcbO5sklzs9FKQBkvjjLNHu+D0tVk4rJxyKDltGohfSxhHWnWgh+
	 3raktg046G7DGHkh35fDrEExbfuaCHVPgo1pDOP1PTrrMhvw0GU7IYjexgYbHt3DgB
	 nZT5Ba5VZWUDRcOV2j3p01FunTXykcxQXemojqh1WNui+c4l8AF+bj6aADujrmfFWR
	 OakTUieUr9Y6aCTSY9VmoNfhDzB3MorLrQvUXeyUrxb4+lh3wRhniIFQ8ePOiSTSVD
	 tg9mrM6qBd/BMTzqhzABfC/iPE61/3WW7+tiyhCR3FAe7gVqO3p8kqoYQR1TuIuc1/
	 0hX8piMnTGJJA==
Message-ID: <sashiko-outbox-291113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/14] md/raid5-ppl: fix wrong device sector for PPL
 IO during reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261229022432.3438712-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
 <20261229022432.3438712-1-dayou5941@163.com>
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
Date: Tue, 29 Dec 2026 02:49:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid5-ppl: redundant data_offset subtract-and-add in
  sync_page_io_at()
--

commit c67f967ed148443661c27c1cee26336ed6437cf2
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid5-ppl: fix wrong device sector for PPL IO during reshape

This commit switches PPL header and partial parity IO in raid5-ppl from
sync_page_io() to sync_page_io_at() with rdev->data_offset so that
configured reshapes do not redirect PPL IO to rdev->new_data_offset.

> diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
> index 2e459d4c65e51..377cc47407549 100644
> --- a/drivers/md/raid5-ppl.c
> +++ b/drivers/md/raid5-ppl.c
> @@ -905,10 +905,10 @@ static int ppl_recover_entry(struct ppl_log *log, s=
truct ppl_header_entry *e,
>  			pr_debug("%s:%*s reading pp disk sector %llu\n",
>  				 __func__, indent, "",
>  				 (unsigned long long)(ppl_sector + i));
> -			if (!sync_page_io(log->rdev,
> -					ppl_sector - log->rdev->data_offset + i,
> -					block_size, page2, REQ_OP_READ,
> -					false)) {
> +			if (!sync_page_io_at(log->rdev,
> +					     ppl_sector - log->rdev->data_offset + i,
> +					     block_size, page2, REQ_OP_READ,
> +					     log->rdev->data_offset)) {
>  				pr_debug("%s:%*s read failed!\n", __func__,
>  					 indent, "");
>  				md_error(mddev, log->rdev);

[Severity: Low]
Can this pass ppl_sector + i with 0 as the data_offset argument instead
of subtracting log->rdev->data_offset and passing it back?

__sync_page_io() simply computes bio.bi_iter.bi_sector =3D sector +
data_offset, so subtracting data_offset only triggers an unsigned
sector_t underflow when ppl.sector < data_offset and wraps back to the
same sector.  The same applies to the calls in ppl_recover(),
ppl_write_empty_header(), and ppl_load_distributed().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229021733.3418=
651-1-dayou5941@163.com?part=3D11
