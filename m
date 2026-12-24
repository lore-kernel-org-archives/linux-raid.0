Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113949;
	b=QNaiGWRLDz5CIbFaaShPfwq3LC7rWIY75k5g5q1sSeOBxx9c2pi28ynwfLlHHZyPHrds
	 PIu1Y2bOWQvYf8f+Z9SZM93dwquv79dI0pneRT/gC4ETdnSz+nEFJ+MITEtJ9w1EaLMhk
	 Lfg9DbomBBl06zfOwaNMG2syNHdTKaydtGWOSY0Cqx3Nw2pGAfkKceDjizw8uScT9i0a+
	 ot/0cuti6zFfwZRZvjd0QmREeB393xDSBhTcKvPlesc82C8M1WYWfWvudquK32rnC3600
	 /4SEgW1STikAtCQzs2aCqfAzTkmgNLnQ6g9wqWPkZwsqc8/CDdnGVs1++Hm+3vMNAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113949;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
	b=iSUHgsKIJwWtoCVRupT2lxz8GwUf56iEY8PJTZ0feOeUKAqOPbRxcvIy0ZdieT4GpWZx
	 UDEqze9V6+tmWh2PhSwraPQLmmrLtEANtyTU/kVpFIHFs1Uq3zNGFyycmtEmUOnixf1lx
	 2/6B8L68r6BgCUGK9oFOxOYHw2gFVF8x/BwegLm0KqYAtUa6LEJjodZDz5bWUY8VuPOma
	 J2+3C81Rk3GzeJJNoCdNNmbLjkqwYRRpMFodXrrH+9lcqKc1aJWWN1zuzawYNeRDVOD9m
	 eCgD8YRzAo78usBIDl/5rhAipkNb3VT1nNB5j9yqY7NDqh3uYLtzvwqUdTgkZOoezBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=gNkUmGiN;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="apw/AZsU";
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEB9606A327
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 12:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEB9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=gNkUmGiN;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=apw/AZsU
DKIM2-Signature: i=1; m=1; t=1798113948; d=exposition.systems; mf=PGIxYXVr
	bGwzYW90YWxjYzQ1bTN4dWZoaXozZGh1eHd5cnozY2d5cHR4em9nMnl2N292M3FAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:K/DLwJQbyTP6GlcTDec6S7jgMp09e05gLTKZ0UzZtKbW
	Tx+KLDOTuN6mxNOhnYSwNoHqxHh5SQ0LCaWIAxCOpphEskZEJ83lbTOknaTgpk06ym/tol+w
	OS8j8yYUW4UU2B1OU87tI/Bj4y6LshTHkEg/zLJStG42jxEKBf19H17W9DpOcVa7BmxD5q3P
	mSEVo3zVo6fIp7/4SS1/2h2s3aPGdUXQpHtRWO7YAXVGuUdNNvvayHZh0rU7OQm3af3Mr2XR
	DQ6+uV+uyXBQN9R0E28zs42zVKz9UjR/luXNuSbNt5LrcAWKoQfmVUFLEN3+cKGp/6sPMY4c
	3Vefzo5f6A==;
Message-Instance: m=1; h=sha256:f916X79xJnSBnm7ayU8R2J0Zw3dOQ92pOcqtzFSl
	if4=:YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113948; x=1798718748; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=gNkUmGiNX3z3eucjf/gJTAevWZ5
	qHyH6d8JVJZlCQQisQA6T2tmrKm0SV4AWuNKML/OmBy8EVPrUddJ5mx9bJsIFaZfjyEqqFf6KK/
	1xeA/3TnsZTvnMeK9I5ex5ounSIfT82wEZNzF9/szyiXxRY7pbCVRpx30HHH44JFAuWwkI9XnYM
	VqPLn/g+qgE89YWJszLijJKMPf+JI1/AzVWmYwxt0MA/lrlKQD7Lzsdsjtti2PyT8uJ1mdku/SQ
	/23XKGUufytlYkuI26EALiROWUuv95yoSuFZSwE0Q7w9u4wJB6uN6JExAN7+0RP525ArtyKOZtm
	WQu9Xo3BZrQGeXg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113948; x=1798718748; bh=
	YsqZxbxQbU99ACoP0ZpbpeD8fOHKiGz/WeA3KdHlGfs=; b=apw/AZsUYWPDu8FdLQU0yzb0WNh
	ySronIJDWecatgQYm2Fl5NC8cvB8v2SsPoW6uyUZjQFt/hYF09V8kBiKdx0kp6VAM75CU5jqPdX
	HvsN/bgfl/ZyMMksUzcw9X+sf7cWp1JgN8gXiQfVk9Xs4GNCR+MV0O7yaiWl0UGGOzVATvZ+2oQ
	gYHk3VCnnmR3MNwN079bz7c2RZfQMWsCFMqz6c6r2Q4sCG45wB/086eZ8W0bPJVrRtr4YB4u9JS
	ftaHcXghJHrBVBQmbGtv3stLeTkmveEpMmSAGG8FXTMv6p/VYYvxKCItIl2Q3SSEW2ExiZjez7D
	umVhxkrSnuHnLBg==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <i1tPqTeKr7O7uykl46EZ9IkfI7truRDd2msk@exposition.systems>
Date: Thu, 24 Dec 2026 12:05:43 +0000
Subject: Re: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends
 the log
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <sashiko-outbox-287170@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
 <sashiko-outbox-287170@kernel.org>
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

On Thu, 24 Dec 2026 at 09:59:46 +0000, sashiko-bot@kernel.org wrote:
> Can this replay a stale preceding PPL when the newest entry at the end of
> the log is a full-stripe PPL?
[...]
> Changing the while condition to <=3D
> would let the loop read a full-stripe PPL in the final slot before exitin=
g.

Yes, this is right, and it is worse than before the patch. I reproduced
it on md-7.5: with a full stripe PPL in the last 4 KiB, v1 replays the
older PPL, mismatch_cnt is 8 and the array is marked clean. Without the
patch the array resyncs.

Please don't apply this version. v2 will also check the last header.

This reply was drafted with help from an LLM.

Thanks,
Scott

