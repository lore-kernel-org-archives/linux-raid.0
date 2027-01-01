Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769048;
	b=oN4d8GzTzO8Df9LcyVi5YL2B5k5wEF5T0H1r92QV9pHWAfcghqnLSP3pn9ai01BZjoee
	 fpKvyo/p5J3AjOYTP2EUngFw0TiwI4C4aXxMWeJ1EwCdzwfPtaCABG7D569eWkAQeIxxt
	 t/ON/tU6fVBHLzYRGbfgVpYuomHR0TyP+HJNXL8dz3P7xqu4dFdR70rJ29+FzZSLUzu1n
	 6SCm5FJR9sCGHMKdWwcHkuqEMzegD5NAxHxJk7C/qjqYmP9y2eK3vHcVZMiE4MEB659nI
	 NBZr1kiIkzcCrqNWWOvgwMmSluQaQC/yqLIUj9h1ZRo2csMm12ykuNSJlXN9V9Cfzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=i6WyfbrHlUj2xEIPRImu9D4iqIy3UWqiAdjEvvur5sI=;
	b=OHBYka5nhXBhmgk0hfC0wobGdRoSenqNJLlt5gTikMXC9Xw0MJFc0ETRek4pSocVEjPb
	 xw5ZllKXalKQMaGCA86vYJBjYWWQjq04xOl3x+Et5vGtAX53ft5YlJfu2GuSXJ596iHuz
	 g8Y783iW5Zlr1U5uXVyV0M9cx9cOUTz2A8aqNnZ5vDFx7CYNcWXpIHWy2AS2av5PLBeZu
	 a/QssEf8siicZ12uuLcKmDQyLrEELMWCqefuXQAvQ2Euyx1tVUSZKvMF2iWpIgEWcUwFr
	 WZIHxtnDWAQsP27Hpxjh9cdqMo7cIpok5TOjG2OvEqnt3kaUCAeO08q6aV7sTIXuHGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gTDL6NWK;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F66B606A31F;
	Fri,  1 Jan 2027 02:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F66B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gTDL6NWK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=i6
	WyfbrHlUj2xEIPRImu9D4iqIy3UWqiAdjEvvur5sI=; b=gTDL6NWK3h3MNqgDy5
	7BasyxBzvDN1zDFvtLLZRyVxu74TfG0bOONDukZ6m2iXu7DOl/SKqKBfGX93Ka3z
	NFdPTa7iDWdF2n8VuXZDqJItWzbT2RtGiKbp78x2rAdXmwHvApyfK/GIgAItD6oh
	wX6SnOmbBlEVcjQBCN8g1EHaU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H4WBCTdrgLAKTA--.48442S2;
	Fri, 01 Jan 2027 10:03:47 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 11/12] md/raid5-ppl: fix wrong device sector for PPL IO during reshape
Date: Fri,  1 Jan 2027 10:03:40 +0800
Message-Id: <20270101020341.53725-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H4WBCTdrgLAKTA--.48442S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw43uw1UXF4UCw45Kw1rJFb_yoWrZw1fp3
	95ta4SyrZ8Xry5Jw47JFWkCFWFq3s5G3yUt343G34I9w4fKryvyayUJFW8WFy0yr95Cw47
	J3y5trW5uFnagFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joWlkUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3QMLuWs3CYM1vQAA3y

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

