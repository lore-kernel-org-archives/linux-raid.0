Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624862;
	b=VxD1aQ39fjodMQznmnvwBtJdl0R9C27QevQ5CPT5OIbVggBrAVUpje72bbM0+Lg6mm27
	 TCVytFctpVjzJpX3gyDmxNrj+Kiv/aOahPLSu+Gy2QZeTjj5ARnUui+oPovBGM1o7c5Kf
	 xFGX6LQBqQ9O83LlC79sPwewQGsOyPylktTMYqZwCTU4oDyUItHAR0nuSE79SKFRyQaW/
	 cDTji4bbHu4Bqvrf6xtyON5lKVvWBSeKR9HCFxH44J/r/9J2Khvm7SK+euO+LugC0dyUg
	 vbxH+smu4AIKO7jTpSY3xeZJJijkcH03mmtKPejeaLwDlFfypmopHzC8jNbmCwhNYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lHCvCSW2RY4OJJi9AE1Wu8iTXiWtww59GitZvonBOsw=;
	b=xVQGPAoNnyVPD+yljUaXOF15rsw6sAVrEx9DRRGGtv/RDNv1ov60LMSr3jmvU7zNBfaF
	 nlI0rs9v7YlFDnd1RzNZi+0VAfgOXK35JlyfFCiv7d/UXVL8l3Lmtb0H+nAq+mjxTh0N9
	 KDJE77t+ls/CyhwTlHwse4XFnQzWHM1oWpx9EWxrg+cQ5xyVfajgGA0cHH7QrGVWLxhAE
	 wt56EZeO1pIHTvKs8qd2XcaIOndhO6FkPcIZrWWZ/B4wPN9NFJfSwBe3IKgFONVOUnlbS
	 fRQ9DZ7DcAjJQkr2oFeQOolVEmJ+cy3oPMqd7BGgT8Yktj9qaVeRFLNClvjXKFSXzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pbesorBh;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EFF606A31F;
	Wed, 30 Dec 2026 10:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pbesorBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lH
	CvCSW2RY4OJJi9AE1Wu8iTXiWtww59GitZvonBOsw=; b=pbesorBhwNywfAkjh9
	y2cO/qgdrrtJU4CsBozBCPWI1HVS46PevtH/rO2fNta7gHy11z4TIWx0IbDyV7g/
	Pteln5ndATN+4NTVJj412DNsA3Z4N3ITHNtzV4VkdCmnoPj6HNITQKXa08v5d8wU
	Y03X7zBvDy1+sStOALX2uyXeM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P7lN1jRr81pASA--.40861S3;
	Wed, 30 Dec 2026 18:00:46 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 12/14] md: fix underflow for bad blocks that start before data_offset
Date: Wed, 30 Dec 2026 18:00:42 +0800
Message-Id: <20261230100044.814590-2-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3P7lN1jRr81pASA--.40861S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryUWw4kXF4xAry8ury8Zrb_yoW8KFyDpF
	ZrtFy3try3AF18Wws7ZrW7XFyrZwn3GrW5J3y7GasrW34rKwn2ga1UXr4UGFyDKry3Zr12
	qayY9rW7uFyDuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7hL8UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+g6wX2s01k6o5wAA3T

From: Li Youhong <liyouhong@kylinos.cn>

badblocks_check() returns the start of the whole bad range, which is not
trimmed to the range that is checked. is_badblock() then subtracts
rdev->data_offset from it, and the result underflows if the bad range
starts before data_offset and ends after it.

This is possible after a reshape that increases the data offset, because
bad blocks are recorded with the absolute sector of the disk, and a range
that is recorded before the reshape can cross the new data offset.

The callers then consider that the bad range starts far behind the IO. For
example, raid10_write_request() stores 'first_bad - dev_sector' in an int
and gets a negative max_sectors, so the write is not limited to the part
before the bad block and is issued to the known bad block as well.

This was reproduced with a raid10 array whose member disk has a bad range
that crosses data_offset, with WriteErrorSeen set on that disk and a write
error at the location of the write. The write was sent to the bad block.
When it failed, raid10d handled the error with the negative value, a
WARNING was reported in bio_trim(), and the member disk was marked faulty.

Fix this problem by trimming the bad range to data_offset.

Fixes: 2230dfe4ccc3 ("md: beginnings of bad block management.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.h | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index a42d1ae60031..d31211d2b210 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -300,11 +300,20 @@ static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors
 			      sector_t *first_bad, sector_t *bad_sectors)
 {
 	if (unlikely(rdev->badblocks.count)) {
-		int rv = badblocks_check(&rdev->badblocks, rdev->data_offset + s,
-					sectors,
-					first_bad, bad_sectors);
-		if (rv)
-			*first_bad -= rdev->data_offset;
+		sector_t data_offset = READ_ONCE(rdev->data_offset);
+		int rv;
+
+		rv = badblocks_check(&rdev->badblocks, data_offset + s,
+				    sectors,
+				    first_bad, bad_sectors);
+		if (rv) {
+			/* The bad range can start before data_offset */
+			if (*first_bad < data_offset) {
+				*bad_sectors -= data_offset - *first_bad;
+				*first_bad = data_offset;
+			}
+			*first_bad -= data_offset;
+		}
 		return rv;
 	}
 	return 0;

