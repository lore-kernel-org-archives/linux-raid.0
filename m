Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584096;
	b=FQ2V34QAhHQKZE69K/40dsBBha6gSzwSxGG5c/+Eh6DOtbpy51G0Y0zlNwL+vqd10V93
	 vT/wkpJM0q3qS8IAps0SMaohR5znhZq32BQY+6JyZBXFivrpnW2kKfRBlYNPtzCTr9Qy4
	 r5ZC7gper1zM8kxJmIwhv8vSBS2pnqcsguGgEuA4X5L3FJeUeM5SbqhHihn9SmvrFi1wD
	 pbgU3LOzDHsrlE60sFTQXYVBS6P83toYDRQ/6FZVuPUFyKczESYjT8HGpj8JXtMoTZI2V
	 aqgewQO7qDm6Wt9bL/LCHBFG4+sa8xbg10vOpaqi6IlVkd3BPpovesXT1MdrQhnCGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584096;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hUYLDjHLK0J8KPQ1uW+EJgVqWLEofVRlobp7HnPWGmM=;
	b=BDJ9McU9ehf+ixqUGceX/vsFDsL8F/C9f1rQ4S5WkCETEkrrY8J8Z9DOfYMlD42RnSTk
	 b+4PA4SfuZXZymiN+CKuuY69CWQ0iHlgXqSZRXwS+br5i6Trj+LTV8qXJnkKl0a9zrFuW
	 WrwjMszjNdvIX5JWDM7teCzOVik8GUzA9y3Ee78suN/086MGLLj4GYGVYuMt2ZwuPfMJX
	 5b/7Grpm9F2YzTrn6oShMYY8+oIsBEqxWFLt8ucvkTr1VLViPo9Ajm9IjMZL43tPuLqIC
	 bdeB3H5c4V4VA7RViACdtP0InF/daXJS/2+HqGTEOPuAI2bRxncFQSsZDZ6mIw08BzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KWCMd8so;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1B8606A32E;
	Fri, 18 Dec 2026 08:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KWCMd8so
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hU
	YLDjHLK0J8KPQ1uW+EJgVqWLEofVRlobp7HnPWGmM=; b=KWCMd8sopg7+MDEcYV
	XdzUWoEOA2ZuhixzYAXecBHjnanAaiHnMqOFGkdG8Kz9KPAAsyfZdvQgCEM+5yH5
	Wb+HHTplZYLEffrkUSW/vzLTWUj3h8poEtgWdYk9voXd6gjhAw+22yuSjMObaFAG
	Otz7XcgSDZpD5Vmp4bkRT4/ug=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S3;
	Fri, 18 Dec 2026 16:54:30 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Fri, 18 Dec 2026 16:54:20 +0800
Message-Id: <20261218085425.1168894-2-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw4rpF
	WIqayYqr98A347GwnFya9Y9FyYva1jyr43Kry3C3y3X3WFy3saganag3yYq3ZrCrsYyr1U
	JF1UZw4DA3WvkFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0PfQUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+gZSAWsk9MaDlAAA3F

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
index 03e35386a802..fab22eaa267b 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3149,7 +3149,12 @@ state_store(struct md_rdev *rdev, const char *buf, size_t len)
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
-- 
2.25.1

