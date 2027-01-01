Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768749;
	b=uJCEraDtxiMYS0UgwkwacnibpW65z/FlXG3v/AfIlQclemiB/mF0xi6Wr78QL1Xfh2LP
	 X9oWsAc/BIVh1b4MI3h+hLGcOGJAc4whz2UnXpIGmut6PExTXLUIeCslMpIzojoc9Cbf7
	 O9tzHDWxWZFQs5rD/ZB70LUmEsSfqp8SJV6kjwQCppHCyHQDV5nk/tnP6t5tiyz5wgN3p
	 4TEb1yzPTM0C58T0GodD7bkbK+GqpNkAccuuvSZWYG0avJlpkivrHVQQE4nFIh58cfkEn
	 VEQJr7d/7OFP3izlHo93ZbUDJ0pFAvfvgUX+c6zYD+homGGAP7VyZs1TZySS7KIMyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768749;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WhyyMWHJ4d50BNflC5Qv3Kl2fMy5m8MW4dZOCoB71zU=;
	b=X5QrhI2fj25+bVeXjSz3Wo05ISG4ppUCNwrVkQT//noqBis7ApsWWWNFfzYJ3GUTq7Qt
	 34VFlCp661FI7gvTVQymJIqgE05FHO96nkf+t689pjXQQf373TSFChEeAOHC5weUuLVd2
	 Bhpr0XQ+G6HeukzhuHL5V7yON1rCR/v5cwpi8/z770V8gEBhG/kvhlYg536aVmUxmeTZc
	 MHlLVkiCA8l2IoX6ySw6II0H9JYosenyh99j30Cs1zPnAKzn+v+wy/YlT3/gLVLQHzP+H
	 Tmw+lYA3ChIsoojmStzWcWuoqho7zrA0FG5ZIQDjKu4MkMFeamm2n2KscT7zORRkbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oLUIj3mE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94122606A699;
	Fri,  1 Jan 2027 01:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94122606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oLUIj3mE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Wh
	yyMWHJ4d50BNflC5Qv3Kl2fMy5m8MW4dZOCoB71zU=; b=oLUIj3mEYeskTLqcAZ
	PUCQWxUALdC8k/Ctt1rDGQ3l+PO2rc9ISyfbC3asCGrfN+Novz1Qfsii2mW+VTMI
	xu5jMJNIGW32eMarQuVfWSyDlE8d/lZmtIbp3G3iGlnlx/wX9udZDJeLD+551wRJ
	SVXffdcZpqdMynINSzcAZqvY4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S9;
	Fri, 01 Jan 2027 09:58:52 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 7/12] md/raid10: fix wrong data offset for read error with reshape
Date: Fri,  1 Jan 2027 09:58:32 +0800
Message-Id: <20270101015837.38477-8-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4ruF1Uury3ury8Gr4rZrb_yoW7Xry8p3
	98tasayr98Ja43Xw1UAa4kCF1F934F9FWrt3srK3y29wn3Kr95ta4UGFWvgFykJF95ZF4U
	X3yYqrZxuFnrtaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2E_NUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3h3BcGs3CF0clQAA3y

From: Li Youhong <liyouhong@kylinos.cn>

sync_page_io() chooses the data offset by comparing the sector with
mddev->reshape_position:

	else if (rdev->mddev->reshape_position != MaxSector &&
		 (rdev->mddev->reshape_backwards ==
		  (sector >= rdev->mddev->reshape_position)))
		bio.bi_iter.bi_sector = sector + rdev->new_data_offset;

mddev->reshape_position is an array sector. However, raid10 passes
device sector to sync_page_io() from fix_read_error(),
fix_recovery_read_error(), r10_sync_page_io() and
handle_reshape_read_error(), and device sector doesn't equal to array
sector if copies is less than raid_disks.

Take a 4 disks raid10 n2 array as an example, device sector is roughly
half of array sector. For a block that array sector is in the range
[reshape_position, 2 * reshape_position), data is not moved yet and
should be read from data_offset. However, the device sector is less
than reshape_position, hence new_data_offset is used instead. Then the
stale data can be written to all copies by fix_read_error() or
reshape.

