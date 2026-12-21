Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843746;
	b=UO4D804EVKZeYkTKmnuoRkETnIDbBXZtttwJunPEBJbSwLqnjyDR0I41LUyQBWOqGEP9
	 nXGc7UmtpOsbe4a8Qrh8im0xfmGdqDQhfPmqBqZCtP4Xa8HaHqVZ7H+qamcoMXaKTGGLw
	 byIpmAM7uGKZbKVXN1EweOLnroYtXWWNfMQIhxAWeagJl4QLrGMuBZJp5nIdPb2Ig1mWR
	 LT90yEszgRPf5rTBhzcyV375gqWzq9F3EhILQ40s2n8nHoz1hjwzvuHpowltlhmqL9O5R
	 KDEPhbhkpKD4opzxvsJZyJjaHoYusJeLDm4j0nMXpT7374DSHCWibb4RxZ4LPw8OItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4XNHjKjDCgNcr773kmezt4qyyG/m79YfJ1cyEWY+QFc=;
	b=RvwQ4w6UIJEnromsShU20A1KdqzFq0PR+UGBN2brknV5ffhSNAfpjTaPPLYBumloYdAt
	 /k8Ih6kWKXc4zqY9DkWO8bMEoGYPVx7RfmdNTIZh/7k0/2vGVgx4UDUIllMnADe9rkYh6
	 7xq/k20THRRE1YLMLTjMixMzxeoidCKz81yuNu+ZVERow4DE3qyZTbP5MAQ0PkfzrXpp9
	 pRnqbmyEfZAGaQwMribux0hI9DHdcFTErCaSLnj40vxQKcg3TOs2KJ+Ry6VJX4JtPkXZt
	 iDIOS3SOyPRLlJdSXc8UMvTK6oVedHqSgp7TmFdKhD19DChMU1bZHEONTt2G9SlqgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8Kcmmuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6B2606A31A
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 09:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8Kcmmuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD8C1F000D9;
	Mon, 21 Dec 2026 09:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843746;
	bh=4XNHjKjDCgNcr773kmezt4qyyG/m79YfJ1cyEWY+QFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8KcmmuhapTXAdV8C6S0cg+gO+PxdleHhU32ulDsyfnZfQQ7uRs/co29V4qk131m1
	 hFDyKl+cuArjjgqutp5lE35uzAA7TJ9GqRUrJkbUdCqQW2yZFrAD82lt6D0xUaOf2N
	 KVa16GMZN0b7ODwmj5DM9cprR+yYI0s59qPDUSgO2BO5qXrXWLgeT1bpmlPBT06Tkz
	 m86C5T2pBfkvZXq6d7IoDsxy+1Dix8/Aaz6A0EP6PxBKGZrBNJXR1Sk/SMwrF3Lq8t
	 P5CB+yvphMy6uItnJ6NK7bmamixzJKVFYWaANXRaw/gQScJ+XJgX91jOYW8eX92yt9
	 HNPql6HZ1rmmw==
Message-ID: <sashiko-outbox-281302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/4] md/bitmap: keep dirty bits of a degraded
 non-persistent array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoshinori Sato" <yoshinori.sato@nifty.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261221085306.106606-4-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
 <20261221085306.106606-4-yoshinori.sato@nifty.com>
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
Date: Mon, 21 Dec 2026 09:02:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/bitmap: missing Fixes trailer for bitmap_load() bug fix
--

commit 1757acc213f16175fe6190052cbc5f0fca3fc7d4
Author: Yoshinori Sato <yoshinori.sato@nifty.com>

> md/bitmap: keep dirty bits of a degraded non-persistent array
>
> When an array has no persistent metadata (e.g. one created with mdadm
> --build), mddev->events restarts from 0 on every start, so comparing it
> with bitmap->events_cleared saved by the previous run is meaningless.
> bitmap_load() uses that comparison to decide that no dirty bits need to
> be kept when a degraded array is started, and as a result the dirty bits
> are lost over a stop/start and a missing device that is re-added later
> cannot be resynced using the bitmap.
>
> Only compare the counters when the array has persistent metadata.
>
> Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>

[Severity: Low]
This looks like a bug fix for the unguarded events_cleared =3D=3D events
check in bitmap_load().  Should this include:

  Fixes: 6a07997fc34a ("[PATCH] md: improve handling of bitmap initialisati=
on.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221085306.1066=
06-1-yoshinori.sato@nifty.com?part=3D3
