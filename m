Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624635;
	b=0yiuAj4Lx4QNDA/muWsbk5pd4jEyISdKbQtHrliGYIJ81aL1XYtERdzRzdIXV4UyLr13
	 /hqwAUPTiFzkRLsbNeZpFo2JeJMnYud0gPLuAm+a2bB1mj55MXN84GDRc/1xYNlYqOQiY
	 l3kEHIhWh3jNltynThV65o6GRrFvUR9Z49hX9hxaxbzz3t0rFHRxkTZO9ppp1sqt+4qT6
	 MBzqRyeA42RklfU/pdQu57UNPY0J2fPJO70CIQCssdhq5FIIKY+YUFdqcOycVCN1jfwf2
	 x/NE0s1/6eHQf4f1Npg9AT3qgrvjo6PrZC6XiGZA8Ervox+pDIaNmxd3W1XL3FmFitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lqOnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=;
	b=tMDOXma9Zqox4dr2kdwNKB0s0y8xU+2cmYT81FixmgNuZwolvzS2uR/wakv5YCKxTJmu
	 SjJ7kdjheHOsjVGfv/2SMZ4wxRvOqR3VyYHOsUYJNhNgUQ5sCjVjuNrtxg81oAhU4EhC/
	 RNy+i/xg6Ga+7dImbebeF7tbHI//lpt1FTctUzlb8Oc3c5nH3xKhNYfFr86k7lyJC3e8w
	 nIzatVd0Wz7ec6GZ9DSHEflaiNKGZgUBYcoCUC6+3nQujunNQbPZe3XATre3tCthhYZFL
	 y0XNtn1pWaRh/ik4p6EgxFjnHyIXA7PPwVdKKgAHrCYb6PMGxvUCPeyPfTobDytbsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AW6znnEd;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4391A606A686;
	Wed, 30 Dec 2026 09:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4391A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AW6znnEd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lq
	OnO7PM4jc2siPBlPNPcCsA2utDOjgeqijCvBX4bRc=; b=AW6znnEdlpr50+lRio
	4tCw5NCvkPe10vb31UYst9S86RM3SuhWIj0IKRvEBeh4mRYOhhjEv7mKErcJDeAb
	RA96DbJWiVDHd0NlfZ8XREGqKwioptV/5RPM7x6VvoUIA2gGbriyjT3KNioSJLK2
	Djnc9/ncmq6sjzE4EJiS6fha0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S3;
	Wed, 30 Dec 2026 17:56:49 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 1/14] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Wed, 30 Dec 2026 17:56:30 +0800
Message-Id: <20261230095643.801655-2-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230095643.801655-1-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw1xpF
	WIqFWYqr98A34UGwsFya9YvFyYva1UtrW3Kry3C3y3Xa1Fy34fKwsagayjg3sFkrsYyr1U
	JF1UZw4DA3Z7KFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMrW7UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gF1JGs01WGieQAA3+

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

