Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768747;
	b=p7pJLXFe6uL0LQKLMH81AjJTYkKroV8pprOyl4W4tKM0n4wU1QYQTzWZ6YQe855XMO7O
	 U9AyfITmCkqwGeC6WV0FrmN1sJtrFC+pFkmk2Th+yx7Zc8NWJxUnpldlrkSqV/FZfBpjs
	 xRpxnLnQUPGdZ9H9uD5UcmITYL8mTPsKtpsT8ereO+Bn+AALjjmbEpjf5wiSGj/BCWFtK
	 0UblHHtFcihi9FuFHZ7EypkZ/+EKHm5U01YpO5nwzahomlNAUAW9/BELRFRB8PdaxKz9A
	 bOrkxqMrRoA4+14kuL9jlU78lC/U02TWqvR0CLKvBM1BuqH2GKL5opyYjXfrj8QNHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768747;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lqOnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=;
	b=CZFbsUWfDvZ6U8Od5lbU1nLg5iwVSCgyyDmtlZSgtWxOV1MOPSyFJusC2JLSL1Dg46VH
	 MSpDbMcIQBQNMyWuMQPREvjxD6v0vhljry597S+5cQyWfbVSnRVraS3lMZECHfyC0SsTd
	 3vchHFNyTX+1IFwOheTzvY/YdFYwHcVevsoad3FhwcTOga+wzU7jU3SOVQ/Qaa18iojqU
	 X66xwamGrQWZFeZShue5aEY0CWgXWmMMBVOk9SvKwX0gzu+PvQvebWF/75Evfj7GzMXU7
	 3mwT8+DQeGwBS8gB3wpNYNE6Br+LelmCJQrFninCx7qR0PxCwaSExnpJhG3ECIyuotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jFcmTcT1;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF846606A683;
	Fri,  1 Jan 2027 01:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF846606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jFcmTcT1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lq
	OnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=; b=jFcmTcT1dLxTwS0imP
	251YogljZmFjHdXqkStPcLP4ykqUCRa0YIIiywEJpmP/MXtlA5UQayyczFBDE+XG
	RlXXYxLsexhU4PsJy0EpCyuXDaAtz9Sd2g940KqdlrHHp89WRwQiivwYoU74CUxT
	+FhSPEPl6c1F0vE1Jn3OCVlRg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S3;
	Fri, 01 Jan 2027 09:58:45 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 1/12] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Fri,  1 Jan 2027 09:58:26 +0800
Message-Id: <20270101015837.38477-2-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw1xpF
	WIqFWYqr98A34UGwsFya9YvFyYva1UtrW3Kry3C3y3Xa1Fy34fKwsagayjg3sFkrsYyr1U
	JF1UZw4DA3Z7KFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UM5lnUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hW-bms3CFUcRwAA3A

From: Li Youhong <liyouhong@kylinos.cn>

With serialize_policy enabled, rdevs_init_serial() allocates serial
resources for all the rdevs, and the normal write path of raid1 checks
MD_SERIALIZE_POLICY, then uses rdev->serial[] for serialization
directly.

However, writing "-writemostly" to a rdev will call
mddev_destroy_serial_pool() to free the serial resources of the rdev
unconditionally, even if serialize_policy is enabled. As a result,
rdev->serial is NULL while MD_SERIALIZE_POLICY is still set. For an
array with more than one device, the subsequent normal write to the
rdev passes the check in wait_for_serialization() and dereferences a
NULL pointer in check_and_add_serial().

Fix this problem by not freeing serial resources for "-writemostly" if
serialize_policy is enabled, the rdev still needs them for normal
writes.

Fixes: 3938f5fb82ae ("md: add serialize_policy sysfs node for raid1")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890fc1f4..93d1e08f069d 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3233,7 +3233,12 @@ state_store(struct md_rdev *rdev, const char *buf, size_t len)
 		need_update_sb = true;
 		err = 0;
 	} else if (cmd_match(buf, "-writemostly")) {
-		mddev_destroy_serial_pool(rdev->mddev, rdev);
+		/*
+		 * With serialize_policy enabled, the rdev still needs the
+		 * serial resources for normal writes, don't free them.
+		 */
+		if (!test_bit(MD_SERIALIZE_POLICY, &rdev->mddev->flags))
+			mddev_destroy_serial_pool(rdev->mddev, rdev);
 		clear_bit(WriteMostly, &rdev->flags);
 		need_update_sb = true;
 		err = 0;

