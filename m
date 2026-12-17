Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472811;
	b=3SSChztK0dRWOcZ/YX3z3FGMy4scVEVf4es6JeTTqeBPpvTPVZhvH05q1VT2junwkUfO
	 fPDVp1182RAMG5ZjDABzYn94lBKIN+R9P0jXIf+n+YerILk7ZVrnnc3jG/eKWeKOOLvit
	 yX588xiFLiA/c1Lu7fzpHZab4vL6tyWfz1ghAkXH/xOB+4WTBbzNV5s4ZUeqkz4JGl1oP
	 xRVrghPxFgYEl/B8sVZeQAXZr4eP6/6L62VdMeOd7iP3T8/jV/7gWHZtfsGKn2wIOff9S
	 /HbKxH2OOOmcC5g+33SGe6FbT5srrkJG0ED7ERbBoRrV+Cmx/drD7g85gZwoVvwma9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472811;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QVWEB5CO/YfmVarOrEgVmysaR3corwzkIikFx1LY1eA=;
	b=ty8zNvDIwvmYghbXoJPqDNLjlTpQ1kY/mGd4qUUvaGiGjqg1BmXUb445lVMibR0YiPr6
	 y/F/Fte17jJHDjvPj6wLAJG61d2ZPJs1MROXvW77RYlxai4J3fsKfeQqTzbwrNAcHqNtr
	 exziej6Ghhy6MbeAb6bC324t1tQUTBcpfcAKIYHg9zOpXfhvSJf77BDXH7zirOdwyhw04
	 S5qwYr6HiL+G0LI830w3qXxPqrJ7HUMHLHlrmg5gsMi48hvfC+YTV75nGOnpbo3Medfmg
	 kP5/QFa0hVULA7cXYw6cEeQ+wXenTGPt9ashk3RQZ4x6WOQcXkGajY0TAK/i2uAOhRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=W1xmgDCm;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEE8606A32E;
	Thu, 17 Dec 2026 02:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=W1xmgDCm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797472807; h=From:To:Subject:Date:Message-Id:MIME-Version:Content-Type;
	bh=QVWEB5CO/YfmVarOrEgVmysaR3corwzkIikFx1LY1eA=;
	b=W1xmgDCmcaDUR8GONs+TACJlDN8EzU/cwyi43Yu/QOtKFzxUa+sq1whLezeVnr9FPURK2/cKhvq1N97WenjHYtvJWZZBIq1AIizRbIs3yPSgUnTwzaU0ocY9G38bN47iGgJhFFLz5K7wc2Bjtl461Y9xV23txfXSAlQWAn/SbPg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHa-CUf_1797472806;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHa-CUf_1797472806 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 10:00:07 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Yunye Zhao <yunye.zhao@linux.alibaba.com>,
	stable@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	linux-raid@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	joseph.qi@linux.alibaba.com
Subject: Re: [PATCH 6.18.y] md/raid5: clear bio status after waiting for reshape
Date: Thu, 17 Dec 2026 10:00:06 +0800
Message-Id: <20261217020006.39898-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <2026121648-silencer-designate-b948@gregkh>
References: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com> <2026121648-silencer-designate-b948@gregkh>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 02:26:06PM +0100, Greg KH wrote:
> On Wed, Dec 16, 2026 at 09:04:53PM +0800, Yunye Zhao wrote:
> > The STRIPE_WAIT_RESHAPE path sets BLK_STS_RESOURCE on the md clone and
> > md_end_clone_io() propagates it to the original bio. A successful retry
> > never clears it (req_bio_endio() only writes bi_status on error), so the
> > IO completes with -ENOMEM. Clear front_bio->bi_status after the reshape
> > wait, as the non-split path of upstream commit 661102bb87e4 ("md/raid5:
> > split reshape bios before bitmap accounting") does.
> >
> > This is a stable-only patch taking just that status clearing. It applies
> > on top of commit 418b3e64e445 ("md/raid5: Fix UAF on IO across the
> > reshape position") queued for 6.18.y/6.12.y, which replaces
> > md_free_cloned_bio() with the completion wait.
>
> Why not take what is in upstream instead?  That's always preferred.

Hi Greg,

The upstream clearing is in 661102bb87e4, which belongs to the llbitmap
reshape series and depends on the reshape bio-split infrastructure
(mddev_bio_split_at_reshape_offset(), added by ffd3e73d6e0c, and
conf->bio_split). None of that is in 6.12.y/6.18.y, so taking the commit
whole would backport a feature, not just the fix.

6.12.y/6.18.y never split bios at the reshape offset, so only the
unsplit path of 661102bb87e4 is relevant: clear front_bio->bi_status
after the reshape wait. This patch takes exactly that hunk.

Thanks,
Yunye
