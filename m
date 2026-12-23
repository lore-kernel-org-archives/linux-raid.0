Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019845;
	b=Ew8sUJ2ezXAm4OqVufTo4HGivc5EnbmNIPlM71lhQeRAHhuzIFkBopw1X/eB5TbbH+zQ
	 iZrF4V7xs8GfjvkaaQ+WusGAJCk+0+D7w1YmuSDNqThkvZCw00ktk7nE/w+txgwoOnmo0
	 O5aJVUVIpgeg15dgoZ6vvKJ09/9fZ75PQj/oCiWwLRx76zxoDD6r/CN6Zy0T5TlKEsz2M
	 O8mJPJS7v6ZMjBU6wE+CztsF4rI0AYXhyoxTWPP3u/4FnDIegqMqeCfskABvfMKNck12h
	 27218r3zUiL+7hFC/Jaq9TFUyhqnHuK5nvZ9BBIyCySHJcs/A77U8mx3r4tFXLzSsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019845;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hUYLDjHLK0J8KPQ1uW+EJgVqWLEofVRlobp7HnPWGmM=;
	b=QjLxqSMQRE326KPBnNd0cmw6NNqwFe2kH6QmXjJHAGrkUI5ZDftjnm260dV2LQHwsGk8
	 Dr6L9BRwVTo90plf0JozP8jtfUfGK9EPMVxCDjnf+a+zx6NSalxmkxxykyRg8oO+vtSUi
	 LcboAl79ciqamZeDeVVyFQjgMclzK0568FNIHe03nA9D/vuAbt90t65YBtuDIxLWCnQD4
	 DmZ2yYt+G+MzxwFtjtJERuZEPvdzn5pgBItD0jqH9uGii5yVB6eTFnWhNP1xFJSmj1Y0+
	 YDW4lmpPoUaKgpb1Fl7N/19WxbevE/ta0DeKiQsUjg3xu3p6VYkAA2/8ThDqWQpPQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="e+/NLqzW";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A837606A338;
	Wed, 23 Dec 2026 09:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A837606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e+/NLqzW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hU
	YLDjHLK0J8KPQ1uW+EJgVqWLEofVRlobp7HnPWGmM=; b=e+/NLqzW8eScmME54d
	E35B1/yfDnGwwg5HzOgz0vVW0LwVDnCDSVrx9ERPB7y7aXbjp2zOps/NtEWcq8aN
	5lKdl1LYzRiEC6AM5Zpie6yymdDDxHgsC5jbXtqUBM4EANLn7N2MGnsCU6V4WvPM
	LoGwbWBki6YYpJV4cc6Ah5P2Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S3;
	Wed, 23 Dec 2026 17:57:01 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/9] md: fix NULL pointer dereference for -writemostly with serialize_policy
Date: Wed, 23 Dec 2026 17:56:46 +0800
Message-Id: <20261223095654.847848-2-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rCrykZFy7JFyDGF47twb_yoW8Aw4rpF
	WIqayYqr98A347GwnFya9Y9FyYva1jyr43Kry3C3y3X3WFy3saganag3yYq3ZrCrsYyr1U
	JF1UZw4DA3WvkFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMrW7UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3g2HNmsrmu08pQAA3M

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

