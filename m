Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331751;
	b=KgRLTWM01+pOAh6dUZ3fkKw1NrSUr9hAewaZbfQTqKjSxRAhIr3lrvu94Rk9nieALzFR
	 CDRKwwFJC/C2kB14BYF+/bDuHc0C/pRRCf0wvQOds2ULMU769Epf2QficqIEDH0C8Rb8f
	 HOYaXo78I/+8ObZKS+Q+DXS6uYozezvlYTvPkRjNXh2e3Bqle5YTLYntlA5IN9IWHhDGb
	 6sjdp8Hf/2FOZPVs8EFVmjlfrBRqEyebHjSsAlE5bhzo/EBb47HGrT81AM++UfesfDLla
	 PaE5qGqAXpS5DSIxDmou4h0ALu4gV7gDzC+Vj67Yk3hmyrASXUp2qf53DSGDHovp2Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331751;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/HLdtUC1QNivIKTS1gz9MwsWpM7JfrOSwxTkjERZEs=;
	b=NgiN5Utytnzulc3/njC8gsw9d1/qjHZ6wDhiuekA5496M1ke4IWQaeF17c7opvN5OtG+
	 VXrA+TL+c6mM/sH2zJPE/aF2jD7sHKxQ6mX4YhmwtsqG6tRTAnyRrSnD1IM1/6JRJ2GXb
	 zX6rOCyX+ATmBDF8Eejmue8IbtYIAvvzaCyKzzkCiiPdvVgpgditFEtmBmisN7Bcp90UQ
	 W4biBZs6vy6cG3mzJRxsAKfdiRzeZh5Ro2tFH/1hreLOmRb8MN/j+Grliyu3scCVUg7qJ
	 hZPl7wESPfZQiEa6wCBjHeXhm/uM+701fSYu50NuL0kwCAhcTWtJW9mqzWIzXXd+heA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=H9ioFnUc;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75D3606A327;
	Tue, 15 Dec 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=H9ioFnUc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797331740; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=+/HLdtUC1QNivIKTS1gz9MwsWpM7JfrOSwxTkjERZEs=;
	b=H9ioFnUcp4pGiXHATpM5YzhNqgPYHIUwkwaTqrlMFGGX2PFywYDXzdDIpLtH2+BwbwAoqHoQX3iIPY5dccD5WcsV6O7+4tx6FjVKUjvAeflqvRS9H3c81bhxMUQYy7nzRNQ0u6Px4E4eAG0LF4RE91yfMEuGnfpTGX+IIfmjRYY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHQ5zpk_1797331739;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHQ5zpk_1797331739 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 18:49:00 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 13/17] dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume
Date: Tue, 15 Dec 2026 18:48:59 +0800
Message-Id: <20261215104859.34033-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <sashiko-outbox-270344@kernel.org>
References: <sashiko-outbox-270344@kernel.org>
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

On Tue, 15 Dec 2026 10:00:18 +0000, sashiko-bot@kernel.org wrote:
> Does raid_message() fall through after handling the "frozen" and
> "idle" messages instead of returning 0?

That is from patch 10 (cd32b27a66db), not this patch, and is unchanged in
mainline. See my reply on patch 10.

Thanks,
Yunye
