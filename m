Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584105;
	b=shxTZG3G7qYewZg7bnop/uWwrH1kLJd4vYnIbjg0IiMo2cEHI41EZlDefxpG/MUFSg6k
	 D5suvDP0Kat1xVo326xUWFiwJPVOmbnSX4XQ1pXjn8SRDpAPY2JUQH3rvb7Gg2wPqWN37
	 7UhqCsnviCl+3pnpwOzQX6VAyY03yqNF5dxo5CJMKS32YlGSHhQzu7U1l0U3Mn17w1poP
	 ZYqmw+71TuBQWgI2/si538uW2vyRGHO/5AbyNTB02PTqgPnWKaNJj7e/mkH477C7e2jpk
	 M0mIJ6eDkGK4wUKbS//LEgEaWORp5f//SbRqmngjEobmizQe1DzBN6yCqglNIsjzIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584105;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=j2qp8RJhjXN++dTe/5lofCshsLIhj0vyzdd4h3eK/E4=;
	b=mFOAVjGj8J90R4NI9jyVJDXlbWfIhy59GynFqRT64/GjKZcJSmspzAfRT/QjWrxpE392
	 Z3egUpNkExjgEwAB1YisQEwPKXDV++PjouTIdJCGxO1VO4U8eRVIENwOred7wyQlVHahQ
	 NoyIVkVeUGdm5ycrZzaNTWJd7PPnqhc76hEHdZCLP5MSz5okPs4MJNWY4hIwAsjy8Xfcb
	 tXud1ZliqWOBOI5uC2Ho8qIzZfPKu3FAqFTFC9yfnXq7HGTAqMDgjoYlqAJl6D/pQQr9Y
	 HRI2CGfQjjJLP9nBDTeLW1jght1mNgmD7vFT9JhN1MfcSIeAxggPhdNKg8EFEbn+M1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fvAUUKnj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5419606A32E;
	Fri, 18 Dec 2026 08:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5419606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fvAUUKnj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=j2
	qp8RJhjXN++dTe/5lofCshsLIhj0vyzdd4h3eK/E4=; b=fvAUUKnj6xFXX9REgw
	BAymQOTOvGSMu6SWfJg7QTl7tvs4aMpSEHuW6GBHaIRPDHksUQA+6g2dh7GG7R47
	HtrhiUCrj86U1af5WOyGflhkWgLrZgJba9aUixZJiKU/Dx7vbHoD1gaj6odkgbij
	DPY2GOAikpzygNrTLvMO9o+ig=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S6;
	Fri, 18 Dec 2026 16:54:33 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 4/6] md/raid10: fix wrong page address for reshape read error
Date: Fri, 18 Dec 2026 16:54:23 +0800
Message-Id: <20261218085425.1168894-5-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218085425.1168894-1-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S6
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFWDGry5KrW3Jw17JFW5KFg_yoWkWrgEg3
	WDZrZIyr1Ikr13Wr13ur12yrW2v3W8uryxGF4vqF9Iv3yrZrn7ur45ury8tw1UCrWUWF98
	Crn8Ww1IyF1DAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8EzuJUUUUU==
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3QlTAmsk9MmpfgAA3g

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
index 92070d82c43d..1d2abc6a0ecc 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4950,7 +4950,8 @@ static int handle_reshape_read_error(struct mddev *mddev,
 			    !test_bit(In_sync, &rdev->flags))
 				goto failed;
 
-			addr = r10b->devs[slot].addr + idx * PAGE_SIZE;
+			addr = r10b->devs[slot].addr +
+				idx * (PAGE_SIZE >> 9);
 			atomic_inc(&rdev->nr_pending);
 			success = sync_page_io_at(rdev,
 						  addr,
-- 
2.25.1

