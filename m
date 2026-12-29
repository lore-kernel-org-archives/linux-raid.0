Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518373;
	b=SXgJ5+DM8jWiz7LtvTJikobufzOmHJ4kEbr562VFDQm4W3rVpKDe/Tnru6xDtUEfQc/C
	 OXDA0K5iOn9DjiRgOwnDAkrEb1ow0u22hdk9BT9JHXq88UlDTihkHdy01ojgf5SSqu6qm
	 kgVg1uEvTx/9r0KMPQjEnfPt+N4hf33uyPvXojCSYwuDCAlwr3i4ewph/14S22Yy6dwjv
	 eFn7zfNNfNL1xGbbGafIiFEo5u6Vd0j3fEoosDlTlIPNCp3yKtyv4/pKnSRbmmZ2vCwtZ
	 aKngAma10IWd+5GGJ6DpEuNKNpNfSVYVtseVmD752KT7ciYyu8b8FYBatCCbrIot9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=07QU/Xni6hJhta77TL2GjwTZnqxx8bQRn63kgwxZ9Z8=;
	b=B8OPvHlxfQfayw3eoazIiFgqUyhzNMsam1y0tcG4Ja3Qw7AgcqYmfoGcrlaK6QTyRVsq
	 /rp0BDpP7kUsIgS8Q+ZOTkmAiX4gYIz1/hRdeVNR939joWulhLaTkNiarCwXHxFYlTTNa
	 g27rfMwgMkzG+V6vOSoWelcOIHqO9a+7YeEPB+joqnkqK0+OWKangCUKuf4EVRCqLR0Js
	 HHlCwizSQqkyiaKSlZ3B9oXKYmBD8VtKyhDbFEWDc7ZY8voC+d7yaJerfpwEdXgQVjoz0
	 UueKSlVg47OQ5utpBsb2uny4EzMvNIrKYm03IkY1RIXcvSD65ozx9SQsrfXN428HPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5vDaQlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB582606A31F
	for <linux-raid@vger.kernel.org>; Tue, 29 Dec 2026 04:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5vDaQlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48EF41F000D9;
	Tue, 29 Dec 2026 04:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798518373;
	bh=07QU/Xni6hJhta77TL2GjwTZnqxx8bQRn63kgwxZ9Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5vDaQlX7u3R3XdBc4gNjQ4izupTXF9bB82jjKMb/MVGyhtaTgpDVyUggHpGHwaCq
	 ZXmCIqEV24G7E5NaRDXRshm/CQW4WSQnCmb2YapMZVvzEJt07GQFPL4F5yR/egPC0K
	 9deZVfFkthmG8twbjtjZ6ZfKh3KxLKUHyvTK3MmJPtTowt8HsGGdCNv6qGCC9umReJ
	 fYZacjrpdbAQtpimiqSry3F5CeUh0mdvZKaZIXWFDuejHOD2ZZR/RC7780MNEtQUit
	 7x6h5ng0BcuL6gppc1g1cjkIrjbAsW0LkMsd3kXvhGFUyK5wvofpQBpavjWoLALNYU
	 wiTYdU2dRkZxw==
Message-ID: <sashiko-outbox-291142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] raid6: riscv: add missing "memory" clobbers to RVV
 inline asm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wang Yang" <wangyang25@otcaix.iscas.ac.cn>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <179851792291.459372.543098731498598134@otcaix.iscas.ac.cn>
References: <179851792291.459372.543098731498598134@otcaix.iscas.ac.cn>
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
Date: Tue, 29 Dec 2026 04:26:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] raid6: riscv: missing Fixes trailer for commit 6093faaf9593
--

commit 4e172fafc64cf20652346149369426e25dd48554
Author: Wang Yang <wangyang25@otcaix.iscas.ac.cn>

> raid6: riscv: add missing "memory" clobbers to RVV inline asm
>
> The 24 memory-accessing asm volatile blocks in
> lib/raid/raid6/riscv/rvv.c and both blocks in
> lib/raid/raid6/riscv/recov_rvv.c execute vle8.v/vse8.v through "r"
> pointer operands with empty clobber lists.
>
> Although external kernel_vector_begin()/kernel_vector_end() calls act
> as barriers in non-LTO builds, GCC -O2 IPA-modref / LTO can treat these
> static helpers as not reading or writing pointed-to memory, allowing
> dead-store elimination before the asm and stale loads after it. In a
> single-TU test built with riscv64-linux-gnu-gcc -O2 and run on
> qemu-riscv64 -cpu rv64,v=3Dtrue, the caller reads stale 0x11 instead of
> 0x63 (rvv.c) and 0x55 instead of 0x96 (recov_rvv.c).
>
> Add "memory" clobbers to all 26 vle8.v/vse8.v asm blocks. Vector
> register clobbers are not added because these files build without
> -march=3D...+v and use .option arch, +v locally.
>
> Tested with riscv64-linux-gnu-gcc -O2 on qemu-riscv64 -cpu rv64,v=3Dtrue:
> both rvv.c (0x63) and recov_rvv.c (0x96) return the expected results
> after the change, with identical vector instruction sequences.
>
> Signed-off-by: Wang Yang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a miscompilation bug in the RISC-V RVV RAID6 inline assembly
originally introduced when these implementations were added.  Should this
include:

  Fixes: 6093faaf9593 ("raid6: Add RISC-V SIMD syndrome and recovery calcul=
ations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179851792291.459372=
.543098731498598134@otcaix.iscas.ac.cn?part=3D1
