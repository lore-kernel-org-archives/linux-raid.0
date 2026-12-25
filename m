Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194034;
	b=t4PrCRcZa4187J/PyU4x42o3DZt5w4ueNE+n8b/SgJ6kLn2LblJf7EIYQNTZl+x9Nj4n
	 TUu+ITNO8F1HFtTu+d46E7JJtdwnXTOx3pWw5sR9gWGowT3lJtYatdqBDGZ188SfCPDRD
	 yvwcsGAbebkri4Qg6ohNAUAVK5bMeFfLDhLEonc+4rJJmD/tRxklmEDq/uigffpI0DGdH
	 yX5iNq4GJyyMpuQGVfQvO8a03FfgqBzvhIBIYuSZoJg8jKIjd+kkWP1/J3gYFiAOoEn0e
	 d/CxNzukXJ5hGQU0kyhDktPrHgab1pu+2K/llhCwRQcle82jb+lIuFHxihn10/Wc0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194034;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EpI7AXUfGBjbUIiYPmyDrNUvgfcz5O99LW8N0LnSmOU=;
	b=OssJkx0TWirUcXZ7HdGW9h8Tk0K9FuGHTO/+WRXFez3IICSdrb5xWhZlOkqeayYweVxx
	 NC6LyayK7IQbPhH5nAo3n00jUw+FjVBiweh3VNeu/JzEIoeYXDqMHI4/anFMm7LOgxeMC
	 bf+ZXzfOP4ifpQHVbJCY/qE3z85GDdCKNsAywBhCU9sHGoZ/M7vd6AZLTFFU3jvPyvX54
	 3khfXmNCBXWJQpm9GNzirL22Z0Wg7HctYDO9D7AuDgXvRpdCRSfadwBbAN8dCQyUG+d22
	 GwoXWZlZRzCppRJosR4up2OnID7hB6VEcrk60KcfSZKxeS+HHm0qmiwOPR5WFmFVUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C2oGGyR3;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A497D606A320;
	Fri, 25 Dec 2026 10:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A497D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C2oGGyR3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ep
	I7AXUfGBjbUIiYPmyDrNUvgfcz5O99LW8N0LnSmOU=; b=C2oGGyR3lWx9hASQ+/
	N0ahT+vZ1BhMdrPsCjzOK1rLYYrIfwJ1h9szQ0izTl/4dYeCikXNkeoRiGKLe44V
	ofCZq47cDGeD4XKIV5R9o3p4xjdYlfICzUaBq3k9r0Ekue9F4El/5zcuAvr1DybL
	wtwM4iv5mrWNkfVRq+j+aoDYE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S9;
	Fri, 25 Dec 2026 18:20:12 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 7/14] md/raid10: fix wrong page address for reshape read error
Date: Fri, 25 Dec 2026 18:19:53 +0800
Message-Id: <20261225102000.793218-8-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225102000.793218-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S9
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFWDGry5KrW3Jw17JFW5KFg_yoWkXFbE93
	WDZrZxKr1Ikr13ur1ruw12yrW293W8uryxGFs2qF9Iv3yrZrn7ur45urWktwn8GrW2vF98
	Crn8Ww12yFn8CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0eRRtUUUUU==
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+hxO-GsuQ1waMQAA3l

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
index 76400b053707..81931f76b3a0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4956,7 +4956,8 @@ static int handle_reshape_read_error(struct mddev *mddev,
 			    !test_bit(In_sync, &rdev->flags))
 				goto failed;
 
-			addr = r10b->devs[slot].addr + idx * PAGE_SIZE;
+			addr = r10b->devs[slot].addr +
+				idx * (PAGE_SIZE >> 9);
 			atomic_inc(&rdev->nr_pending);
 			success = sync_page_io_at(rdev,
 						  addr,

