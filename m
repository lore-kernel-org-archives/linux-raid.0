Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331744;
	b=azDZD4168ibutxoIl9kVrvOtnjwBhwFFwy9L0q9ppf6U3jma42kCoEdvRzXjmOFXvyNj
	 sJZ2tKiQ17LbVJqmzn+lPnWuFY5DycXPDhaPtjeuRHdI7iPY0sLTwgE9GHRVlbGB0yrIl
	 FKlPlC1gHf2quHt/vlcmyyw356uTZ8j1vDfd49xeggDBWFBtAQF67YHgiQgRGk6KYMPqY
	 GgzxCtjQ4rBKuL+vuNqxGNCsJHPNGFVTPO1MzJdFkK3z7MKZxHIsOBO3OnxKo4T8hqJon
	 eE4Qc3lVJcMTVVnCvLgq8uZmpQtDAZ26/YI0r9Hu2fn/5RIjNBeaDxbRByM7o27E6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331744;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bM/6MOWzNrQHGAxVO+SAdJZsQlSOfd3SH+QSCIId5Co=;
	b=al+dLS3FowAzJUZ1ftm3kmL49FxD4x9Pjb3CzoJHXYtQtWEb4W1rldJmeppLJbVqBTsT
	 SKKBk7CnZo6zNHqZAPXyvkRrX+SOvFhn8+ZptG4IFUAkm4t2TaDetly6pE0NJsHQ0T03E
	 gUbwN529OICtqsDlep2jn/rM0TrJ+fRT5KuKyEWGftxzRA7suSIw1EIu1eQnqcHviYAIm
	 hjGBRU7onTAyC7EUPOX/w0H+x60Pof8g9XOMCMfI1HhfdToOz4GVEjCNkKCkcVDWi36SY
	 iVrzeDYb4QyZIgCf1UK+NgfMdVez3OXyiVU5VUC4xXK+KLgGVkofavOfpkwUTa+ldKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J7w7+wNv;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD4B606A683;
	Tue, 15 Dec 2026 10:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD4B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J7w7+wNv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331739; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=bM/6MOWzNrQHGAxVO+SAdJZsQlSOfd3SH+QSCIId5Co=;
	b=J7w7+wNvrYmFPRH96DgRDEIKBvGSbb4Dz2H3mTAEkU+nZG0Qi09OesnEKmt+r5PD5ESfd4by/9Y4iWrZw4i7Z2XaivOgVEwemcE1c4N+wO8PiFjKmrP0QB6mMDZVCr7mRvB2YEidzY0B0/lFwWMqMbVotnzdv4MVUAItQ0UjRyA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHPvY0e_1797331739;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPvY0e_1797331739 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:48:59 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 12/17] dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape
Date: Tue, 15 Dec 2026 18:48:58 +0800
Message-Id: <20261215104858.33955-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270358@kernel.org>
References: <sashiko-outbox-270358@kernel.org>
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
> Are the "frozen" and "idle" branches in raid_message() missing a
> return 0?

From patch 10 (cd32b27a66db), unchanged in mainline; see my reply there.

> Can returning false on every false return from raid5_make_request()
> cause spurious EIO on valid writes in 6.6?

No. md_write_start() false is pre-existing 6.6 behavior; a false return
retries (native md) or requeues (dm-raid), never ends the bio with an
error. This patch only adds the STRIPE_WAIT_RESHAPE false return.

Thanks,
Yunye
