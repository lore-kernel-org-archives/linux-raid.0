Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106500;
	b=fuw7o29XSXVmEYIBc/ZnnWKMwqeWzOusDuaoQvsVfmoNBYvUXhPzGlsHZY8jXrmvGjFA
	 aIDsWqNj+26tfS79kgNZ+GVRPQWsDMpn6KzdNub1vmf5k+d1zBXtjjpJtGI/Td15YX27c
	 yUjIiq55ATTIOdqyAlYx+gu2OfXluBJI0sMVr4MX+sI9Gmrfe0LeUgxdv9qWzmACuHGjc
	 4gsOZckkrcwU2zL8Hsby9sVmQbtaKLwe4tOKVq9c7Am6tf4LCKlh04Y+Hh8I31gYMvK4Y
	 Hwsfl1iep/yT/oi47hEpsj4XvR6BUNOIVNtL7jVWE7uYsCTYTX41vyBDs9d+iytcTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vhkBsIWVigA4GdSORL6jEpWeVTsBonfst7fFNOENBA=;
	b=YPMyBHezNt0lLFBpptG8fJbGxIXdLCuFsHwx5FpjfNvLd8Q5l0iQVUpSi3Uvt3Gp7Mr+
	 kqTanlmPgVnHUMHZYVAyWptKRvez0xQdtcOTkQMR2AjbGZnMsjyVKUPcqTMHGQ+zlBFuM
	 bCKg+Uh0eRw3V5o0GdZIKYGsI3H3HEUE+nUMxYZ4Zg0NnR7mozSomycXnT6U+mgn5eWi9
	 Aw5q8BY4C3IrLely+KS35BlyMqIy7G7/mcnTutFdU6mlxlNb9ab9oaiD2uW8X9iBWUMFh
	 qzQpnOBUy+dASzEj4DtoWV1y4Qx2f6iDtf+zn95u6FzBXxUazjGdywXL0QjXMJZotOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOf50lpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5757606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 10:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOf50lpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2BC1F000D9;
	Thu, 24 Dec 2026 10:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106500;
	bh=/vhkBsIWVigA4GdSORL6jEpWeVTsBonfst7fFNOENBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOf50lpe5EtbEc7wUKxIDgCPZp574W/MxW26qxaXBcUB3r5H1nmSBnGFr/TsrRcl1
	 SLaTabcfSbo9YRtjiCZoHOzZMTsEJWeNlyCln36yw9prct/yp9E4NE3jB0lTE0KIca
	 x3nKb4lJZIlt5LJS+Y46b+X59loCcmgsfBKzaAYuD8Mw3GlpbZFRa7y+Ohh8xcGQU4
	 f8z1HIhHu3oUQFFvC+2G5N0CKv9Ci/x/KLDUElOKRWxCNWw2bbSIifjPGFVW32yKQE
	 ihBwZI1j2PMYq5P/TiORMamJ1CC2/yB+xQ0xhVOflj6siVU4FVJkPio9z8pXEmlgIt
	 4q0D0IdQRJFiQ==
Message-ID: <sashiko-outbox-287171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] md/raid5-ppl: don't start the array if the old PPLs
 can't be cleared
Reply-To: sashiko-reviews@lists.linux.dev
To: "Scott Moeller" <disclosure@exposition.systems>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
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
Date: Thu, 24 Dec 2026 10:01:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid5-ppl: ppl_write_empty_header() breaks RO startup with
  -EPERM
--

commit 3dfa9cf9db5602b16a388b20c9a7e80ca16d4b5b
Author: Scott Moeller <disclosure@exposition.systems>

md/raid5-ppl: don't start the array if the old PPLs can't be cleared

This commit checks the return value of blkdev_issue_zeroout() in
ppl_write_empty_header(), calling md_error() and returning the error instead
of continuing.

> diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
> index c9bd1e1c96ee0..9dc3e5ee80309 100644
> --- a/drivers/md/raid5-ppl.c
> +++ b/drivers/md/raid5-ppl.c
> @@ -1040,8 +1040,12 @@ static int ppl_write_empty_header(struct ppl_log *=
log)
> =20
>  	pplhdr =3D page_address(page);
>  	/* zero out PPL space to avoid collision with old PPLs */
> -	blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
> -			    log->rdev->ppl.size, GFP_NOIO, 0);
> +	ret =3D blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
> +				   log->rdev->ppl.size, GFP_NOIO, 0);
> +	if (ret) {
> +		md_error(rdev->mddev, rdev);
> +		goto out;
> +	}

[Severity: Medium]
Can this break starting a RAID5-PPL array when a member device is read-only?

md_run() allows starting an array with read-only member devices by switching
mddev->ro to MD_RDONLY before calling pers->run().  From there,
ppl_load_distributed() unconditionally calls ppl_write_empty_header() when
!mddev->pers without checking mddev->ro or bdev_read_only(rdev->bdev).

blkdev_issue_zeroout() returns -EPERM whenever bdev_read_only(bdev) is true.
Previously that error was ignored and sync_page_io() still allowed read-only
startup to proceed; propagating it now calls md_error() and aborts array
startup with -EPERM.

Should ppl_load_distributed() skip ppl_write_empty_header() when
mddev->ro =3D=3D MD_RDONLY?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PVGPbcZciVcvvw7C07T=
G8NvsEab6emF1M37W@exposition.systems?part=3D2
