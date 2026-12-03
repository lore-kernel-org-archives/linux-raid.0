Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328737;
	b=diWb71dXRX5X+c8F2JtXYxRnwtVH6JXKw924jdYuu7q+P9cCkcj3UqC9sNH2t5d6sy1s
	 GpXw0ZOf9nFPuZp+SBF1UdFEM0aQ91QYwEL5mw4CeKQpLb0hK5eT1ZSv9LxhkSQWs60aw
	 molOsyxvcqxwTH5SKqSSFWSil9f/YX5HpkXiRpeMBcaSe3Q3TXqC1syaYhZjPaZ2qPhX+
	 PvbR78WFzl+fTccmK1dUzsoQEI6hTZKPoHvUlLrN+K90HOd4saXcBYu8Hm2mQbMBvk0zY
	 2yPF242hMaASA6qxHof4K1r76r16dTklBswU5jhcJEfuHVKlH3fr/qVRp8T47uVnrtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6X59gIHQ5e8Q5bAP2vX2NkjehNC5lypRNNyuBzKQDUE=;
	b=ll0pv2PWrbK66t1N6KaQyADpjM88nKAW+FT+jSvLLzb8q7r2gfE2yB1B4tV/VEkL/UOT
	 DdLh53hYTY69z6Xxsq4aVl36aua9WV5fzWr+jsdzURZZsWvnnnKKR/ydXC6Z/eFEzVh79
	 /Clkbydp1SZk3xqWJUrp9zIQlJxVIdyyqzaMUKKWZUKukaQTQvMVCWF7bqtkqpptxFYYL
	 Yg/diNNqUIkQtV0fqLz8BwXrPL0XNIYpRO95SY3SQZW6+l/thlz03Y1gDTVscKxSt1VHq
	 XoQYsgwvuNkv6JAltoUUreyhdbyY9im+LLxqvGocUwzx0uq/VTIPebeY4c7uKZOj8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSXujelb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA09606A32C
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 20:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSXujelb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275941F000CE;
	Thu,  3 Dec 2026 20:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328737;
	bh=6X59gIHQ5e8Q5bAP2vX2NkjehNC5lypRNNyuBzKQDUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSXujelbRzN8dud8VQw3IHleFFfKsyXsphIoFdmTntVjtwzERQPXS9CxSZ3140LBU
	 Y7UlrIF1Dcy2pSv6qjg9bOAw82nDe4Aq+1KDNPGD7L0fHil4me/maMGbAKDc3iOqRl
	 1rMDsLQdiWM8P9VZhkQMpz9huP95HgDiqOJ6jiMcF1t/Wmb65YADpbTMjbOHhnNDw3
	 ykczhfbz/e+vqSSJY5jdrosbDtnD86DwEBBBMsFYuv3PQ92MVRUYvlVdsYXOiCycaJ
	 jk+s/9hpnUp6saaFGz44H+z6FTj09gRGhrzeFwGw5LsF57AB7Bz7kur7b7SyWPgjlY
	 sA8zxqBCftf1A==
Message-ID: <sashiko-outbox-248600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md: validate v1 dev_number while loading superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <179632352675.3850376.17102584105921885328@skku.edu>
References: <179632352675.3850376.17102584105921885328@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:12:16 +0000
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: super_1_load() mutates rdev before rejecting invalid
  dev_number
--

commit a0eec6cd1d25c6793206a833b9ec2bf2f91c3491
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

md: validate v1 dev_number while loading superblock

This commit checks that sb->dev_number is less than sb->max_dev in
super_1_load() before assigning rdev->desc_nr, returning -EINVAL if it is
out of range.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 47da9edc1c606..27b0fedfbec87 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -1913,8 +1913,10 @@ static int super_1_load(struct md_rdev *rdev, stru=
ct md_rdev *refdev, int minor_
>  	    && rdev->new_data_offset < sb_start + (rdev->sb_size/512))
>  		return -EINVAL;
> =20
> -	rdev->desc_nr =3D le32_to_cpu(sb->dev_number);
> +	if (le32_to_cpu(sb->dev_number) >=3D le32_to_cpu(sb->max_dev))
> +		return -EINVAL;
> =20
> +	rdev->desc_nr =3D le32_to_cpu(sb->dev_number);

[Severity: Medium]
Should this check happen before super_1_load() overwrites rdev fields?

Earlier in super_1_load(), rdev->data_offset, rdev->new_data_offset, and
rdev->sb_size are already updated from the incoming superblock.  In cluster=
ed
md, process_metadata_update() -> md_reload_sb() -> read_rdev() reloads a li=
ve
member and only restores rdev->sb_page and rdev->sb_loaded on error.

If the rejected superblock had a different data_offset or smaller max_dev,
subsequent bios use the overwritten data_offset and later super_1_sync()
writes can use an rdev->sb_size inconsistent with the restored superblock.
Moving this check alongside the max_dev header check avoids mutating rdev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179632352675.385037=
6.17102584105921885328@skku.edu?part=3D1
