Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510687;
	b=zrQgwOKkEs+4tve7g3jNtaMhgFP+6wELEBW3nyj9uL3uC6bY8jbP4txALbPexyBziBTm
	 83Iiz/nLZWtTrUGm+qCv/Eer8h6Mekra7mkNc/cFJAQ865AaWKg5CQkIOhgZZqPKb0ylV
	 VqQ+i1Memh8zvYv0ZKICNqt6ehDrgeJlnTEe1cVI/yxXnsOWbAQoz2XeZ0++7sX85oujD
	 KXMMb2ZYvaXTMUhMwnfcgE8km72yp9IE4Z3K99y1x08kqSoaVxaTe9QSfp9RZgpd0e+tZ
	 c94q+J8ljxGYPQiIoRbv+wPmJZJ6xTi8hAdfn2zDby7oROTL9kPjPe3hNCjhvDur4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510687;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pTcfPQm666QbtFWeBCHsKrQzV5prJuPDaCcqa9Cg0KI=;
	b=iEnUHa8MYRsWAwFL1Un/rLNgYQstE5za4us37CSCKtEnTSLq7C/OIZkqHmJ97yuLBc4O
	 aFSF1G/LJ9n4H/cHvko3IWRwuMKXhMumAsM699TxWMABNPbdGbRSKeA2ekB57nWKlO10n
	 A1F2MX4xf5QXGQKwqHshGhgyWbYkzqZqQeLcAuNK6KKVz+hid6WbyiInEAuldIAv5glKI
	 o2brffzlPk98kw4C3hrap1mB9RIuDtM+ev9NzwG1glik3HOakX6BgGd4nkuQXavmi3iP9
	 SWCoskb4Y9qbNw48jE7DQH6lx2LoRsbp83SaSwQmdRbYLOdS4QkWhukqsG63hdtNrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ddoql1Rp;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549C5606A689;
	Tue, 29 Dec 2026 02:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549C5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ddoql1Rp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pT
	cfPQm666QbtFWeBCHsKrQzV5prJuPDaCcqa9Cg0KI=; b=Ddoql1RpbYWsW5uPBK
	PLQASKF7zTH61CjNwpSKYTQt2uqwTiphWDAfRiu2jgPUFGVQqwsOMiPYdRMNT0QY
	bN0pjoQiAwVLmmG4l6N0zi2P5JETgZK7DE8l8LQnEcmKAw8sgrz/Tr7D67LmqdQB
	vEwbsESOm4pLWiC26Y5t7CsNM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S10;
	Tue, 29 Dec 2026 10:17:50 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 8/14] md/raid10: fix wrong page address for reshape read error
Date: Tue, 29 Dec 2026 10:17:27 +0800
Message-Id: <20261229021733.3418651-9-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229021733.3418651-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S10
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFWDGry5KrW3Jw17JFW5KFg_yoWkXFbE93
	Z5ZrZaqr1xKF1fGr13ur12vrWIv3W8ur97Wr4vqF9Iv3yrZrn7ur45urW8tw1DWrWjgF98
	Cwn8W34IyFn8AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0eRRtUUUUU==
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3g7Ab2szGE7mywAA3c

From: Li Youhong <liyouhong@kylinos.cn>

handle_reshape_read_error() calculates the address of each page with
'idx * PAGE_SIZE', however idx is the index of the page and the
address is in sector, as a result, data of other blocks will be read
and written to all copies by reshape for pages other than the first
one. Fix this problem by calculating the address of each page with
'idx * (PAGE_SIZE >> 9)'.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 1410d77d79c5..350197cac7f1 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4960,7 +4960,8 @@ static int handle_reshape_read_error(struct mddev *mddev,
 			    !test_bit(In_sync, &rdev->flags))
 				goto failed;
 
-			addr = r10b->devs[slot].addr + idx * PAGE_SIZE;
+			addr = r10b->devs[slot].addr +
+				idx * (PAGE_SIZE >> 9);
 			atomic_inc(&rdev->nr_pending);
 			success = sync_page_io_at(rdev,
 						  addr,

