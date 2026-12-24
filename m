Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105858;
	b=xRbaAP88QoewAhv/A83cc1MURWvnAbblouvnIJxhtuoK7bHe/ch1q83FsESNxZCzKySI
	 yaHQOBEHqP0Fcft22wc/LOwQmF0psNFA8+BfCrpmlfEiUZaaQtqX4vhy0WQ3AhqmqzBbh
	 Sr85riRcK/F4fvVruvY4fHA4Ng2/bQTkXsh/qFj9Z+TwgMYBxIggOHQe9HykQEVDdz29a
	 Y5O/VzBNjqmfBFLp5PRLtXW4d3T5AixNwg4C6Wg7SF16C75W6huWDWSjRmM8K5fL5hWi3
	 riyZSa73HuXfP8lwmli6ndOF8uFm3c3XbZd3fN4s7XzcnxDIsPY9LhujxRuA1+Wy94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105858;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=;
	b=SGqCEIMsccaaRERAwgW30s/PzfxSbbNA6WHfp4/XEGYzRtbhJO5WpbUqzzOnG8L+7LWG
	 PBSp1PeZEKqHT1Jgi9/aDYnm3gIaS8cr44nRoyKVG40n7RDCvsJJf7Amielqo+lFkwHMN
	 YEFv5bL6xDhzb3pLOc2e2eGQU8VodBtPFCXOj8o1Gq9TmW7pnI1O5eRwbpc5Kxq3HfgCJ
	 ughqhJ64RdJfoYqlSU4pTvO8giDU46VljiiZkZkR+9VKNdiLdpriJehe+3RwW6eHFXJxR
	 NpLtOufDGYcdW2i+uwAPbn3V9NBvHUO1mh3+mFrZWIiicrL0/q3wHOZWPWML2T+N1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=UCLUBatu;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SbBoIgbm;
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886D2606A687
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=UCLUBatu;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SbBoIgbm
DKIM2-Signature: i=1; m=1; t=1798105857; d=exposition.systems; mf=PGIxYXVr
	bG13dm5zbjJoMzY1aDdxZDdhaGJveG1idHVxeHR3cmp0M3hnZGZheDNpMmdld3FAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:DX3gTgzYUfTmQ39t8cxsjUfBARxeW1E/Qn7GerkpAjAE
	C/TXFf7xUD7z6KQoCfMnu713FpRthCM+QYrjJnwfkmFnHW1wwro1/qXNYi2720MGJIWGfSZo
	7RWH/bakIkgTAh+yXLo/EP00gZFbyce1bpSLJMWukTg1rk1gPnAIsRDLdT35+b41Np5s3YuU
	T3gmg+whGrVuYQMqRiTh1ft1D3oZiaU8swum0REOzFWBKpGI4pgN2trDjDKYDnfju5YdXhAN
	v1IC5YJJx45zLODZ2zUDRJbsJWiHemVM93MkOu6Xu7gDpp7SQNQkG1IBulqy7pe+/x+qgTMw
	XrbraSIk/A==;
Message-Instance: m=1; h=sha256:mMzcp9OoLeRI8J6dL5N1w6cvhAbWC5Juyhb1GW5Y
	Y/A=:QHnZzG2QrCaDt8UvExSDeVBxsJ1tFHY7kncJ6Jt0psM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105857; x=1798710657; bh=
	lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=; b=UCLUBatu5vxnrUgdQTH3xgHNpBo
	mFN/WpwCj7cHUZN3S38qKBjhBQz6H5qKiph+mYPTVRcGvIQN26atgERbSFXhToAsc06sReNNjRY
	fzK5wC7kPQeouwTK47yRCYQrvKEhB6gAqEDKJ/YiQ/v2PoIIH17KR5lOg6lUFYkGXbtadR0j8d/
	wJ46Hfl+n7PXinEwlm0Mw+qrssUEtZkxQ9G9sLHz5RSokGZUbwgQC5eh7RXtCDwZpo987zllfmb
	TsQAL7jMWD8dOxuo3yuID8Pf8uXvK1UAqgE2dNwWfRAhHEjy92prWzMdXJ4AjvRdieHEWILgI7c
	7ZVsOUiEUS6opDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105857; x=1798710657; bh=
	lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=; b=SbBoIgbm6ATgoDg3c7gnyu8IJr8
	emLvVzP0RPgBVgrb/UD+jg+O7CA2/sz5vy/LW/4mIgUi1QN0LyEdEkeOX70MD4CMtENkRh3S77P
	5LDMcKThHPB1giqOnclev8mEz2bZmvw2+K9dsmymZv2os6eOGnnNsF5+zkNORHhqNk9bZqGrj+3
	wg5uz6AJ/tCtMx4Wmpjsu1Q5gSLoXeJBshOQeSWkjjgjin6PTDU10z4MwwgMcL+N9tLXfDC2snd
	/1bu1nyZO1bbUGUsxdLyE/neg+m7S0gOX7tfigUZdxl52+0Xjfn/s5PYgZJpt4RNY18gNwgExxK
	udAyHIGGQpcLmzw==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:47 +0000
Subject: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends the
 log
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ppl_load_distributed() stops at the first header that is invalid or older
than the previous one, and then restores pplhdr_offset to the newest
valid header.

If the newest PPL is the last one that fits in the log, the loop ends
through its while condition instead, and pplhdr_offset already points
past that PPL. ppl_recover() then reads the partial parity from the wrong
place, the checksum does not match and the entry is skipped.

If a data disk is also missing, its data is then reconstructed from stale
parity, and reads return wrong data for blocks that were not being
written at the time of the crash.

Restore the offset in this case too.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Reproduced on md-7.5 in QEMU: a 3-disk array with the default 1 MiB PPL,
filled so that the last PPL ends the log. The parity write of the last
stripe is dropped with dm-flakey before a reset, and the array is then
started without one data disk. Without this patch, a block on the missing
disk reads back wrong. With it, the entry is recovered and the block is
correct.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c6..c9bd1e1c9 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1146,6 +1146,9 @@ static int ppl_load_distributed(struct ppl_log *log)
 		pplhdr_offset +=3D PPL_HEADER_SIZE >> 9;
 	}
=20
+	if (pplhdr && pplhdr =3D=3D prev_pplhdr)
+		pplhdr_offset =3D prev_pplhdr_offset;
+
 	/* no valid ppl found */
 	if (!pplhdr)
 		ppl_conf->mismatch_count++;

