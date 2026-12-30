Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624862;
	b=1zNAGW4b1cYct/blqh0FlKUofkaAZb8gq+7YOMGnhMYKz6aJpoX9GAMYFIOczVI7CuNQ
	 EKmbXVNfdZ4WiA+9X64Us1gXeX2vqBwiQyLGsRsaDh/VeVLid8ZYLCMFBy0idobgoBRqG
	 MfRXrMpl5V8Qj/crL/X76N/SfGa+X4FAsV57p8QzKEgEFSHrlyDgV1zEhgTgM2P6Hs3Ek
	 UWxrNNlZ2fMl8BqnKAj7lYGEY9mUlgaEoO13JIa5gJuS5iekZ7eL8qIxhstgEGUfdKybb
	 2T55YpJNmt3PX16KGs5CBjhziwsz7StcovDzFXJTe/nSx+nctrn/lJfdWJGcR6zHYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=i6WyfbrHlUj2xEIPRImu9D4iqIy3UWqiAdjEvvur5sI=;
	b=CxbbjO8OU9tVXYv6UFDn6uAVa+hk0tP/FVYAXRS/PhxGP7AuGJDN5Kci8Aw9OdYu3ZkY
	 /KMlIyV7CywvYw7Reg6u+EwrSk77RyauCT631w+QrtdK3lKg1hCVlfyU1Dc8w+vt3905L
	 xcTvSH1ckOIJU5Lv5wi1J525z1p1YcogAlubfzsVQabEdz9vRXhsic4sf1IS/sC9q1JVP
	 VElEZQoabRT6xg3t3b9NaMPts93iLPNT4AisyEqtuO69ibBOl2U75ty1VI88O62k3DyHX
	 jpztvyKHYDpyayFmkUuAZJriVJ7pB7FnQji6PPVSnvc6jL/iCSxGxSNq2drbeDFg/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aY1t+r65;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA629606A335;
	Wed, 30 Dec 2026 10:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA629606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aY1t+r65
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=i6
	WyfbrHlUj2xEIPRImu9D4iqIy3UWqiAdjEvvur5sI=; b=aY1t+r65jzJb2T0+7V
	neOXNPnl6YehMXeZS+Ge3jbI3Y8cAXKegvXos/vnhxYKxHZPwR9B4G1makwMHgoE
	VCIDt5RNk5480mSR4zWjDri55nCk4bHGqAwFcYZlsjQKERggFPdZshMlJAFjJO9c
	rFzJgIP3zpVL9tOW91a1jhPio=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P7lN1jRr81pASA--.40861S2;
	Wed, 30 Dec 2026 18:00:45 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 11/14] md/raid5-ppl: fix wrong device sector for PPL IO during reshape
Date: Wed, 30 Dec 2026 18:00:41 +0800
Message-Id: <20261230100044.814590-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3P7lN1jRr81pASA--.40861S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw43uw1UXF4UCw45Kw1rJFb_yoWrZw1fp3
	95ta4SyrZ8Xry5Jw47JFWkCFWFq3s5G3yUt343G34I9w4fKryvyayUJFW8WFy0yr95Cw47
	J3y5trW5uFnagFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnNVgUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3Q2wX2s01k2zzgAA3G

From: Li Youhong <liyouhong@kylinos.cn>

raid5-ppl passes the location of the PPL header and of the logged
partial parity to sync_page_io() as rdev->ppl.sector - rdev->data_offset,
so that sync_page_io() adds the data offset back and the bio reaches
rdev->ppl.sector. The PPL is stored before the data area, so this sector
is negative.

sync_page_io() compares the sector it receives with
mddev->reshape_position to choose between rdev->data_offset and
rdev->new_data_offset. That comparison only makes sense for an array
sector. Once a reshape that increases the data offset is configured,
mddev->reshape_position is not MaxSector and mddev->reshape_backwards is
set. The comparison then holds for the negative PPL sector, and
new_data_offset is used. The PPL header is read from and written to
rdev->ppl.sector - data_offset + new_data_offset.

