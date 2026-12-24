Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106388;
	b=v2Swhvyy0hjiXZsZ8u2zuvEru3M63MwuPjmd1R7Djrs3MN16MsoFZTjLD+jPG6HxqQFa
	 TmkNecHoiSL4/z0kwvxZitY3A87iCKhASxKv9XkZZFJ2L2OulsqVzH/SNjzO5CzuF867D
	 cX77DIx0iz1jQeK3S7rbOgkkfqxje8n7PABxEp02QncBT9APHDG5oAm1EGI4lAy3XdWIr
	 JOHnejsVlFNAWwHCgHWlwof2t0Ray8oSLUTKJf83GCET8r0d1St5+2LzbzJowFWYJlDSH
	 lOCt4bbJCPeV1tq64T2WiCUo8eJs8nWjcaU61gFxEuqtYR6v5rhM7J1X1IhPs1Xaq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106388;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x92NWKVaP29iX3xpUG0iouDT9vTvrve2rbrpHr+baIo=;
	b=jTKcE0YMBUcFZYiLqnoMduJcLVlT5EdJps++dunOA9XWEBruvBF9TVIQTCiUhSAyf4XC
	 LNn32NiPl91jFN3UvDKfNKtZFfARAAWSuGyY5Re/azTDTKtiywqhCiU4FOrXoJhQHNVBr
	 lPG8vGPH9tMWhXxWyRKbV1B2fvxAHLT16702UH/W9kiWPz+21EK/cSTmsq1ycq5VkbnYe
	 R2fxLmZ/C1EuQOPkihIv6y/6YUEWIb9RkCn+qcvnhEre/Lej7NaZu4AgBLZyjqDliWBCq
	 bJBonu/Jgv8xRnEPqptpkFG/HJNW7RSJfR2ADxnUjZap0+dHCfVeWo398sZbEMX0C+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MET5aDQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E585606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MET5aDQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03DB1F000D9;
	Thu, 24 Dec 2026 09:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106388;
	bh=x92NWKVaP29iX3xpUG0iouDT9vTvrve2rbrpHr+baIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MET5aDQ5wTsDfXHMmr1qcf3EE/jMrAkKlwVwKBFqenRtQJsXaaIODENz4q9qd7oab
	 UJ6UqgSeTCHiZWlfSMrCNjUfTn8vwpa+7DCSGJB2EZVQM2w/epJzAm9zkakZqC65pJ
	 YRnj7v7wILyc5z7PngAEzr4ul8sSZ+7+/zmhgEjgitEgsn4ZfLpBhHPad9av5CVUtN
	 ONjdqAI2vuDdWZzZ+MHqswi08/XxZKVZ6fOsTaIozyz9KfIfwJ4TvLyPG+h7p2huDP
	 UZCnDR3DymPl+tf5NuSoP2WJhnU3dzyMrhthxi6EBpV7vsOlo45P3WjCejyC4cANSp
	 abCR5bQG/jpBQ==
Message-ID: <sashiko-outbox-287170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends
 the log
Reply-To: sashiko-reviews@lists.linux.dev
To: "Scott Moeller" <disclosure@exposition.systems>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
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
Date: Thu, 24 Dec 2026 09:59:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] md/raid5-ppl: ppl_load_distributed() skips end-of-log
  full-stripe PPL
--

commit 5c160c0f41705e2a9d75abd48496ca67e158c231
Author: Scott Moeller <disclosure@exposition.systems>

md/raid5-ppl: fix recovery when the newest PPL ends the log

This commit restores pplhdr_offset to prev_pplhdr_offset in
ppl_load_distributed() when the scan loop exits via its while condition.

> diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
> index 2e459d4c65e51..c9bd1e1c96ee0 100644
> --- a/drivers/md/raid5-ppl.c
> +++ b/drivers/md/raid5-ppl.c
> @@ -1146,6 +1146,9 @@ static int ppl_load_distributed(struct ppl_log *log)
>  		pplhdr_offset +=3D PPL_HEADER_SIZE >> 9;
>  	}
> =20
> +	if (pplhdr && pplhdr =3D=3D prev_pplhdr)
> +		pplhdr_offset =3D prev_pplhdr_offset;
> +
>  	/* no valid ppl found */
>  	if (!pplhdr)
>  		ppl_conf->mismatch_count++;

[Severity: High]
Can this replay a stale preceding PPL when the newest entry at the end of
the log is a full-stripe PPL?

Full-stripe writes have io->pp_size =3D=3D 0 in ppl_log_stripe().  Because
ppl_submit_iounit() only rewinds multi-PPL when remaining space is strictly
less than (PPL_HEADER_SIZE + io->pp_size) >> 9, it can write a full-stripe
PPL header at offset rdev->ppl.size - (PPL_HEADER_SIZE >> 9).

In ppl_load_distributed(), the scan loop uses a strict less-than bound:

drivers/md/raid5-ppl.c:ppl_load_distributed() {
    ...
	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
    ...
}

When a preceding PPL ends right before that final slot, the loop exits
without reading the newest full-stripe PPL.  Restoring pplhdr_offset to
prev_pplhdr_offset then causes ppl_recover() to pass CRC and replay the
stale preceding PPL instead of failing CRC and triggering a full resync.

Because mismatch_count stays 0 and recovered_entries is non-zero,
ppl_init_log() marks the dirty array clean and suppresses full resync,
silently corrupting parity and data.  Changing the while condition to <=3D
would let the loop read a full-stripe PPL in the final slot before exiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PVGPbcZciVcvvw7C07T=
G8NvsEab6emF1M37W@exposition.systems?part=3D1