Fix this problem by using sync_page_io_at(), which was added by the
previous patch, for raid10, so that the data offset is always consistent
with choose_data_offset().

Note that handle_reshape_read_error() reads the data from the old
layout before it is moved, and the temporary r10bio in it doesn't have
R10BIO_Previous set, so rdev->data_offset is used directly.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: 1fdd6fc92f33 ("md: teach sync_page_io about new_data_offset.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 58 ++++++++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index b3f9f7472c16..e32f0f1239ec 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2470,19 +2470,21 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 
 		rdev = conf->mirrors[dr].rdev;
 		addr = r10_bio->devs[0].addr + sect;
-		ok = sync_page_io(rdev,
-				  addr,
-				  s << 9,
-				  pages[idx],
-				  REQ_OP_READ, false);
+		ok = sync_page_io_at(rdev,
+				     addr,
+				     s << 9,
+				     pages[idx],
+				     REQ_OP_READ,
+				     choose_data_offset(r10_bio, rdev));
 		if (ok) {
 			rdev = conf->mirrors[dw].rdev;
 			addr = r10_bio->devs[1].addr + sect;
-			ok = sync_page_io(rdev,
-					  addr,
-					  s << 9,
-					  pages[idx],
-					  REQ_OP_WRITE, false);
+			ok = sync_page_io_at(rdev,
+					     addr,
+					     s << 9,
+					     pages[idx],
+					     REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev));
 			if (!ok) {
 				rdev_record_write_error(rdev);
 			}
@@ -2556,12 +2558,14 @@ static void recovery_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 }
 
 static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
-			    int sectors, struct page *page, enum req_op op)
+			    int sectors, struct page *page, enum req_op op,
+			    sector_t data_offset)
 {
 	if (rdev_has_badblock(rdev, sector, sectors) &&
 	    (op == REQ_OP_READ || test_bit(WriteErrorSeen, &rdev->flags)))
 		return -1;
-	if (sync_page_io(rdev, sector, sectors << 9, page, op, false))
+	if (sync_page_io_at(rdev, sector, sectors << 9, page, op,
+			    data_offset))
 		/* success */
 		return 1;
 	if (op == REQ_OP_WRITE) {
@@ -2621,12 +2625,13 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 					      r10_bio->devs[sl].addr + sect,
 					      s) == 0) {
 				atomic_inc(&rdev->nr_pending);
-				success = sync_page_io(rdev,
-						       r10_bio->devs[sl].addr +
-						       sect,
-						       s<<9,
-						       conf->tmppage,
-						       REQ_OP_READ, false);
+				success = sync_page_io_at(rdev,
+							  r10_bio->devs[sl].addr +
+							  sect,
+							  s<<9,
+							  conf->tmppage,
+							  REQ_OP_READ,
+							  choose_data_offset(r10_bio, rdev));
 				rdev_dec_pending(rdev, mddev);
 				if (success)
 					break;
@@ -2672,7 +2677,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_WRITE)
+					     s, conf->tmppage, REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev))
 			    == 0) {
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: read correction write failed (%d sectors at %llu on %pg)\n",
@@ -2704,7 +2710,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			switch (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_READ)) {
+					     s, conf->tmppage, REQ_OP_READ,
+					     choose_data_offset(r10_bio, rdev))) {
 			case 0:
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: unable to read back corrected sectors (%d sectors at %llu on %pg)\n",
@@ -4955,11 +4962,12 @@ static int handle_reshape_read_error(struct mddev *mddev,
 
 			addr = r10b->devs[slot].addr + idx * PAGE_SIZE;
 			atomic_inc(&rdev->nr_pending);
-			success = sync_page_io(rdev,
-					       addr,
-					       s << 9,
-					       pages[idx],
-					       REQ_OP_READ, false);
+			success = sync_page_io_at(rdev,
+						  addr,
+						  s << 9,
+						  pages[idx],
+						  REQ_OP_READ,
+						  rdev->data_offset);
 			rdev_dec_pending(rdev, mddev);
 			if (success)
 				break;

