Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019844;
	b=Xr3211JtxW3W0dOY9itjITyrYbQcc/osjO/xkdaWAtewpcZNi3xFBLpBfz29XMw9eYU7
	 qH+WP3ef6n740X6jr4XpyF/WcRjzEujnmbgZvQJCU70RVjXX2gF6gWY6/pmHGM5XiAUlB
	 tFRdE+km7syjbH1Si2UTa1piGZKHXpYeTqzMdx8s0auReVrhfFzewKN/9hv4/QAtlAFR/
	 vcNU61Qy8FVdvO2c5snSS/z/ry5LDwcWin1v02XAGqIvf5P9414xwxJX0+6i2PxfwwrV9
	 4M9ZNi4UqGuXo036PPOKc+o0gwPRv6+ILXERyBMumogfdxatgA2hGy0IFncn7MTOR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/CG828IRwDglPhQ55EoEN0xoPO8F4I/u9C6p6OXgC3U=;
	b=JtNntvYs2IeMgEkjQM6gpe7L3S8MDWRWgpJnv6mzzP/8yrxDBCMzffE23DnM2Fs3I080
	 TwGf9mf8SDuXOYmIJmmMPlPzZqvhEnZRkfi8Kqg3KKMcX7hZkpRQlmLmivOP8uuKtDdiK
	 k1iM8WXyCCNwYK8N5ofTJxeuqdnV5zPPAxmE8kkENEAbbcTPdw/XgYrDoT5xkXsFE4ZPQ
	 qBiyZB+MKruzBbnr8u3o5Y5fSq59e4oPFctELRFnDQ6rE/PPqF8gqElz9Jq3Cyzx/yizx
	 Qk7rrGE8+uVv4xZdbzA1Ii8xdZiZr2TGY3a7nA5U7+sHoEnYXP2pmF5BmnEC+boNzoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I4EMQFdA;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B00D606A333;
	Wed, 23 Dec 2026 09:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B00D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I4EMQFdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/C
	G828IRwDglPhQ55EoEN0xoPO8F4I/u9C6p6OXgC3U=; b=I4EMQFdAeF9R82pgIG
	Vw9kKO/sZ3bahSuifXJXyGkqM1fRAPouSIHFbdG/WnCUBm0GVzoox75LUK02/KlM
	r9NxRWDfGwkKsnxMO6YzruUp56nb55Qo1W6yQxjuwc2Ic02jK9WpRp9VLE3PAnAf
	/UIy6nCyUFMsUuBgEhHBBV2CM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S5;
	Wed, 23 Dec 2026 17:57:04 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/9] md/raid10: checkpoint reshape before write when reshape is frozen
Date: Wed, 23 Dec 2026 17:56:48 +0800
Message-Id: <20261223095654.847848-4-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Wr1kXFW8KrWxWFWfKrg_yoW8KF4xpa
	9IyF1rZr4kAwsIqa1Dtay7K34rC3yDX34ay3srW34UAr95ta4IyF1UtFWqkFWDZrn3Xr4Y
	qa1DAFWUCF4q9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlNtsUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RCIN2srmvAwjAAA3k

From: Li Youhong <liyouhong@kylinos.cn>

During a reshape, a write between reshape_safe and reshape_progress
lands on the new layout. raid10_write_request() first updates
mddev->reshape_position and waits for the superblock write, so that a
crash cannot restart reshape from the old position and overwrite the
write with the old data.

This checkpoint is skipped unless MD_RECOVERY_RESHAPE is set:

	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
	    ...)

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress and conf->reshape_safe are still valid, and
normal writes can continue. A write to the already moved region can
then go to new_data_offset without updating reshape_position. After a
crash, reshape restarts from the old reshape_position and copies the
old data over that write.

Fix this problem by checking conf->reshape_progress instead of
MD_RECOVERY_RESHAPE, same as raid10_find_phys().

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..96e74b7b96c0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1342,7 +1342,15 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	sectors = r10_bio->sectors;
 	regular_request_wait(mddev, conf, bio, sectors);
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
+	/*
+	 * A write between reshape_safe and reshape_progress lands on the
+	 * new layout. Checkpoint reshape_position first, otherwise a crash
+	 * can restart reshape from the old position and overwrite this
+	 * write. Check conf->reshape_progress instead of
+	 * MD_RECOVERY_RESHAPE, since the latter is cleared once the sync
+	 * thread is stopped, while the reshape is not finished yet.
+	 */
+	if (conf->reshape_progress != MaxSector &&
 	    (mddev->reshape_backwards
 	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
 		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)
-- 
2.25.1

