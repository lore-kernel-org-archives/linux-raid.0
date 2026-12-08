Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763213;
	b=sDKwILRPWX+FKlCvzWB6AA+1MpcblGegUZhpgogjt/0tGds8zIa1xN7xf5Cz5sTCL81z
	 TcGura/OqpXH8ilkb1vd8ULWD4izTLzvGpC2Zu1DOchzcvuYirlMou4fprCQotCrjOtv2
	 pFB+a7Qnan6SFMAqO+Aqys7KHVE3A73jhiJ5/0ViiKl4DwbsbgrwcoFj7djxZb0nkzRWp
	 8hJLPWRu8XZKh+hSJ1b5GVqpfOzzc11UVj33PScLmuufjNG3zhtLkK9U++fQ9cow4dqbl
	 wXVWs8Nzvh1CWlsL02CLN+ZB95xZweUm/y6p6SruxBo+AIQ8ZWq3mRX4TKbwv90xzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l14vRWxgbUZR2QzoxcMWhH9U7AUrXXYbVL9WCMomwRE=;
	b=lYCuuXIieAW4l1VeQQHnU51mooK/DF0qCPN+yv1O2V5nx9WpiGAHuUlkpKhS9JldjIcF
	 eM8c6JhIj2F/3jpXnEm0Zk0ftytE7hm1gfS83+ZV6fxSoFI2eZuh9qvxCz1EkR5ZBQgwM
	 ZkXOco7OIpm+F2a0rWRlff+vY7uu7rLdQF3EGWyXBlmQbWalOG99pv3oTenS8uVoBOyUs
	 we6JM2q2H0bLJo+UYR0TBYJK3PnRrtt59SLNALziM9unqqW71IHbXTKyUUFCydXHEOY1V
	 jUc3pOwV/sVJt55r/tv361eujKwoGXfVrdjhVVWBxyIc+XqhVqPCuOdJywvb/TCt3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuqLsG+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C24606A31D;
	Tue,  8 Dec 2026 20:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuqLsG+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9011F00936;
	Tue,  8 Dec 2026 20:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763213;
	bh=l14vRWxgbUZR2QzoxcMWhH9U7AUrXXYbVL9WCMomwRE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VuqLsG+8MF/912wOBk/oWmq1N3K7PeYZ2DEw8D6L4CzAZdftStG30IzTgaJamvIq3
	 R/e2AqiK0TzNUX+1Nbvyk7+Wu9j2YIC52LjcWvBA20SLVt+4V9PMHSc9KcJ8pqgybb
	 x+qMnjJlSHVPogXsH7+HytRnmuPIgK2n/yCw6CPj1Yni/eObp9kSf3jv2qhzDq9l1D
	 jWasOzdDXUNLvPgQxOFQiEUhOVQynlEO8FLtI6DKijnNc8A1KbcvPr8MORx9WJErc8
	 H7Yuv0SkvprV4CnSnKcvTHXv9CqKKFxhvcTWy8lvD3pAzuGvpjhDkwMdGOjoVfo9Qx
	 3op/Apklj2YVg==
Message-ID: <sashiko-outbox-257453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] crypto: remove async_tx framework
Reply-To: sashiko-reviews@lists.linux.dev
To: Frank.Li@oss.nxp.com, "Alasdair Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, "Song
 Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, "Xiao
 Ni" <xiao@kernel.org>, "Dan Williams" <djbw@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: dm-devel@lists.linux.dev, linux-raid@vger.kernel.org, linux-crypto@vger.kernel.org, "Anatolij
 Gustschin" <agust@denx.de>, "Saeed Bishara" <saeed@marvell.com>, "Rameshwar
 Prasad Sahu" <rsahu@apm.com>, "Thomas Petazzoni" <thomas.petazzoni@free-electrons.com>, "Anup
 Patel" <anup.patel@broadcom.com>, imx@lists.linux.dev, "Frank Li" <Frank.Li@nxp.com>, Frank.Li@kernel.org
In-Reply-To: <20261208-asycn_tx_remove-v2-4-5378f7c78431@nxp.com>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
 <20261208-asycn_tx_remove-v2-4-5378f7c78431@nxp.com>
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
Date: Tue, 08 Dec 2026 20:53:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] dmaengine: ppc4xx: deleting linux/async_tx.h breaks adma.c
  build
- [Low] crypto: dangling Kconfig references after deleting
  crypto/async_tx/Kconfig
- [Low] crypto: stale MAINTAINERS entry and dmaengine docs for deleted
  async_tx
--

commit 7e2522ca16f40aef2c25b9874fc129088c04bd55
Author: Frank Li <Frank.Li@nxp.com>

crypto: remove async_tx framework

This commit removes the async_tx framework, including crypto/async_tx/,
include/linux/async_tx.h, and Documentation/crypto/async-tx-api.rst.

