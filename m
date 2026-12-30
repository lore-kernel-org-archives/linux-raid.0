Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624635;
	b=PfyhJ6mlvTMJeViHzy4i9EZYEvRo4DULFyW1eGu8dhRKqp9IXT1Hc/JucpnJYWI1APRU
	 OFNd9TQcw9LVlrIX3hHPpvreKaMTKmEFs6He6/RDiy9xwD5ijDX7m/EdtDJ25Q4JgTGmj
	 wPU1wTlJL9mZk/eXsRP6rRnx5Xq4S71kZ8u+cTs6WXE09UDpzvF4zVGoKP/viLhRPR+Rh
	 qufnDGs1bUe3SWcmFZhKlKaNOXBBMK9wrhH6mVVCm8CS/y7f4y4FeN9Y8b+RIsBeroKhf
	 DqXOeBItRmKHnlksLD6+xF0ucSpzbjCum4wr38fykdyfdpfP7iFD6uLH8J4SX/+DVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sC5/H/JjR69x8EULuVyop9tGFHDjYhq9hOK8cYA0xng=;
	b=GDMnk7+FfLTIEg6doLV+n+kyKRQP0gqL26uyjFyVbtlAhCTHuLhJAKTfeiMDA27B2KT0
	 a+pspGCgHbD64RwCQI98ntUysx5DM7Hvepko9w6TyM4t59exJeQpbZJjEG7/39owvzdtD
	 UvSmKxUUfPPstoZkTxInunc5O8WoH+6eN1KPzPgqTOeCdU6OI5CPSInwxh5vbeJr9t5C7
	 jdPAvtOfp5a2Y8TGszXmZ9XDOpdyqjRMtGkRUr0ARtKPDUJCZeT9jIMOonZL3YWI3j4Gc
	 SQyzhh46WpBUreWXqucZRtfKZ4CbDV0vITXRyz48IwP0UTLd+aAh5HfP1wmEIy73MhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGRqgOpY;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAC4606A683;
	Wed, 30 Dec 2026 09:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAC4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGRqgOpY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sC
	5/H/JjR69x8EULuVyop9tGFHDjYhq9hOK8cYA0xng=; b=jGRqgOpYmTgUxu1g1q
	B+dTRZXNUHkJNEEiYPvFuF+XjzP0KaOM9MFLVaHXkshrIXGEw/Wa7S3+Lrp9J+pp
	9ZXfmalQRq0b7enRne2Cio5JvLr9ArfnI0XSvAu1Zzb308XbJbE27WkXFrLZ8Pwz
	GxxkWEh+uYuLCZgWwILI3vq2I=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S9;
	Wed, 30 Dec 2026 17:56:55 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 7/14] md/raid10: fix wrong data offset for read error with reshape
Date: Wed, 30 Dec 2026 17:56:36 +0800
Message-Id: <20261230095643.801655-8-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4ruF1Uury3ury8Gr4rZrb_yoW7Xry8p3
	98tasayr98Ja43Xw1UAaykCF1F934S9FWrt3srK3y29wn5Kr95ta4UGFWvgFykJF95ZF4U
	X3yYqrZxuFnrtaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2RRiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+Qd2JWs01Wd-swAA3M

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
index 245f797abbf5..dfefc4373f93 100644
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

