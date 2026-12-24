Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113967;
	b=opb4IpekiC/Euwp4ocVMXlfbMfiZWnuhq/zEjDqH8bULsQ5jeFgKq41TfE1PFkr2CnMG
	 X+cRCk+B6btC3iWYOYl7v5oBF/V8ivyxouFLi1Jk6dTqAWf3khj/FV6V53DBxctoQyfX9
	 29Y2b/mU6NjSiH9llvmfdKk5uR5Gdj9J9vSLXZXslVd87vtKAnfIgDU2ln9l5ltmMftFh
	 1OLOKCwrPoDCsP2GHsyRyjA4EYB6BK85sZ0PRmJjYyt++ty1HXcpSS00XqZDrGxCgT+CR
	 i+cPf17YylOzDDwBEd1t7fmrbT0HmjXgONJY19J2HkzMpFOY4nfttn9kFG2D6ujRLxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113967;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=;
	b=BclVUzy5wszBw8QLa5vjX+dt/NDOcES7dCbgjibuYCaPCwfA5b/s7Ayx2MAmqEzkBfQZ
	 VyRrrSXKQ9osKrCz0uxYaQLW1rBBM2AclWx5Ouio/LhZbHtfglNlFD/e2AHdBv33MN2fg
	 ZdjkgnhR5Fslf03h73dxBEltDo2jnxM/Qhs8x0CIiqyx8S+j18YIhKlv49inM1jb+AC5c
	 ce5pqH3rVqCv5TQFgUvv0VkzlxKZ+xLu7S6J7cddzC8pSNHPbxcHuUMSVRUlJPWo71e20
	 s9D2wLHGJxHGroEs0fGFwTi5J9d9meO9SZa0+QdQE8QfvCKCWv0i/2+Z81j6DEZKxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=DSEVgOGG;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=QSS+1pr9;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250B2606A339
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 12:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250B2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=DSEVgOGG;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=QSS+1pr9
DKIM2-Signature: i=1; m=1; t=1798113966; d=exposition.systems; mf=PGIxYXVr
	bGRkMnZkNzdmY3A3bjY2ZHpyaDR1YXRqNTZ5Nm55eDVqYXR0YnlhZXV0M253Z2FAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:btDsOOSUSORcO4ODB/p5pxsptbGS5eZ+4f77a+IkdtnV
	gDa6f1eeWhhDt2Tzn4vlYZv02w8+fKmxx1hd11qcMROdGG30K1FrFlyC2MIhdiRdLfkXOvti
	+42O8dG8B/NiwrB+FCSiZg3RwkiAtTPlHqMzL/A9mXXB68xUm60slEnTW/bbm/qKjXzm1wmy
	T9feWcVO4vRjtYFXvtw/RE3ehl5xiAcAiqYaPZw05tc8e5Ac3c19BQXBuXCs6OcCgdUYp/IH
	MsRpXPrlqlS3kKMKxkP4PpdQ7RAZI9uZwCQ0SyBzzwyDoYMuEDedXbBM48fimVDOu491VSzm
	0fEAAiLrKQ==;
Message-Instance: m=1; h=sha256:WnNqS3RanW0rE9asR5ZwYIYQxlacqsNUSXLcaVJK
	Vi8=:/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113966; x=1798718766; bh=
	/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=; b=DSEVgOGGTawVtiIa6mWjXNjvfqM
	q2oZ3XILvs1o1ZrGpShgYzFYZsxmwMS9VO3w6vgpBnI97tUwp6r/ApllHx/sExMW6NdydYsVsM0
	PuGPUgcxPjMN1rZod2oYDa4ob4uI+khZ3kkwKouthbc78IS1/uIm13gOvPtmTd5+YAeTPjvXOsT
	YRb26DB4GZGHAbB7f2fT0ObrWaQbsxLdbuW4vYTaD/sAAJcfONhGi0wPfgCU63Nys+KlJyZ7cEB
	J+siZCw60rKa+WKNKVWLgLYBIBfwI8Iq63PVpfZIyCBaOcWR55cE44QYKacLORlr+Z/B70bVKdC
	bNAr/Pip/xJHNdQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798113966; x=1798718766; bh=
	/6iNkIpogltO8Aa3CLb1THt/ij9Lmm01RmlIzSK8470=; b=QSS+1pr9TVXNAIFcM3BUt6xtfj8
	ScAdZJayVFdjDnCXHEAI+c/2ROMU460qvR3lu3brx0I8/T3Isg+tQA98gtcuQVq34kN3IGDmJ+c
	8aHJD00sveffb5CFEudymlSw47SDaK6Cz9fKDtBXvftfwHE+ul/lUHodkRIvfXctSKjLo1Zw+kf
	vJzAHzLNKO+BT6GTH3qCqTlaSOnxtRwYfHol6ATsOOw2ODdEH7fkE1gFIIpog0KdWaI6n8ue8g3
	RIHNnIvQWivOrkoQnXBGO9i7GDTyuObGP0c9hk697ZcP6Ga2VlIDk6XUqVt8l8WyNUgJzI8L7dv
	yA0qA/wGWhxHw0Q==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <f7izbKZ5OUhQiQoNfQxIRIYXB3HhuuSCgVSX@exposition.systems>
Date: Thu, 24 Dec 2026 12:06:02 +0000
Subject: Re: [PATCH 2/3] md/raid5-ppl: don't start the array if the old PPLs
 can't be cleared
To: sashiko-reviews@lists.linux.dev
Cc: yukuai@fygo.io, song@kernel.org, magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <sashiko-outbox-287171@kernel.org>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
 <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
 <sashiko-outbox-287171@kernel.org>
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

On Thu, 24 Dec 2026 at 10:01:39 +0000, sashiko-bot@kernel.org wrote:
> Can this break starting a RAID5-PPL array when a member device is read-on=
ly?

Yes. I reproduced it on md-7.5: with the disks set read-only by blockdev
--setro, "mdadm --assemble --readonly" works without this patch and fails
with it.

I will drop this patch in v2. It only helps after a failed write, and
that is not worth breaking this case.

This reply was drafted with help from an LLM.

Thanks,
Scott

