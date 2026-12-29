Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511094;
	b=LKvds1+98d8/PUEf5lB3DmibDaOuct0iCY5OmbAqanwEPvTbkZNtO3R5x+YBsikbO7X4
	 frF/Ktq1c9wjesmHSfd/+N3M9XzTCx1tDRKijINYBef16zUcWRglAbaZqGhJiHXdcq9Av
	 2KxP/AOHie2Mng3FNHH9Hrnd2gjrgvELqOKr0e+0E4nZ/e+fCuGI/G4BzwxwvUqVJ2i1d
	 jWJK3k7033v6jgDWVdARpfQttJHjN4QvdAEDKWUx63u2NorMkpnIMwzruKmaZzwK8a+is
	 21bUi1yFs7xZgCcJ5ZqbfLpjXpDb8c/ivm6K0FZp4vVtMZDCXANI9S8XLmBm+9TXlEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JUzIpVlj6PaCH2nzgIdxVolF6H9eVVHHozJ3fgaedxw=;
	b=wMOnDPkDmeuNpJ5grfT0BIpYAFbY7xLVsENVNFfzCYPGyEng94zFvtuCXGfkGtHIbz9R
	 XeKTjIotDITaiODedUI9JN7R2rTukxFt72b4Mir0AfQxI+Skzlw6SVa9B1dehmtZ4DVsG
	 wUJjBbEVhTCmeJdrIcXfPnNQdDVWWI94xYIxxcwkhoeM49SeITLD28I0plYhvbCjVXJ9l
	 WzZbEhQXh7FOFG/+c77PnrZnJJ7DoPHgBFkmxbeKVnxMkP7MM1IIgzYhwO73FX5KZeL3d
	 JzyEiJhs+v/6p9IMW0V7+RmJHgXxuBtDSxS8j0T07unn9GSjxrGuU/CUyCGBzO6Gsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P2geOI2q;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA03A606A31F;
	Tue, 29 Dec 2026 02:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA03A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P2geOI2q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=JU
	zIpVlj6PaCH2nzgIdxVolF6H9eVVHHozJ3fgaedxw=; b=P2geOI2qLS4DFsR2pI
	9Ds5CilMExZAwYiHzp+Pd8akqEAonD/IjknF3LuNcRoBm7JabsgJ2fZAQ+ycUoDl
	4JnmjvBnhmmU7Jn05SC/9IkU/poLDEOiTKrn5hsUtmf4AIYtfrrLwB+ag6kfXKoK
	5Wo5U6He96RmCt6WT+VSywie0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_+vhGTNrS0zQTA--.44264S3;
	Tue, 29 Dec 2026 10:24:34 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 12/14] md: fix underflow for bad blocks that start before data_offset
Date: Tue, 29 Dec 2026 10:24:30 +0800
Message-Id: <20261229022432.3438712-2-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3_+vhGTNrS0zQTA--.44264S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryUWw4kXF4xAry8ury8Zrb_yoW8uryrpF
	WDKFy3try3CFW8Wws7Z3y7Za4rZwnxWrZ8J3yUGasrW34rt392gayUXrWUCFyqgr13Zr42
	qF4F9rWUua4DuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7o7NUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gIm1GszGeIOKAAA3r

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
 drivers/md/md.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index a42d1ae60031..50b932b568ed 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -303,8 +303,14 @@ static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors
 		int rv = badblocks_check(&rdev->badblocks, rdev->data_offset + s,
 					sectors,
 					first_bad, bad_sectors);
-		if (rv)
+		if (rv) {
+			/* The bad range can start before data_offset */
+			if (*first_bad < rdev->data_offset) {
+				*bad_sectors -= rdev->data_offset - *first_bad;
+				*first_bad = rdev->data_offset;
+			}
 			*first_bad -= rdev->data_offset;
+		}
 		return rv;
 	}
 	return 0;

