Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.226.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843199;
	b=sVxBtTx4Cu8Db/1sSo7sQA4adcKTUijP/F8txpc4XikozA9Dq74CUp9AeKuPj8CUQR0G
	 AXV14twLJMCVYdFrWuGG4Ce/kEBDIMUmV2ItnOPkJmOJN2V3CagrsyIEdp61D8FDF8QmX
	 8rm/hVTujevWRHZ39aPLN93ia32ByhM63vCeZ5Uui1vSBKxeNzhsnibpAcUibw3O66N1e
	 SvzxlDUqDHCYma8AHBMFnldOiI4jwp8qYWbR8ysJ9LSb++0G1tBxILuztkFgLFlX/83SW
	 PqUNdmo3yLeRj2CixlOTPLtY6aVS3fQQxn3rxt2aXWJUttsBWJ6tOwKsdzRsZGgPEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843199;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=79B2ptQYLl8z3oDl6AZwoIGAY/68ns5aawDAnP/Mu8w=;
	b=05l0+FMuLJQEBFd3so1zd+N6sKSFSbphHPBRl1CLC08D1Ewu4pl/nENA44ZpgIq12s9k
	 XwbjAuX2Z9MKeob6ChOBCpCsaS2zOi15ZfW3IS9rSsnQC091prmc9ghgu0mYknRTeU+nD
	 gLD4zCFdlUM9pm69rz6Q+c+GyiFm4q0LjOu704m7x98m5wld/yTSI05XMo8MPwsmmgAKa
	 DKRL8uM57euU53AVHUuDPi/1JXEKN+hQPdjUF2NSRhEVDGvkII1vUzLa5QwTMQe4eB2/p
	 r9mWIHENwHWOaQhRYIZO8oqFDy0yIZA+QFO96zkv45fme4yz8Usr2kH4t86TMfu3z+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YodF9aqL;
	arc=none smtp.remote-ip=106.153.226.39
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [106.153.226.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A3F606A337
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A3F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YodF9aqL
Received: from sakura.ysato.name by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261221085311088.BREG.17441.sakura.ysato.name@nifty.com>;
          Mon, 21 Dec 2026 17:53:11 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id A79311C0494;
	Mon, 21 Dec 2026 17:53:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [RFC PATCH v2 3/4] md/bitmap: keep dirty bits of a degraded non-persistent array
Date: Mon, 21 Dec 2026 17:53:03 +0900
Message-ID: <20261221085306.106606-4-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221085306.106606-1-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1797843191;
 bh=79B2ptQYLl8z3oDl6AZwoIGAY/68ns5aawDAnP/Mu8w=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=YodF9aqLUFRiqYLaeZ3TsB/q4wF+dG6cucWnzu2qSiDjgiDkmKsjR3y3n0jIrSQzqhjPrcRg
 V9TAGxXaqHrXVCSHcxFwjhYWxRx1jcKPTyp/ZGOn5iTNbQWbJKQiypSumqhNp+sZvvb6+mzvd/
 EL9wtFIhCtLLUKufPeGWRfMu4ipv8Q4FH82LyKHGL/cxk+h9YSEQ+ucrJn3Y53TIA67w2+qcHZ
 XZ0gKYe5XrtaWNyRPocMgsDxJWSRaeANCpYfqe4fnu7l+9C8vyQ6JsIrWtmpInf6/BCx95ZWWj
 HtM5t/6HFZ6/FsBiej2dVM/rb/HLrU6KrxpmcLrweHSPhdAA==

When an array has no persistent metadata (e.g. one created with mdadm
--build), mddev->events restarts from 0 on every start, so comparing it
with bitmap->events_cleared saved by the previous run is meaningless.
bitmap_load() uses that comparison to decide that no dirty bits need to
be kept when a degraded array is started, and as a result the dirty bits
are lost over a stop/start and a missing device that is re-added later
cannot be resynced using the bitmap.

Only compare the counters when the array has persistent metadata.

Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 drivers/md/md-bitmap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4a63edc76be3..c2ed31dba4a8 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -2422,8 +2422,8 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	if (mddev->degraded == 0 ||
+	    (mddev->persistent && bitmap->events_cleared == mddev->events))
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;
-- 
2.47.3