RAID5 with PPL can not run a reshape, check_reshape() rejects it, but a
reshape can still be configured:

	mdadm --grow /dev/md0 --data-offset=<new offset>

The reshape stays configured and never runs. The array is started with
mddev->reshape_position set each time, and at each start:

- ppl_load_distributed() does not find the PPL header, so the entries
  of the log are not recovered.
- ppl_write_empty_header() zeroes the PPL space, then writes the header
  to the wrong sector, which is in the data that still lives at
  rdev->data_offset, and corrupts the array.

This was reproduced with a 3 disk raid5 with PPL enabled, a data offset
of 4096 sectors and a new data offset of 34816 sectors. After the array
was stopped and assembled again, the header was read from and written to
sector 30736 of the member disks instead of sector 16, and a 1 MiB
region of the array no longer matched the data written before.

Fix this problem by passing the device sector of the PPL header and of
the logged partial parity to sync_page_io_at(), with 0 as the data
offset, so that the sector is used as given. sync_page_io_at() is added
by the earlier patch "md: add sync_page_io_at()" in this series.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid5-ppl.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c65e5..083a62ad60d4 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -905,10 +905,10 @@ static int ppl_recover_entry(struct ppl_log *log, struct ppl_header_entry *e,
 			pr_debug("%s:%*s reading pp disk sector %llu\n",
 				 __func__, indent, "",
 				 (unsigned long long)(ppl_sector + i));
-			if (!sync_page_io(log->rdev,
-					ppl_sector - log->rdev->data_offset + i,
-					block_size, page2, REQ_OP_READ,
-					false)) {
+			if (!sync_page_io_at(log->rdev,
+					     ppl_sector + i,
+					     block_size, page2, REQ_OP_READ,
+					     0)) {
 				pr_debug("%s:%*s read failed!\n", __func__,
 					 indent, "");
 				md_error(mddev, log->rdev);
@@ -983,8 +983,8 @@ static int ppl_recover(struct ppl_log *log, struct ppl_header *pplhdr,
 		while (pp_size) {
 			int s = pp_size > PAGE_SIZE ? PAGE_SIZE : pp_size;
 
-			if (!sync_page_io(rdev, sector - rdev->data_offset,
-					s, page, REQ_OP_READ, false)) {
+			if (!sync_page_io_at(rdev, sector, s,
+					     page, REQ_OP_READ, 0)) {
 				md_error(mddev, rdev);
 				ret = -EIO;
 				goto out;
@@ -1046,9 +1046,9 @@ static int ppl_write_empty_header(struct ppl_log *log)
 	pplhdr->signature = cpu_to_le32(log->ppl_conf->signature);
 	pplhdr->checksum = cpu_to_le32(~crc32c(~0, pplhdr, PAGE_SIZE));
 
-	if (!sync_page_io(rdev, rdev->ppl.sector - rdev->data_offset,
-			  PPL_HEADER_SIZE, page, REQ_OP_WRITE | REQ_SYNC |
-			  REQ_FUA, false)) {
+	if (!sync_page_io_at(rdev, rdev->ppl.sector,
+			      PPL_HEADER_SIZE, page, REQ_OP_WRITE | REQ_SYNC |
+			      REQ_FUA, 0)) {
 		md_error(rdev->mddev, rdev);
 		ret = -EIO;
 	}
@@ -1083,10 +1083,9 @@ static int ppl_load_distributed(struct ppl_log *log)
 
 	/* searching ppl area for latest ppl */
 	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
-		if (!sync_page_io(rdev,
-				  rdev->ppl.sector - rdev->data_offset +
-				  pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
-				  false)) {
+		if (!sync_page_io_at(rdev,
+				     rdev->ppl.sector + pplhdr_offset,
+				     PAGE_SIZE, page, REQ_OP_READ, 0)) {
 			md_error(mddev, rdev);
 			ret = -EIO;
 			/* if not able to read - don't recover any PPL */

