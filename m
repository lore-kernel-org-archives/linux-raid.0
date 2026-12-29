Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510686;
	b=291Fu82zu1GQn439XtPKbuABRYr4Swpgl0T48NsYIEMxMlHxt2/Vndj1V7v6t3SOjULA
	 jNd+3h3Ny+UUDTe1JrYvO1s9vma4b3m8LQQ10Ium9WK4613mjfaD6uIQE9oD0476PDXvc
	 yjL4UHVvrM3qQ9To9QsYDfmvYNBGTy3mK0b4YlpufLweo+i3FREFreE3E2MzVlPJAe1Rc
	 lVHsN0eBrQhg9FvY8fraeT7WiuhQ0BOTKJ/Ccvj+SJKj1h8Dse69ghNQb4S+PZg+haNft
	 1Y+L7tITfrxu+iBy6SWO0sWx9k8Z1oOJ9F9XquTn8Unr+1K1T1OU+sn85shAh2pWnrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YCU6QqeANrqg6dSupPSAW1uCftKjvPZfhfp+Vvaddhk=;
	b=GjvK0I2EbGhas2XWoC/LKea4/FCsoQ4MIwXqSApgRrG0+8edREZcnaFtMMz8ZF15s/6w
	 KU2KXZiSnOJC5sFKmM6U3LWhK+ya0AnTGm/sBz4aaGBSFyehI9fISeT0KwOyIXtmrJFNH
	 VKBUpzu2MkcmtahDd2BcgwraWbhYJVWsfFUZls3b5/ey/Hl2mKlpxXOhRs84OrcFA3Bj2
	 cha56HZDIJO4o84ql8ZSpatilQ3oY+GsfimL2o4D98AWcWnqUvIdjnu5FkGh7Z2AbCWyV
	 XiY+4SitB5pBi2U3fVsiYQmVeHPrf3JzkJT4E7KzDLYdEHHi2+QGbYwwtme9h+MOvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZAVA6kI2;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADBE606A696;
	Tue, 29 Dec 2026 02:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADBE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZAVA6kI2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YC
	U6QqeANrqg6dSupPSAW1uCftKjvPZfhfp+Vvaddhk=; b=ZAVA6kI2UCYVe6iXe0
	muKsVGCjTuzYPFGoRBA4JaT85fQ5fmSCmga5uU32KWN1HnWa5tfeK0/4X5DevUtU
	db1dUxz4ak5f4IXNSVfUlMGlIem4djTl+ZT80EODF/KrTmTY+g3vp7RVDbG3iJEA
	c/22OzBoiFeqmVe8kJEVWy5c8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S7;
	Tue, 29 Dec 2026 10:17:46 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 5/14] md/raid10: fix wrong data offset for frozen reshape
Date: Tue, 29 Dec 2026 10:17:24 +0800
Message-Id: <20261229021733.3418651-6-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229021733.3418651-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw17ur1kur1rZF1DZryfXrb_yoW5Gryxpa
	y8tFy5WrW8Cr98XrWqvw12g34F9w1kJrWYkasxC34DAas8tFWftFW8C3yUKa4qyrs0vr12
	qayYgrW7ZF4q9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jceOLUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+gq-bmszGEqqAwAA3C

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
index b90cf7fe50f5..492136f2e0f6 100644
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