> diff --git a/Documentation/crypto/async-tx-api.rst b/Documentation/crypto=
/async-tx-api.rst
> deleted file mode 100644
> index 49fcfc66314ac..0000000000000
> --- a/Documentation/crypto/async-tx-api.rst
> +++ /dev/null
> @@ -1,270 +0,0 @@
> -.. SPDX-License-Identifier: GPL-2.0
> -
> -=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> -Asynchronous Transfers/Transforms API
> -=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[Severity: Low]
Should the MAINTAINERS entry and dmaengine documentation references to
Documentation/crypto/async-tx-api.rst be removed as well?

The "ASYNCHRONOUS TRANSFERS/TRANSFORMS (IOAT) API" section in MAINTAINERS
still lists Documentation/crypto/async-tx-api.rst, crypto/async_tx/, and
include/linux/async_tx.h, all of which are deleted here, causing
scripts/get_maintainer.pl --self-test=3Dpatterns to fail.

Documentation/driver-api/dmaengine/client.rst and
Documentation/driver-api/dmaengine/provider.rst also still point readers
to Documentation/crypto/async-tx-api.rst.

[ ... ]

> diff --git a/crypto/async_tx/Kconfig b/crypto/async_tx/Kconfig
> deleted file mode 100644
> index 89bafa2efc300..0000000000000
> --- a/crypto/async_tx/Kconfig
> +++ /dev/null
> @@ -1,28 +0,0 @@
> -# SPDX-License-Identifier: GPL-2.0
> -config ASYNC_CORE
> -	tristate
> -
> -config ASYNC_MEMCPY
> -	tristate
> -	select ASYNC_CORE
> -
> -config ASYNC_XOR
> -	tristate
> -	select ASYNC_CORE
> -	select XOR_BLOCKS
> -
> -config ASYNC_PQ
> -	tristate
> -	select ASYNC_CORE
> -
> -config ASYNC_RAID6_RECOV
> -	tristate
> -	select ASYNC_CORE
> -	select ASYNC_PQ
> -	select ASYNC_XOR
> -
> -config ASYNC_TX_DISABLE_PQ_VAL_DMA
> -	bool
> -
> -config ASYNC_TX_DISABLE_XOR_VAL_DMA
> -	bool

[Severity: Low]
Does removing crypto/async_tx/Kconfig leave dangling Kconfig references in
lib/Kconfig.debug, drivers/dma/Kconfig, and drivers/dma/dmaengine.c?

lib/Kconfig.debug still defines ASYNC_RAID6_TEST (depending on
ASYNC_RAID6_RECOV and selecting ASYNC_MEMCPY) even though
crypto/async_tx/raid6test.c and its Makefile rule are deleted.

drivers/dma/Kconfig still selects ASYNC_TX_DISABLE_XOR_VAL_DMA and
ASYNC_TX_DISABLE_PQ_VAL_DMA under BCM_SBA_RAID, and still exposes the
user-visible ASYNC_TX_DMA option.

In drivers/dma/dmaengine.c, device_has_all_tx_types() still tests
CONFIG_ASYNC_MEMCPY, CONFIG_ASYNC_XOR, CONFIG_ASYNC_PQ, and the
DISABLE_*_VAL_DMA symbols, silently compiling out all capability checks.
These dangling symbols also fail scripts/checkkconfigsymbols.py.

[ ... ]

> diff --git a/include/linux/async_tx.h b/include/linux/async_tx.h
> deleted file mode 100644
> index 1ca9f9e05f4f1..0000000000000
> --- a/include/linux/async_tx.h
> +++ /dev/null
> @@ -1,203 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0-only */
> -/*
> - * Copyright =C2=A9 2006, Intel Corporation.
> - */
> -#ifndef _ASYNC_TX_H_
> -#define _ASYNC_TX_H_
> -#include <linux/dmaengine.h>

[Severity: High]
Will deleting include/linux/async_tx.h break the build of
drivers/dma/ppc4xx/adma.c when CONFIG_AMCC_PPC440SPE_ADMA is enabled?

drivers/dma/ppc4xx/adma.c still has #include <linux/async_tx.h>.  Simply
dropping that include is not enough because adma.c includes adma.h before
../dmaengine.h, and adma.h embeds struct dma_device and struct dma_chan
without including linux/dmaengine.h itself.

ppc440spe_async_tx_find_best_channel() in drivers/dma/ppc4xx/adma.c also
now has no callers and loses its only prototype from
arch/powerpc/include/asm/async_tx.h (previously included via
linux/async_tx.h), triggering -Wmissing-prototypes.

In addition, arch/powerpc/include/asm/async_tx.h is left orphaned with
declarations referencing the deleted struct async_submit_ctl and
__async_tx_find_channel(), and drivers/dma/Kconfig still defines and
selects the dead ARCH_HAS_ASYNC_TX_FIND_CHANNEL symbol.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-asycn_tx_r=
emove-v2-0-5378f7c78431@nxp.com?part=3D4
