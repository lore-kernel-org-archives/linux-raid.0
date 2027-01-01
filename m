Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768770;
	b=MwixT5ZJBDwIzeSxL3T4FlHrHLFmMPz855a2lVz+RwpdoA1pYOuUBr5YWVgB2If7yOeS
	 vyqe8cGBIZlWy42zTb/hzXCaWZ/TSemB8gwkDmtEidPeoD/DxxqBhxBOydi8mgFagv8cz
	 6AxCdnMYsFqOae04L75jbfQ1l0NDbqKnNsGaG3NBOrgYDg5mROn6evmDSnP3qzOaFTzQz
	 5Tu3mjeYrRw508bkvMDjby5AI0TBMtSoFww8hx1FZSpH112BBnod1LaJKFja+n+o7FQNS
	 bwTbmFWyKEtGX9+y/gTTR2YPZ9+K41bhNVnIfs7PoQtvqmIS/zLRj1cQ87Kh9BVY59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768770;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2JGQEywijM+hS5yTFmtJwYZocoB6hZXqJpfW/+ZzXi8=;
	b=vdWH+ftlZZ4p3R/1ibrQ482wzSoP8/ZZQGGqSrKW87fsBp31P1BzK9NGU7lKB1xy15bv
	 EFbF0U6IALsNn3/drZ8wCg7TWQBWQRS0ZOeddM4cCuaq+WdsCBNcCoROWmyWG8zQhWI+p
	 HkPndlXc8DM2qoQHyKd+MQrn/xjveOo4cQPlgSa7V9CfW4hti311qT/7r83qHNtI3q+Qv
	 kdenOWifPx+Ux7b6G/V8yjk59QlcTv5IsZLavuISYYi3uHBmY5vifOkpkzuSrcLvuZL3l
	 18UlvNi3rNXZYTB2NSKc0dfl3ShNpfCirriN6qsBYDfseLFSXQW0oCqWeYhDRB01BFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Ol/H5MZY";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01AE606A31F;
	Fri,  1 Jan 2027 01:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ol/H5MZY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2J
	GQEywijM+hS5yTFmtJwYZocoB6hZXqJpfW/+ZzXi8=; b=Ol/H5MZY1BUdknYlaN
	mwdq7wxpm1p9mFBZ8j0v4070TxMvOX5s5ZxAfxSmAO4UbCgTvdyeVgaL8+GiO2sF
	XU0cLxkYScG1+wBRKPCJ8AgXMtNQj/HKbCib+puJnkwJiA3KwDMBQp2lHWEhCcRu
	Rt1RSzjP0KEg3WFbxOoa/VebQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S10;
	Fri, 01 Jan 2027 09:58:53 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 8/12] md/raid10: fix wrong page address for reshape read error
Date: Fri,  1 Jan 2027 09:58:33 +0800
Message-Id: <20270101015837.38477-9-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101015837.38477-1-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S10
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFWDGry5KrW3Jw17JFW5KFg_yoWkXFbE93
	Z8ZrZaqr1xKr13Gw15ur129rW293W8uryxGr4vqFZIv3yrZr97ur45ury8tw1UurZFvF98
	Crn8Ww12y3WDAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU05PE3UUUUU==
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+R3BcGs3CF0AlgAA3K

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
index e32f0f1239ec..45affad2b936 100644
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

