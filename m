Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331755;
	b=s3iXVrW1k8JCdpIXiR0lEev8ww2gdo0McYJrZn1ckOWBPD76UwWIBcHtOQ/E+vv3RtZz
	 izhElH9gE2zrEupgfrpqeSw9dlJFUM/Q1PR9HeLD3UnCZMv5iviCDntpFh4m5C/5BTErz
	 LABECfoJ9ce5gcApz3gTSzThVG4NVAYfDU4n2Ah1JlAl6+6v8t+O1z59aj5Q1OOvNgQZ7
	 vQcES+ZVYFonPZTv5+mQEwq19uLY2BxMkqRPmK/fIHWsiE6D7ZK4rd5RHykS9dVe0TAqS
	 ScG4YpF5nhLIRHV6OMs/nI7H3D/V3KsqNfxUnW78PjWt84e6sWDTuJG9SWh8gWMq6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331755;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rvq60ChJLMmiR39tkpz2U2VbiQBhIPOcTD3BhiR+NPk=;
	b=TwSY1+mu+scbUYbTDNt6ltrPWtE2kINuWjsi7KfhFHmzOIl6upj3C/NH6yCvCN93Urj9
	 vQpxd4EenMxmk/M6pGnxrt9FNtSp3wtrpQcbfUtmgbCY8kP80YxNTt/7Zz/BS07omRnXt
	 C+H3SI5GIaQp8qVYLAYu/p5OPTTYSWGPDguf4+dWzoTqQNd+XCBtEdSQsmDoSEyoCxtlm
	 Es4l0lgyZovcACJDrawVAT7L9UtzXhEG1T9cxBorNEdVZUZtVawE921mPGkadZQDMJqeb
	 1uIQsJIF9fdulOjeEtMH2jYwdbiWuacoaAoo5AeRBmvpeyy8icb0J3q3OxeoL9m7WgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiqxnAbQ;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C66606A331;
	Tue, 15 Dec 2026 10:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C66606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiqxnAbQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331741; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=rvq60ChJLMmiR39tkpz2U2VbiQBhIPOcTD3BhiR+NPk=;
	b=PiqxnAbQ5YuIkUxyOGBoTxUL5Z5uhvy8X6HcWFxDMoxgHffMABXPk2Ph4xKvnp8i5TWKtYIEGclvgHWE83yZ+gKyVfDPi3qVFnoTmEPb/NGcAT1ht/TjHJuFaQzisbXItILsCDQFKqVNhKhrgqR9vn/G8yc3TxVdwKCwNmXLy50=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ5zq5_1797331740;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ5zq5_1797331740 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:49:01 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 14/17] md: wake raid456 reshape waiters before suspend
Date: Tue, 15 Dec 2026 18:49:00 +0800
Message-Id: <20261215104900.34107-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270355@kernel.org>
References: <sashiko-outbox-270355@kernel.org>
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

On Tue, 15 Dec 2026, sashiko-bot@kernel.org wrote:
> Can waking raid456 waiters trap normal md IO submitters in a busy-spin
> livelock once the array resumes?

Real, but upstream-common: native md STRIPE_WAIT_RESHAPE -> return false
-> md_handle_request retries with no scheduling point. Introduced by
41425f96d7aa / 418b3e64e445 / 97cb8be0fd4c upstream, not by this backport.

> Can this wakeup cause md_submit_flush_data() to WARN_ON_ONCE and fail
> non-empty REQ_PREFLUSH writes with -EIO?

md_submit_flush_data() is 6.6's old flush handling, which upstream
removed in b75197e86e6d ("md: Remove flush handling", v6.12); 6.6 lacks
that rework. It WARNs on a false make_request return, triggered by the
same upstream-common native-md false return as above.

> Can reading mddev->pers without reconfig_mutex race with __md_stop()
> (use-after-free)?

Upstream-common: mainline mddev_suspend() reads pers under suspend_mutex
only (cf86bb53b9c9). Same narrow race, not a backport regression.

Thanks,
Yunye
