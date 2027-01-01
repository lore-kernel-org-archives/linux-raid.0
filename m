Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768750;
	b=nAfhAdzemrD965BaAadvO0jDGilu3LiT74VRlKvv+al3JwBZ7/NhUun9qeE4glGq7NDk
	 B5u1HFr8Y4EkTXNSFkkL7mhW5E68pXa/BvdIDiJi9B+/HJUuyXcx/YBDoVPkENY4YjJCB
	 uwrti0u2qtjS9E+RePvLoKAAVr+4s/7fiQQfunCNq9SVQC8SyKsfUtQcx6gRGOvRU9PXb
	 J4C5KTnjn94s0oR72c30GIVMZSjG1CF/o5jv2LKud4Xe52uJKTwWxxR/KQdPF6fM4Du4R
	 F5z1Ujk/4WOQZe2luvBTYU61U2J385fp4TAxPA6OMatNBNjLGHRr+23qww4w6uPXcRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768750;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KcUpukzcIfkfXtSu413G9Fjy7NMMH+Apc7mrkIOaRO8=;
	b=QKspyDTMobJJU4J6Dgf8iP/4126hauRjJdtYpJ3JFuka1N5iK7ceeW5euuHn42eAfVj8
	 lkDfgnSTZwawjQu/zBOgc0b86SWwerxFBkq9Cz88GH0JH03Cdvr6IaNm3PELiD1vaZS5h
	 RZLs+nM/x+++T1G7r5+I6l8Lvs3YlQb0Uaa6EWIjTV1A3TFj3PuLgdYgQfDRMTCQlCRdq
	 GX225W5Z1NM9xTMoKcQLVlbE6t9idwJaGhzdGK8HGCTrDvjxO+ZAOC+dm9OHx8XtpPbxE
	 w34lpyeyGaUNSIkT0gSOhkoe4xqK2Kix50BkTThuFqQgIjrvZ8oDJtXI4J12gieQ+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lr+9CFny;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B17E606A683;
	Fri,  1 Jan 2027 01:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B17E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lr+9CFny
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Kc
	UpukzcIfkfXtSu413G9Fjy7NMMH+Apc7mrkIOaRO8=; b=lr+9CFnylWPqkS60jM
	Ut1ey12H+5iKArC7vlUaDVSF8kMRdNrGlrJC2d+74XCsT6IE09Nm0Jpc/R36qPcw
	pY5s9LX7Xri2FA6htTsz4pNjpTlsV+n9KqgP+qVyY2vUtKLT1wih3GWNNstOj73+
	XJ9CXk6Cmr5tFVRlulwZlGkf4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S7;
	Fri, 01 Jan 2027 09:58:51 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 5/12] md/raid10: fix wrong data offset for frozen reshape
Date: Fri,  1 Jan 2027 09:58:30 +0800
Message-Id: <20270101015837.38477-6-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S7
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr15ZF4xtw1xJF47JryrZwb_yoW5JFy8pa
	y8tFy5WrW8Cr98XFWqvw47Ka4rCw1kGrWYkasxC34DAas8tFWfJFW8GrWjka4qvrs8Zr12
	qa4YgrW7ZF1q9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2RRiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RvAb2s3CFsAbgAA3s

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
 drivers/md/raid10.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 32e553b470c3..b3f9f7472c16 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1067,7 +1067,10 @@ static void unfreeze_array(struct r10conf *conf)
 static sector_t choose_data_offset(struct r10bio *r10_bio,
 				   struct md_rdev *rdev)
 {
-	if (!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) ||
+	struct r10conf *conf = rdev->mddev->private;
+
+	if ((!test_bit(MD_RECOVERY_RESHAPE, &rdev->mddev->recovery) &&
+	     READ_ONCE(conf->reshape_progress) == MaxSector) ||
 	    test_bit(R10BIO_Previous, &r10_bio->state))
 		return rdev->data_offset;
 	else

