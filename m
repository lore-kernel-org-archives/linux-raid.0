Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194032;
	b=Oj8KjYSQZR3Kfl92PElqjkjnWLmoAGdl0ExshCSaLLiWRi9xchc3LEf4TFdVCJacaBhm
	 zv+BnKndgMcvUt4kpPm6OVjrViGJjCGFWldhzerMpScSSa2dVp0tOLMTGO76u/lb2dvZE
	 mscOCAQtBD18NMya5jsYSAVY4FVawbDOCvJWfbfJcoQ3Er/af+2/nFkM4ynzxQ1cpxGGV
	 SHdC4wQ2dXo+mvGLpJGzqqHzM9K0A0+i3VaKsOb3cC3hNOdUQN3kejtNYfejbXLpXBqjh
	 x3WWaov+E6jMKTuPdmjuryGTYuistLdwW3BZsIxgkx2V+PZ7igcTGJFQd5ZhvzokIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194032;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6LyTmuOGwQUaNzugFsJn9V0FXiyzh424OS9v3svxek0=;
	b=3MV+8J4Qqv1oEcmulnLUYjP6cOwy08VKS3zcrXLeO9mVieKbC+CVNkBWHTbpGUc7RT7F
	 GBmXhr2Xji+HSQtqIKC6OkXb7TFt05OiJqeQKFzFoC+YLoMJ67SXswr8U1r9Ib5xjdBjf
	 7/SUP1rhe9JEKSBKcnFg28IEGuk+x8NBAYneeocm/8BVmpg+XC9b2JBcMBcakqLjaDMBL
	 mLBSmmBD+/uSFcLk7H5/okD0p3MLMUcVNFC/Sk+LIeEl0DmLe92y+RD2S5BVxJOpdcXzi
	 Oyate6q/zEn9ngqQNIFABLjCq3MsTdI5/d9KJ0W/hokjUnoLktyQrqYjnTWmeBaT04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCoFtbJK;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811F4606A31F;
	Fri, 25 Dec 2026 10:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCoFtbJK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6L
	yTmuOGwQUaNzugFsJn9V0FXiyzh424OS9v3svxek0=; b=XCoFtbJKSE4BfW1ner
	fwnOW2V67hnOA80pLDaVVfVOhqzih/k1h0b+m8ODg+LlCUtze84Hszir77Px/cq8
	VT6ZRWH8xOdvg1021TulY0M9pPawS4VwuhCyXGwzs/DGL+oSt0frhgn+X76k6DDW
	dJd1vOMPOwYglg5vgTAHb39iI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S7;
	Fri, 25 Dec 2026 18:20:11 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 5/14] md/raid10: fix wrong data offset for frozen reshape
Date: Fri, 25 Dec 2026 18:19:51 +0800
Message-Id: <20261225102000.793218-6-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw17ur1kur1rZF1DZryfXrb_yoW5Gryxpa
	y8tFy5Wr48Cr98XrWqvw12g34Y9w1DGrWYkasrC34DA3s8tayfJFW8C3yUKa4qyrs8Zr12
	qayYgrW7ZF4q9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RtN+2suQ1swqgAA33

From: Li Youhong <liyouhong@kylinos.cn>

For a reshape that changes the data offset, the data of a block that is
already moved lives at new_data_offset, and the data of a block that is
not moved yet lives at data_offset.

raid10_find_phys() tells the two cases apart with
conf->reshape_progress, however choose_data_offset() checks
MD_RECOVERY_RESHAPE instead:

	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
	    test_bit(R10BIO_Previous, &r10_bio->state))
		return rdev->data_offset;

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress is still valid and normal IO can continue, then
IOs to the blocks that are already moved go to data_offset, which is
the old location, and the wrong data will be read or written.

Fix this problem by using new_data_offset unless the reshape is fully
finished. The reshape is fully finished only when both
conf->reshape_progress is MaxSector and MD_RECOVERY_RESHAPE is clear.

Checking reshape_progress covers the frozen case, because the flag is
already clear while the reshape is incomplete. Checking
MD_RECOVERY_RESHAPE covers the window after end_reshape(), and the
window on a clustered array where check_sb_changes() sets
reshape_progress to MaxSector before the other rdevs are reloaded. In
those windows the flag is still set, and new_data_offset is still the
location of the moved data.

Fixes: f8c9e74ff083 ("md/raid10: Introduce 'prev' geometry to support reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index ff65f3bc8f5b..6dcc653bc3de 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1067,8 +1067,11 @@ static void unfreeze_array(struct r10conf *conf)
 static sector_t choose_data_offset(struct r10bio *r10_bio,
 				   struct md_rdev *rdev)
 {
-	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
-	    test_bit(R10BIO_Previous, &r10_bio->state))
+	struct r10conf *conf = rdev->mddev->private;
+
+	if (test_bit(R10BIO_Previous, &r10_bio->state) ||
+	    (conf->reshape_progress == MaxSector &&
+	     !test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery)))
 		return rdev->data_offset;
 	else
 		return rdev->new_data_offset;

