Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105855;
	b=sZaRVoBsbGyvKjMR/Wpmx8FXiT/CqTmyZVM9qOJlB01PrwydRDrVV+YemzaTNYJDq3lD
	 Tvdcv7az+BhRzoc/IzTYT65Qz3/21qUa3UaqMfMQcfPzPYoKHd1jlWas38w3QIulv0R+f
	 vWPuKXH2BeBfkB4/MTAjO8CgTBBUisuQXEaEJdMPTRBAopcpq9vWFSC4vjYd874N9P7XB
	 9pzAqR3np7Ax9x5ek4PmhNx7fDX+sIo7DWNHY1v04+fpW9qb2uo5BLFVf+L7GYXlE39DR
	 tmNfVa/ulTohbthvksVGIjRee8O+ZtGGOFISfARo6FLhILHGpfnP771/ErxbC65uxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105855;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pXAucuTba0+kTfLMg+GJbzouz/FJU/h/QV2bSPDPWHs=;
	b=v6epHlEiDrcOJbSPR+HdBxL+/9W19qD1NtofFXDIxF6vKDl/OfV6sKSX3iEKhOFYiVWe
	 mHFatIfd0dWS5mDWMo5JwaihuhC/78IoC9YWPoQsBQKEAZYr2VW8TqDgyW0zWiXQsukRC
	 Aspk82h5UGGjHsTqA55cgXz8nNMvptFIfSqsVzsXkC/CckeIJJug2zmoc7ZwvR+MELn0m
	 7rC5lq0ixb2XkxjCSmDuYvw/nIvLCv413ymmXhoOj06htPv5cF1gnZeTV/iEIHZe7JhP8
	 1pTmQAF62c7IR/g+kM28dHb5Y46lgHlQ+6iBNH2MMJ2T4iVRuLuF9O25Kn07EFbhDvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=Fs3A3F5X;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HJYs99d5;
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6F4606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=Fs3A3F5X;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HJYs99d5
DKIM2-Signature: i=1; m=1; t=1798105855; d=exposition.systems; mf=PGIxYXVr
	bDJsbWg1YWZ5b2Jid3pheTNwaGkzZG52YTNtbm4zb3doaGJxMmNyY3NiZGt4Y3FAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:BIAjescsOgi/1s1kOWELOHqTGPN0UKqOg2aQ9cINjgL/
	1NrLTBBZ2BdzIxO77/jXENaofKRETW4Sck09X+TG4PSVsZNujh//3NLPdLq+cC3ER0DX2FBX
	Qaoo1962bTBlvJv4Hnv4LDCvDnwQGGvP3C16Eprkk3Ewu4XwD4t+A+4VN+eRXNfuxcuOQt5m
	nfKZx0vkpxCcHY0WmXvNK7v11UMHiJsKVNiYAPBdha2pA4Re2YZ+VOEq9jfqM2aScdx/+7Qa
	X81+SPSVe2lecpa97p9wjp3M52v5jVVTrBFSJgGMGRZS+raJ6ZJt69EGDeJlPtkQLX92bP11
	fCrhMd9yrw==;
Message-Instance: m=1; h=sha256:lCmybEwcnMIofHdcO3hpYtaikaiImoN/CPYmjkRx
	5vE=:o1XtUapgjHK3zUL0LcK66p3vbAJKomkqNJTdIcxjNt8=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105855; x=1798710655; bh=
	pXAucuTba0+kTfLMg+GJbzouz/FJU/h/QV2bSPDPWHs=; b=Fs3A3F5X/KMOoXiLOVFdgr/eEn9
	dazlEKgDz7lR3t19jixYEeu5EsUGKdLuWJNg+ek8vIxzZNE5k4zPXqeX9jEfMwxbzM+Dyw2G2rt
	ldMCHNP4juwHSKu49iy30fLkSPpJU26Ayq4RVX17ofcgC1hr3AU2saF+IUhRIfsKhGt9mHfXpsW
	KErXdfE/5bCwsHP4ZXWWQu1YDkoj1iVcvSSatWcMIDX8N4CF2dd9yMN4nLdXpfKwD6yDjsd/FcR
	6H9eTpLgILaQeEHHo5rZqod9H8PQM7PmlcZgq+deH9Goo5HFMO2h3X4Zbg9nnmuLvB374ZXje5W
	yRnXbvNKVD4kWPA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105855; x=1798710655; bh=
	pXAucuTba0+kTfLMg+GJbzouz/FJU/h/QV2bSPDPWHs=; b=HJYs99d5KPW7GfaV31NGJ3cn6dA
	TcEodxWNqcrZkAF+2LJvAegoUBAiG2iNMchSiXucr9zk3tOFVpZA5Ap+60y4n75v8NhaRkVEv5H
	rHQL27OXzy4Fn7H0LfEHMJxxaf/a+gTBZn+fh9zb2ZxuC/3L6F0v4TOd5H7XyVNTg1O/P/SdncS
	37PHP5o0wSvwBOEwH/RSGzRrPkdkUluhuKo+g4Sm93Za+c2PdeMq0nAu5KhwqH3Jz+t8+fkegDA
	uQ8oRfUtqlm1HIZoyMSXKUXSKmCOcesLjJRDf3M75QpK3YUZip9e4uE7FJr6oO2i2RV/zGdVcVE
	oW6IXCpv+q1dSXA==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:45 +0000
Subject: [PATCH 0/3] md/raid5-ppl: recovery fixes
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 7bit

Three fixes for loading and recovering the raid5 partial parity log when
an array is started.

Patch 1 is the important one: after a crash, a degraded array can return
wrong data because the newest PPL is not recovered.

Patch 2 handles an ignored error that can leave old PPLs in the log. It
needs write errors at the wrong moment, so please tell me if you don't
think it is worth fixing.

Patch 3 is a missing bounds check that needs crafted metadata.

All three were tested before and after on md-7.5 and on mainline
19ccdec18fd3, on arm64 in QEMU with KASAN and lockdep. I have not tested
real disks, IMSM metadata or the mdadm test suite.

The bugs were found by AI sub-agents (Helium at xhigh effort, in the
Antigravity harness). They ran the unmodified raid5 and PPL code in
userspace under the Stateright-TL model checker [1], which explored
crashes and I/O errors and showed the bugs in patches 1 and 2. Claude
Opus 5.6 (medium effort, in Claude Code) helped prepare the patches, ran
the kernel tests and drafted these emails. Reproducers are available to
the maintainers on request.

[1] https://github.com/ANRGUSC/stateright-tl

  md/raid5-ppl: fix recovery when the newest PPL ends the log
  md/raid5-ppl: don't start the array if the old PPLs can't be cleared
  md/raid5-ppl: check entries_count when loading a PPL header

 drivers/md/raid5-ppl.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4

