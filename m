Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019852;
	b=uVfwYeJA/xJr3ozUGbeYs2zbxTtCSW67YbW9K7VOgBUEnmGp6FzJVu3l+tC2pzsXYIJJ
	 AEyUXKsTUWGne5f7VYD+hZIRyr66vN1vW73jSJs1kPg+Rh544AHFvreFLvsI1GQO/GXoM
	 wQyVtK6Uf6Omm6JFsFKfHMK1DWrSAZGwJaDtGJiejqRazUCTCUfe0awNT/Cu3gLpV2GMI
	 myGBN2U8hYp6INeawSQrnygdRBwnZcG+Lx5DUDn6ShHBA4WWnB2V69d/mkj5LldUhObis
	 n/amj7wICFuAc5aqeIJat3y0mm4ccxFfk+XPEDJkwt0U4p1hjftzkqQtHLoAFcxoC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019852;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Uo0i4pCXovC4mEC/N6CQ8hjryYYQEON5EtI96LIjzcA=;
	b=lvXCrDicQvXyKw8g3YdTpZnmXv+Z0cjqlPluR4jSvY4q5GJ9tnoXs2fnQzMy4IJ2l4C2
	 8Ph4sFDSboxeUcChqLrRn62BwMwxCtYLtNIFSHIdM9Ga8l4dZW0SP7rbw0DGWlFkaRH9/
	 2BsG/4sGOS7BoW8OhZ3DT7szUO1TOYNYdHTWaXUGL8xUYcDRBv56tZDCPrO9686+UWmSc
	 0PwIxNA0r/7yxYkILod82aEcnBb2LbUbiOGqKU/BKutJyh/1KESh5dorlmrNdqLJu/cWn
	 WUynW3vEC8WlRcyQPikCLIZE5gX9CX+JpgEexwvel9aa2CgZXfo1CePOO71z3ZeMJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcdmiDtu;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CE3606A337;
	Wed, 23 Dec 2026 09:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CE3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcdmiDtu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uo
	0i4pCXovC4mEC/N6CQ8hjryYYQEON5EtI96LIjzcA=; b=mcdmiDtuzCM4rXxcML
	TpHoNldM+ACZ4EvrDCZq4r4iIBqpgdoOY2q8RMuRjO2TP6BaBQQCCKfSfCLi9qnz
	1EMF6bMUU9MuXrTC5ZBAGZz7FoBISh0Zlt0jNP2qhrQPdxNqOMwswTt8Ga/aDyke
	xgxtsoNMWPYVmpK/pvV3HAA/0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S9;
	Wed, 23 Dec 2026 17:57:08 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/9] md/raid10: fix wrong page address for reshape read error
Date: Wed, 23 Dec 2026 17:56:52 +0800
Message-Id: <20261223095654.847848-8-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223095654.847848-1-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S9
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFWDGry5KrW3Jw17JFW5KFg_yoWkWrgEg3
	WDZrZ3Kr1Ikr13Gr15uw12yrW2v3WkuryxGF4vqFZIvrWrZrn7ur4UurZ7tw1UCrWUXFn8
	Crn8Ww12yF1DAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0eRRtUUUUU==
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hSJOGsrmvQ9AgAA3q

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
index bb54a538c743..9dcbc2839160 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4959,7 +4959,8 @@ static int handle_reshape_read_error(struct mddev *mddev,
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

