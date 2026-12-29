Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510685;
	b=4ZIc4iiHgzy3pDVaWEK62bE144Bm0iGRS7PwPeAY7hIG+HcDea/7Selyq76ZFBmmZCw+
	 DK38Sk7+UqIdrWDpJ6XYW8XyauSAQtZLp+kGgPuH3H4vE9rZzimAlshwsGqiAUeCOagqF
	 xEauDMnMUYLKQDUUkmx2hzgD2Du8lFBQsvVC/oIl2RQu58OdLeb/MKmzAbQkqzk0F4U/s
	 bKVj+TmPfT5ZW9enaghjEW3rRdn4ztr1b0JPI6rZxI4RSGDuiLfdZ2BBv6FWZ3IPf18p7
	 cKjKEv8T7lFSxK38hYIAIXpVqU6aDCGzfkk89UvrePj+by9j9UWi2QnFu8n3pVfnK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510685;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=d0ehtZQmXSajaYjhr6dIFBGfDsEvEabyuEvKjRIJKbA=;
	b=ERNTbhcc3kSd+z6fSAq4j9UwNNjwh9kTr3+4cVTxzEMoJYtRyY08AckYHAdvx5SKaAGZ
	 mG0b/J+VvMHIAqttT/4tlNbLgqss8iHZsQDpGWw3IHhCD0WbdFwQyEkD9RcS/CvJ3ukcg
	 l9BW6ku1htFaecvtbRK1KaWBEQ4bauNKVHKoIEhg2iyEycSEg4MlZG/O9VV3jPruvMjKi
	 BeHUMMHLJbjMQkzyVXQUopkmjHeRT8GJKLjQvrQdTZDNVaRFl4LNQmT+t3T7qtCpXeY/m
	 +aTmq/RE33VmGjvn4XvYh5+OZqZJwJhBc0fdSaPlyvXwpDCX233sqjz3YH91vy9nMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HgbtaGCC;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9BF606A682;
	Tue, 29 Dec 2026 02:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9BF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HgbtaGCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=d0
	ehtZQmXSajaYjhr6dIFBGfDsEvEabyuEvKjRIJKbA=; b=HgbtaGCCySsht4/9KS
	wwDqpGfXf1pdN3UCegSWGFL5gxopiHum+t+x2Hsort9JjnnIQ5z02uOafUBiUWKJ
	CRnXI1S8nU3e+hwPe2KE5n6c8N9EljAD46lPOAq8WzqPCz8+u/KZSaGlWtUkuQBT
	8VEB69ulU73y51aO4OFWHU9oc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S5;
	Tue, 29 Dec 2026 10:17:44 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 3/14] md/raid10: checkpoint reshape before write when reshape is frozen
Date: Tue, 29 Dec 2026 10:17:22 +0800
Message-Id: <20261229021733.3418651-4-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Wr1kXFW8KrWxWFWfKrg_yoW8tr4Dpa
	9FkF95ZrWDAws0qa1Dta4xKry5C3yDJry3tw1DW34UArn5tFyIyF4YqFWqkFWDZr95Xr4Y
	qa1DAFWUCF1j9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlNtsUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3Qi-bmszGEjhMwAA3e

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
MD_RECOVERY_RESHAPE. Also skip the checkpoint when reshape_safe equals
reshape_progress: reshape_position is already up to date in this case.
Otherwise a bio that crosses reshape_progress would keep writing the
superblock repeatedly.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..62ba8442727a 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1344,7 +1344,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	sectors = r10_bio->sectors;
 	regular_request_wait(mddev, conf, bio, sectors);
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
+	if (conf->reshape_progress != MaxSector &&
+	    conf->reshape_safe != conf->reshape_progress &&
 	    (mddev->reshape_backwards
 	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
 		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)

