Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511094;
	b=wdS4vKtErvHhrFr1F7WBMa5ulIpZ90PyhnnVOmk61ShXwbxqQhukW5+bExh3eI6yLiLM
	 YMSP/dbu7/8fHvwQpaS3SBzGcOGFkT2kVkfUBy+/GSJEY2gwEN8/IIzRFgAejsv0gL39h
	 o05A+lLExRZvIml/zMz/Zi8acLftjvTghKqDCKw/nk1tmdyrEapalZf+90s+t8HUT4R0n
	 mW2Xo9LsSrWK8Q+l/Wn9AZP5PlP63Bo8lTg8HcwbFlzyTCLpfAFggsa9Kb8zIfciGpbEV
	 looxQxnxi3x3Sz2c/fO4SD+mhT5uYLw92p4GgvfoDRhIYiJdtKPXrbqA0dbeQuO8Y6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UoJICzV2kPJCqhr8jrbWPvf9iP8IGqRnXMUunQ3hR64=;
	b=rrevaHvZ/nzNBqcKr4KvdC+n3dvbR+LY6uFsTJSwnHC6sI0Ca5RNON4SzTvJ5U9mEuey
	 f7Q7sO+FgMvC7zO7Si9XvamWWT8rAdnRXG8E4Yhgd1SnU8ft9Ez+NK5yA9WFFYLDZnxS1
	 cjMgni09QJ+a6E6w0HanUG7WelYsBe7MoghMZOVJ0K0UH8h5AjL3qTayVXfY9DfwUBq+q
	 /w8r+FRLbwvaPR6MxtLRYmknWqMZISNvrflEFml62dzOfowSmx6gMMH3lv4Q9aMOeQQzG
	 ksRD0EVe1MxkGJKWbqHnap1dOcW792y8fZTEEGElX0xcrdqm3GQFIyqgUSKCMNLY3sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UXgfR+1Y;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51909606A335;
	Tue, 29 Dec 2026 02:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51909606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UXgfR+1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uo
	JICzV2kPJCqhr8jrbWPvf9iP8IGqRnXMUunQ3hR64=; b=UXgfR+1Y/YXs8CpMVx
	h4YN3mlhNXsSM28sGk2yj+UIjeD72K0YHyiTX+mpOKh+KJT38rR0JQgtmSVavX8D
	eBkP+zGX1maTOAcbpz3jIEqYa+sakjgwfpnOEfxSj7KpHM2v64EOokVdUE+b3D2e
	G2lMKAv3UPXO4+s8ywhdmXIdg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_+vhGTNrS0zQTA--.44264S2;
	Tue, 29 Dec 2026 10:24:33 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 11/14] md/raid5-ppl: fix wrong device sector for PPL IO during reshape
Date: Tue, 29 Dec 2026 10:24:29 +0800
Message-Id: <20261229022432.3438712-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3_+vhGTNrS0zQTA--.44264S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw43uw1UXF4UCw45Kw1rJFb_yoWrtryfpa
	95tFySyrZ8XFyrJw47JFWkCFWFq3s5G3yUt343G34xuw43Kryvyay8AFy8Wa40yr98Aw47
	J3y5trW5uFna9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrF4iUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gIm1GszGeIOCgAA3J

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

Fix this problem by passing rdev->data_offset to sync_page_io_at() for
the IO of the PPL header and of the logged partial parity, so that the
sector is used as given. sync_page_io_at() is added by the earlier patch
"md: add sync_page_io_at()" in this series.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid5-ppl.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c65e5..377cc4740754 100644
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
+					     ppl_sector - log->rdev->data_offset + i,
+					     block_size, page2, REQ_OP_READ,
+					     log->rdev->data_offset)) {
 				pr_debug("%s:%*s read failed!\n", __func__,
 					 indent, "");
 				md_error(mddev, log->rdev);
@@ -983,8 +983,9 @@ static int ppl_recover(struct ppl_log *log, struct ppl_header *pplhdr,
 		while (pp_size) {
 			int s = pp_size > PAGE_SIZE ? PAGE_SIZE : pp_size;
 
-			if (!sync_page_io(rdev, sector - rdev->data_offset,
-					s, page, REQ_OP_READ, false)) {
+			if (!sync_page_io_at(rdev, sector - rdev->data_offset, s,
+					     page, REQ_OP_READ,
+					     rdev->data_offset)) {
 				md_error(mddev, rdev);
 				ret = -EIO;
 				goto out;
@@ -1046,9 +1047,9 @@ static int ppl_write_empty_header(struct ppl_log *log)
 	pplhdr->signature = cpu_to_le32(log->ppl_conf->signature);
 	pplhdr->checksum = cpu_to_le32(~crc32c(~0, pplhdr, PAGE_SIZE));
 
-	if (!sync_page_io(rdev, rdev->ppl.sector - rdev->data_offset,
-			  PPL_HEADER_SIZE, page, REQ_OP_WRITE | REQ_SYNC |
-			  REQ_FUA, false)) {
+	if (!sync_page_io_at(rdev, rdev->ppl.sector - rdev->data_offset,
+			      PPL_HEADER_SIZE, page, REQ_OP_WRITE | REQ_SYNC |
+			      REQ_FUA, rdev->data_offset)) {
 		md_error(rdev->mddev, rdev);
 		ret = -EIO;
 	}
@@ -1083,10 +1084,10 @@ static int ppl_load_distributed(struct ppl_log *log)
 
 	/* searching ppl area for latest ppl */
 	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
-		if (!sync_page_io(rdev,
-				  rdev->ppl.sector - rdev->data_offset +
-				  pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
-				  false)) {
+		if (!sync_page_io_at(rdev,
+				     rdev->ppl.sector - rdev->data_offset +
+				     pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
+				     rdev->data_offset)) {
 			md_error(mddev, rdev);
 			ret = -EIO;
 			/* if not able to read - don't recover any PPL */

