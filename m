Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105857;
	b=nu6Ndx11XQxmyW/1QGCwWgdKcfYScFflUIq4hqY9qWh4/m898pxQT7wz6zEsloKRiRkH
	 6xXPcNFeYSUBVXP+WkqZjCswr5QjlnAXNj7zaoF+VYUgniIL4/V8dOdFNXaEaZg6F2tTG
	 2TDV9oHu2lHQtmWGyD7O/ofYTDRoVbIXA7zSKquKirTdwuPnCRNtyXYucMAE/5NMUT+e7
	 wu5xeHEpG1SCtAVEC2ovs2tu83PWFNrPo41j1dwf7Q2oZII0ciB1OWhKPMEFPhdktg6OM
	 pGl0zN6TJzqxsPxqctN7xLJ3n9MzghtzbbvhPd1aUYSFRzCfEhLsm4KjmWp0oH8ABMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105857;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=;
	b=pMP60u4/IOf0wkatl/R96ya5zJrwgiU0hHZSjFay34qs9uDb885SDkcrNQ7143FWk54r
	 tHwGA6PlmtcXH5xl7BYaeUl53wVNgoWwxYOgIrVMs30daEHfzKvdFCbxzOz5PjMq6M4TF
	 OARHxETYF7DKtLhOntjY8J1NJdeqnV02Ao26H/H4lDdr9VQ4v7SpdHh2BZRcZj97o5g7n
	 m5zvvd6B2QiCvP03WEhpT1MqyQEPraPuUP/wkSLLfi5vpickz7hDCIr4Bb/Oo7npZvGsi
	 Lv9oUuyZnDkNGrIFpf2yg/N06cpsJ8sUili1cD3o/dlrkRMyw0s7kv/mvK3U9C7J9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=AwyGcHTL;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="UHs/396f";
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7C5606A322
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 09:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=AwyGcHTL;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=UHs/396f
DKIM2-Signature: i=1; m=1; t=1798105856; d=exposition.systems; mf=PGIxYXVr
	bHpmc2szZXgzNGF0dDNzZmp2b2doYnY1bTd1ZnRkcnVpaXEyMm0yNmJ4YWx4dHFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LXJhaWRAdmdlci5rZXJuZWwub3Jn
	Pg==; s=cf-bounce:rsa-sha256:CZZ2JJUECD64p3a73fOM4dyAILQ5hpsLz4y7CILu+2Sq
	MhbzfK4hchKDrbNVbQU+bI70RmvPmqzcUQUFQNQamford1Q9A/+bxh3utTy9QPBctaMSXiHO
	ZLoWuNtY7l9mE0aF1Y6LfhM9krd0qfpGlmFUWFKpMjppoyucB4IyEYd3d3n+KhnZoCHpspLv
	glCO3McpE1FAyYiOmXx+kwg9OXyO7yP7Ku8gcsfZj6wGNwd2CPep3EWUFNPycEC3QqOK0u0p
	o8IJORGC5+NIGpvkHBIpcG8KXrzwyEgviu0L5FJ885kmoIRS7V/ygsji5cdmX92ZZh23BNkk
	BZMoiKdR1w==;
Message-Instance: m=1; h=sha256:Vr7Pl9ymBm07bgfwUpDiYMG3JjMYL0mugAxe4yb0
	/Q0=:JDq3tkvlZLvY0QjnCqL9nMihGJ/lNYYJLU4ofi0yvrY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=; b=AwyGcHTLA6n+a/3qMKAGbKQRqc2
	jwkIvRD7iyPCw7NY5QQrtwtuy6oYx+Z+CoHQ6p/osgxiccXyk5b7BwDpJ4xWpL3kjAjIhya8Tbd
	tpRs/28VoMjohzZjPIusHOC4TVg8aqC3f9IHqIGkyteMDSsgruKZPeZt/F3bMowkvmCYln3/BDe
	YOHAHm8TL0Li5Bto8yVavxNus51ThcgPYTU59cNP0I/HgsuCTrUzuN/AvJMJfNrIgOEtg1aKd15
	wt6UfJVMX2+T7ILRJxDUk/14ACfTguKKH+J4ALfA+3/MKTH/Plh8OpePTuzDfXVc+RkB840c3vf
	qEXkdfPZg9RVrlQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=; b=UHs/396fWg2mwpenRIgz6ZpR9h4
	DCL5zuISocRuMjDgK80xyc0HwF0wnHTj6sCE52vI+Ue/kPSPcaJmxVECGsuBfUB0H2xPpRdo7cW
	NGVSSl8wqklZdtbVigNgYIPF+Wh8hywNfhti6jAlR3PUxjmMidtFzVvLvKD1cIETcvd9ZMxV/2S
	HaTPE+zSte5Z6SL1eiAB2YgleGqEWOSL230GWkUJPBtraCw1Mwl3+Apc8hFTA5Nc/koWfGY6zL7
	2r6/u8WPBjn6GnsMRCgZRJ3ptvznrC31/E41Tk/2gJ0rKz1zFR7CWWVI/4BUN/HOIMs29dXzDyn
	bFsOZGgazLTBI2g==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:52 +0000
Subject: [PATCH 3/3] md/raid5-ppl: check entries_count when loading a PPL
 header
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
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

entries_count is read from disk and used as a loop limit without a check.
A header with a valid checksum and a count above PPL_HDR_MAX_ENTRIES
makes ppl_load_distributed() read past the header page. KASAN reports
an invalid read, followed by an oops.

md never writes such a header, so this needs crafted metadata.

Treat it like a header with a bad checksum.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Tested on md-7.5 in QEMU with KASAN and an edited header. With this patch
the header is ignored and the array starts and resyncs.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 9dc3e5ee8..4638141a5 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1131,6 +1131,15 @@ static int ppl_load_distributed(struct ppl_log *log)
 			break;
 		}
=20
+		if (le32_to_cpu(pplhdr->entries_count) > PPL_HDR_MAX_ENTRIES) {
+			pr_debug("%s: invalid ppl entries_count: %u (offset: %llu)\n",
+				 __func__, le32_to_cpu(pplhdr->entries_count),
+				 (unsigned long long)pplhdr_offset);
+			pplhdr =3D prev_pplhdr;
+			pplhdr_offset =3D prev_pplhdr_offset;
+			break;
+		}
+
 		if (prev_pplhdr && le64_to_cpu(prev_pplhdr->generation) >
 		    le64_to_cpu(pplhdr->generation)) {
 			/* previous was newest */

