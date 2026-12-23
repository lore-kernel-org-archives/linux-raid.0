Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019845;
	b=V8T84D/IgWV6V65zMp+S/tjmkiHoKSE8t59zhB4i51VZDsrKtAbQ9u8lGS2sdUAsKjAN
	 W8mm6tkXzMe7uGqQTDpWx3D/gpUsNv/xtSgny2fHLQmhZDUW5jOB/9zLs/1kHjQFDxdjn
	 oeGGFLxTImrh4mxOiwECK+8xfCaeBTLvG5aVYi/4DRmW6Ik6vtGjUyCq/pUnaIGaBi9fL
	 tQxmMNDMevqPpSIDcF4lfagdUZuKnYMmV4GyjRHxzD1DPF5BxM0xoTOF+uqcpGlGa3rJk
	 SuHyzIaec5EOYk4GKOOQo7tC/3K5roL/pNv+8GCyKnPqHFix5G3x+BijA3g77bg86sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019845;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=tzx+FxYl67feZv3YwpfYggkEaF1OXGn8BeOsfUpyK+g=;
	b=LkoJfrkswKlA2cixsNyuqBKQ/M4PNI3bYVAODD15O/2OJfozrFE5holSMCV7XVf0pVHj
	 45QLfAW5+1ET4IokPDgFUc17+AUz/xzg4ShglAxXGVmp4NJ2WEJ8ivKJAgKsquio8cchk
	 5Ifs5Qe9DTBpM+oH2/ogLvm3h+5yO6z49RTlKlm/t7GUvgXEbpqZ8NP8OCZt2lm/QtKQL
	 WW17oAdJojiXiPvC4pamBM7Wap05TUXyIaoHRFQ8/6320/69QXxAt12/JMF37ZOHYfBj8
	 xVQlfnyqXlPVpoFqaXWXeJKsLFNX7N1/GKGAOws888J2+iX/jyVq19v6JSm6B4bT5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gka55zr8;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6281606A33E;
	Wed, 23 Dec 2026 09:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6281606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gka55zr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tz
	x+FxYl67feZv3YwpfYggkEaF1OXGn8BeOsfUpyK+g=; b=Gka55zr8lKRBOnLAnS
	L7rlX3BPYxUVF2FUTGnjzipoXRegXzUgxyjZPm3AdZJLA/YLDs+m5UiDT650xftm
	T61T4gmJdLbmfgK2T9YxXTW1xe2c+q0J9uU16e1rWV7JCCP5kYq244bLpSqcDewv
	UW1kSGxtWICZzk9Ek4XFGMPCQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S7;
	Wed, 23 Dec 2026 17:57:06 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/9] md/raid10: fix wrong data offset for frozen reshape
Date: Wed, 23 Dec 2026 17:56:50 +0800
Message-Id: <20261223095654.847848-6-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr15ZF4kKr48Wr1UZr1DJrb_yoW8tw1Dpa
	48tFy5GrW8Cr43ZrZ0va12g34rCw1DX3y3KF9rC34UJas5tayxJay8JrWjka4qqrZ8Zr12
	qayYgrW7WF1q9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jceOLUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hKIN2srmvI85gAA3B

From: Li Youhong <liyouhong@kylinos.cn>

For a reshape that changes the data offset, the data of a block that is
already moved lives at new_data_offset, and the data of a block that is
not moved yet lives at data_offset.

raid10_find_phys() tells the two cases apart with
conf->reshape_progress, and records the result in R10BIO_Previous,
however choose_data_offset() checks MD_RECOVERY_RESHAPE instead:

	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
	    test_bit(R10BIO_Previous, &r10_bio->state))
		return rdev->data_offset;

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress is still valid and normal IO can continue, then
IOs to the blocks that are already moved go to data_offset, which is
the old location, and the wrong data will be read or written.

Fix this problem by checking conf->reshape_progress in
choose_data_offset(), same as raid10_find_phys().

Fixes: f8c9e74ff083 ("md/raid10: Introduce 'prev' geometry to support reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..5fb348d2624f 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1067,7 +1067,16 @@ static void unfreeze_array(struct r10conf *conf)
 static sector_t choose_data_offset(struct r10bio *r10_bio,
 				   struct md_rdev *rdev)
 {
-	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
+	struct r10conf *conf = rdev->mddev->private;
+
+	/*
+	 * R10BIO_Previous is set by raid10_find_phys() if the data of the
+	 * bio is not moved by reshape yet. Check conf->reshape_progress
+	 * instead of MD_RECOVERY_RESHAPE, since the latter is cleared once
+	 * the sync thread is stopped, while the reshape is not finished yet,
+	 * for example by writing 'frozen' to sync_action.
+	 */
+	if (conf->reshape_progress == MaxSector ||
 	    test_bit(R10BIO_Previous, &r10_bio->state))
 		return rdev->data_offset;
 	else
-- 
2.25.1

