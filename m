Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843590;
	b=ZrgrvwOr6sCHFBe0dHlJeOYAMEeV8L2bgVArooSWKgKqqh6zqEjBhw+W6IRnfZm3o3hS
	 UH9+b/Rt7D8L0z/3QsWG8clbTdzsIn5yLmb78+jv53Vp1qq66sTru2n25B5sRwwQ6v0T5
	 NLa3gRnwLkiOJltIj2HWeiyBgu2LTdOhvyR1MON7dL79VqsqCcaN5sJ8uYrz7W2LcAVjo
	 1+9e3ezZgwGZPtcqGvRWm8GNcp6Vr4Ipg0jMp/+iYLlh8/rjbPdl6NY/TvVQHcZZjXe0H
	 YZBglp7qJ1ET4fWsIuaBXt0l7xuSLRYRWhbvMmpaLoAAW9v3U/c87N0vv4ulPyFUuPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVq/U3c3/ZpaS5HHq+LCZ/9Cz8uAJXmFxAQ5vUPRyqo=;
	b=1pztbw82ZzatI+mezy697Ps8Qk9b5MZtuJMDhFvQ1fc6MKJhQJ942RlLOl+TsFAlwH3A
	 K/wh95bg2dtOFJ+4XEafU/CqY0eBY4zc0cQ4jdnXNmfMwXV7nR8H8p1BFGUGHzRYqGfEh
	 TpXAhH7LOpdEXfH9ZHtwdV1SKdacEBvRIFOsAZuQGuiDVk9cL3jjyhGZypL4TXM7YaxMn
	 MB90WY2pkr0qm6Y3CmRk7WD0SqEDd23JnF+Xvppgdsc0MzK/TSimEuD58wLQtY7l09cvY
	 xSMQOpZOusY5jxW0GQ9lsOfB+dWWNBpFQyeFZx+Ezqa46TaiJuWTLKCjUrrtOst/sMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCHgQoSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29F5606A33D
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCHgQoSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5912D1F000D9;
	Mon, 21 Dec 2026 08:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843590;
	bh=qVq/U3c3/ZpaS5HHq+LCZ/9Cz8uAJXmFxAQ5vUPRyqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCHgQoSvZENih0SnEpEi+OlL3ZgdyhCS4GKckE05G7KzKiAHTENLHUYUhdVTILJUI
	 hRvY3ayyiq9LVqAWz3HXin6SXdVu359FCDlYlVaW0EUOar1h1sb08YpPttVAteb7Oh
	 53MCuXdNMva9qCoPI99UgaM1jgz3eOCAKcB56qo2LkdT5uvrG6/UtHuZN96MvSVUgv
	 ltB82KA7b3b9g5tp2PzVO41boT9m2lSKS1T3uddjEQrpjE4m1Gb9g2t+qLCcvWlfQv
	 VraLg8MctInfSNJgdVNzbIhQ3HsOFb6zRO6iA2TJ1pBjsYjyjNoUu4vopEgxuSnAX4
	 ylAVEQjBnlyeA==
Message-ID: <sashiko-outbox-281297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/4] Documentation: md: document the external
 bitmap device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoshinori Sato" <yoshinori.sato@nifty.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261221085306.106606-5-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
 <20261221085306.106606-5-yoshinori.sato@nifty.com>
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
Date: Mon, 21 Dec 2026 08:59:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: md: fix 3-space indentation of bitmap_dev breaking rst
  list
- [Low] docs: md: fix inaccurate claim about when bitmap/location exists
--

commit 769ae7bb462ad2e0de6299359272bdc8b84efc1b
Author: Yoshinori Sato <yoshinori.sato@nifty.com>

Documentation: md: document the external bitmap device

This commit documents the md/bitmap_dev sysfs attribute and the
dev:MAJ:MIN value for bitmap/location, including the userspace pairing
responsibility for arrays without persistent metadata.

> diff --git a/Documentation/admin-guide/md.rst b/Documentation/admin-guide=
/md.rst
> index 003fd34f73bcf..4125f49320db9 100644
> --- a/Documentation/admin-guide/md.rst
> +++ b/Documentation/admin-guide/md.rst
> @@ -400,6 +400,16 @@ All md devices contain:
>       llbitmap
>           The lockless internal bitmap
>=20
> +   bitmap_dev

[Severity: Low]
Should bitmap_dev be indented by two spaces instead of three?

Sibling attributes like bitmap_type use two leading spaces.  Dedenting
from the five-space nested list above to three spaces triggers an
unexpected-unindent warning in Sphinx and nests bitmap_dev in a
blockquote instead of rendering it as a peer entry.

> +     [WO] Attach a bitmap device to an array that is not yet running,
> +     in the form ``MAJ:MIN``.  ``bitmap/location`` does not exist until
> +     a bitmap has been created, so this is the only way to configure a
> +     bitmap device before the array is started.  Writing fails with

[Severity: Low]
Is it accurate to say bitmap/location does not exist until a bitmap has
been created?

When md_run() starts an array without a bitmap, md_bitmap_set_none()
registers bitmap_none_groups, which exposes bitmap/location (reading as
none) via md_bitmap_common_group.  It would be more accurate to say
bitmap/location does not exist until the array is started.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221085306.1066=
06-1-yoshinori.sato@nifty.com?part=3D4
