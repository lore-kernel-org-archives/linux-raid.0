Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769048;
	b=UKmMOqvqGFNHl8320ZX6W57o2l/b0XASScwk0MML4gZhYa2J7jhrNwbB1wkkRi1WZk97
	 g3i3vF8mvibSrN02xDpYwFIA/dcp2MMgopHSEIuiHavsMmdawQ9Uh9zN8tb5aFX596BhE
	 NA7ba/Lu82AIjxPasKqu9OuYq9z3yZekG1x/qZlFi1v1peJQQxnnoAhiMkVdfhOOQM/bR
	 0PXosVY/3KHRRP2IanpPCu7a+fysytvUcsGpGZH8Rxk4t5+qiNMXDWHi00RpXQXQJ0sS5
	 ULYLl+q2QNnKtR9X7/ydXtFwXOzp6BT4es869E0D6KUgFOovl7zRCSE1FRCQEVodEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lHCvCSW2RY4OJJi9AE1Wu8iTXiWtww59GitZvonBOsw=;
	b=pB/ng/WA8VDwYcbp4fucwVpyT8HhlQNs9d2QA7xmg7z6DCD8cBOVgx3QBlfRpYLHhr0Z
	 fzroz28JUVgixlvhWPK8LDGFISR0YOWyVm5gKn4BFZXc1NHOj+MQj3PeHMNH++jWCDn5x
	 xW96RT1cG+25n5qMbkoEkvQpaM47PYptnh4Eg3xPmyAGGDNHdby6v4Y5iPq3pFM6Tp80A
	 cxrngXITFppYEoxx+eRm5NblDRHoQbIiVws+SyfaXua1eH4KuuwAnGVkXjD9ZBdzax7LH
	 1XUgmMuWiEi0/iE58EtdiGJB0cm+QqkC+kzuU7IOYe9coE6gr4sNlkO5Zw2HQ4HE6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VMlIOYS+;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BB5606A683;
	Fri,  1 Jan 2027 02:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BB5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VMlIOYS+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lH
	CvCSW2RY4OJJi9AE1Wu8iTXiWtww59GitZvonBOsw=; b=VMlIOYS+gVSS93Gl4p
	JuFuP/f3IYecky/LWnFQVt7cNEauue7vYiiIYpX2OU+t8bxqgoJnhtIbQ0qwFYQg
	j4C9flQ1igMfrSiRvOUk/KNqKyemyrtlLPmCfE51vyrvBhq998sr05se6OYE9Reg
	cX7KuWNvrRQuob/cpy8z8RbRo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H4WBCTdrgLAKTA--.48442S3;
	Fri, 01 Jan 2027 10:03:47 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 12/12] md: fix underflow for bad blocks that start before data_offset
Date: Fri,  1 Jan 2027 10:03:41 +0800
Message-Id: <20270101020341.53725-2-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H4WBCTdrgLAKTA--.48442S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryUWw4kXF4xAry8ury8Zrb_yoW8KFyDpF
	ZrtFy3try3AF18Wws7ZrW7XFyrZwn3GrW5J3y7GasrW34rKwn2ga1UXr4UGFyDKry3Zr12
	qayY9rW7uFyDuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzGQDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+gMLuWs3CYMcIAAA3h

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

