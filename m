Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019845;
	b=oegv+f91j6Cb6Ki/F2zszgB4fBESFaFEYNl6UputxbKRwbF6OIpI9BeeQXVDapvcRe7d
	 tzzOc2A6Aivm+2lc4PWcOmRhT7hUj+nPtWQcHZyz5GZVRCclEPhnhiBe5wlLEZOKChkeA
	 pEuJJeuYY/GVBQTxspeyYommHLkQfcsx/qrqTwojNTt7flP9YREsWS/qasYL7girdkZkT
	 DhKKTkvlAFbZCZZipbfLEOX7UWB7BmZj9c60MdNJg0eN+rXuPc79sOlbKLfUMJ2eB9Cs/
	 0SBm7XxVlmZzFJIk7HnDJ6tEdSPTN+Bf4if9B6u6l7sTCJv3/GZWDXagVOpTPlRt8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019845;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SuLKV1r90kCIv7LSeKk4VQGxiH/97nQjiFCem4biuwg=;
	b=ZCntP4PlekVX2i+6jLTuFQi60I6bndwD7XAoK+ewAx60fEqauqcREMQLzVlDL/iuqqqJ
	 OQvs64XiLqksTuLw2gBvydLLYKi6KrFjXwuGtxnoHhImdqDLAmWJHGAviQrwjW4PIc8fi
	 PP0h9d8SiDolzSJ+ak8fHYdi+yHtoWboRKbT2n3oLyiAwlLttTrnbQedfosYGSdEuJj/R
	 03TLZGVF8utBdmdr770XMxAfU5Jm+TeH4+0H/R5vIKIuohHeXr8DuE34bxG1G0pEn4N3Z
	 tpW7waK100ysC1Y26WcOE79e2+AQldNjXEahGhZiAOk2S0Of4bIXAoBc+cwdnh+S2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIVQeii1;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4B9606A682;
	Wed, 23 Dec 2026 09:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIVQeii1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Su
	LKV1r90kCIv7LSeKk4VQGxiH/97nQjiFCem4biuwg=; b=HIVQeii1szpEYbQeH0
	SZ8Nk1fFh2ZHQ7RG2XVTnba1o7KJdx5gYhY1nLhsBeL5r8HWR+XLYGa3a5LF1F3d
	onQmCwRaC6BwlF3DVYFkJUBWaSYG1z5hAY6Zww/XQZnt2YtfrMD1eK+vTEoKAdg1
	IZjnPWVfaZiUKhZ/nbgIEl0+o=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S6;
	Wed, 23 Dec 2026 17:57:05 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/9] md/raid10: reject discard when reshape is frozen
Date: Wed, 23 Dec 2026 17:56:49 +0800
Message-Id: <20261223095654.847848-5-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1Dtw15Xr45XF17Ar4rAFb_yoW5Gw4kpa
	95tFs0gr48CrnIq3y5t3yjqFWYk34DJ343AF9rKayDA3WftFWftF1jyr47KFWDZ3s5X3yj
	qan5AFZrCFZ0gaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcnYrUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hGIN2srmvE80wAA30

From: Li Youhong <liyouhong@kylinos.cn>

raid10_handle_discard() maps a discard with the new geometry, and the
r10_bio does not go through raid10_find_phys(), so R10BIO_Previous is
not set. Discard is therefore rejected while a reshape is running, and
the bio is handled by raid10_write_request() instead:

	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
		return -EAGAIN;

	wait_barrier(conf);

	/* Check reshape again to avoid reshape happens after checking
	 * MD_RECOVERY_RESHAPE and before wait_barrier
	 */
	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
		goto out;

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress is still valid and normal IO can continue. A
discard can then be mapped with the new geometry and submitted to the
wrong data offset, and the data of the old or the new location can be
discarded by mistake.

Fix this problem by checking conf->reshape_progress instead of
MD_RECOVERY_RESHAPE, so that discard is still rejected while the
reshape is incomplete.

Fixes: d30588b2731f ("md/raid10: improve raid10 discard request")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 96e74b7b96c0..629e553a93a2 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1588,16 +1588,24 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	unsigned int end_disk_index;
 	unsigned int remainder;
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	/*
+	 * Discard is mapped with the new geometry and does not set
+	 * R10BIO_Previous, so it is unsafe while a reshape is incomplete.
+	 * Check conf->reshape_progress instead of MD_RECOVERY_RESHAPE,
+	 * since the latter is cleared once the sync thread is stopped,
+	 * for example by writing 'frozen' to sync_action, while the
+	 * reshape is not finished yet.
+	 */
+	if (conf->reshape_progress != MaxSector)
 		return -EAGAIN;
 
 	wait_barrier(conf);
 
 	/*
-	 * Check reshape again to avoid reshape happens after checking
-	 * MD_RECOVERY_RESHAPE and before wait_barrier
+	 * Check reshape again to avoid reshape starting after the first
+	 * check and before wait_barrier.
 	 */
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (conf->reshape_progress != MaxSector)
 		goto out;
 
 	if (geo->near_copies)
-- 
2.25.1

