Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194038;
	b=JVI3UeilIWGrm7fkvRwDDJZKA68lKlr+b9kdQ1eBiDEc3uAcSon5a47JlIjObkedzySo
	 Qcm+l5S8bNsnKFyJuqveU5MYKzMyPfCNPFVi/DUnHcOK9KwM1Dgq/X4QxleYWabw7g3gz
	 JTkwC1tFPQ2csioVUevrvaXY+9wlza7p2sEwRfYqxgjn+YrDA4T2awgDQnwyu9LtiEq4l
	 AjyFm4jo0O3Qb9wV8TItV8uzvxiVG9gHn/rL7NPBw8tVJjf5KLY3xFAE59h/J0chzzZUn
	 GOoxgn3ILOSrs2GDXyrLGkCchpW/1UxQRuDUJ4PCOjFg4KDo7ApUNH8NZsZN2iUoqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194038;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8xcx2gSURzibP/9XNaOnwkIntMn45Cqji71Y7Spmr/A=;
	b=VtHRlVbWIUyzxQ6Bm8sJAm8prXs2v2ry5Rwnq/paJtTd8KAvh0sLuegVDVbjGaJy/McI
	 tx1Ru369jk8MVbnPRB+COqzDx0uy4KT5k1TFvSA2x98Vy/2k22FqcXgC+sNOM3JThAhnx
	 t8AEFlhZT6h4nBfFnUjYlld2OwbTvlZucw41JLk8F6aFoKe09WQpV6uMiC/ySoVpYEK42
	 4NXNjB3XBikgbsF/TAW33qn4oGLjBqswCRINM6MPGme8IpPIB1v9sI6KmGDjEr0JDxF/t
	 i+eWBRzQVqUt2TnSJBeg9O3mMQ2PuyPAfqntvztonljSlmJYLxReziG9i+pglzprwxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bPoBOl3x;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFA6606A320;
	Fri, 25 Dec 2026 10:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFA6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bPoBOl3x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8x
	cx2gSURzibP/9XNaOnwkIntMn45Cqji71Y7Spmr/A=; b=bPoBOl3xBwwtg0Hlrs
	CPTRlxKT1amg2WiRLCXV4PLiGZKNuL1MXQV/WPaDh85OW1Ad0DBvn+qPODalRT2r
	1yziPdloPw+KH5wDE1W38JD2lcu5PQxzP6ilEQ/uxNyx1xS2A6/Om+6YBvipZnsb
	067hPIGFsnH8txndVcIaj6z/g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S8;
	Fri, 25 Dec 2026 18:20:11 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 6/14] md/raid10: fix wrong data offset for read error with reshape
Date: Fri, 25 Dec 2026 18:19:52 +0800
Message-Id: <20261225102000.793218-7-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225102000.793218-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4ruF1Uury3ury8Ww4UJwb_yoWfXFy3p3
	s8ta4Sy398Ja43Xw17AFZ7CF9Yg34S9rWUt3srG34I9w1fKryvyFyUJFW09FykGF98Cr42
	q3yYqrW3u3Z7J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RxO-GsuQ1wayAAA3f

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

Fix this problem by adding a new helper sync_page_io_at(), which
accepts the data offset from caller, and use this helper for raid10, so
that the data offset is always consistent with choose_data_offset().

sync_page_io() still chooses the offset itself. It checks
mddev->reshape_position before reading rdev->data_offset, same as
before, so that a reshape finishing in between cannot leave the caller
with the old data_offset.

Note that handle_reshape_read_error() reads the data from the old
layout before it is moved, and the temporary r10bio in it doesn't have
R10BIO_Previous set, so rdev->data_offset is used directly.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: 1fdd6fc92f33 ("md: teach sync_page_io about new_data_offset.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.c     | 54 ++++++++++++++++++++++++++++++++++-------
 drivers/md/md.h     |  3 +++
 drivers/md/raid10.c | 58 ++++++++++++++++++++++++++-------------------
 3 files changed, 81 insertions(+), 34 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index fab22eaa267b..4db0094c3489 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1187,8 +1187,9 @@ int md_super_wait(struct mddev *mddev)
 	return 0;
 }
 
-int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
-		 struct page *page, blk_opf_t opf, bool metadata_op)
+static int __sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
+			  struct page *page, blk_opf_t opf, bool metadata_op,
+			  sector_t data_offset)
 {
 	struct bio bio;
 	struct bio_vec bvec;
@@ -1198,19 +1199,54 @@ int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
 	else
 		bio_init(&bio, rdev->bdev, &bvec, 1, opf);
 
+	bio.bi_iter.bi_sector = sector + data_offset;
+	__bio_add_page(&bio, page, size, 0);
+
+	submit_bio_wait(&bio);
+
+	return !bio.bi_status;
+}
+
+/**
+ * sync_page_io_at - synchronously submit a page of IO to a device with
+ *		     the given data offset.
+ * @rdev:		device to write/read
+ * @sector:		sector to write/read (in 512-byte sectors), relative
+ *			to @data_offset
+ * @size:		size of the page, bytes
+ * @page:		page to write/read
+ * @opf:		operation flags (e.g. REQ_OP_READ)
+ * @data_offset:	data offset of @sector in @rdev
+ *
+ * Same as sync_page_io(), except that the data offset is provided by the
+ * caller. This must be used if @sector is not an array sector, because
+ * sync_page_io() chooses the data offset by comparing @sector with
+ * mddev->reshape_position, which is an array sector.
+ */
+int sync_page_io_at(struct md_rdev *rdev, sector_t sector, int size,
+		    struct page *page, blk_opf_t opf, sector_t data_offset)
+{
+	return __sync_page_io(rdev, sector, size, page, opf, false,
+			      data_offset);
+}
+EXPORT_SYMBOL_GPL(sync_page_io_at);
+
+int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
+		 struct page *page, blk_opf_t opf, bool metadata_op)
+{
+	sector_t data_offset;
+
 	if (metadata_op)
-		bio.bi_iter.bi_sector = sector + rdev->sb_start;
+		data_offset = rdev->sb_start;
 	else if (rdev->mddev->reshape_position != MaxSector &&
 		 (rdev->mddev->reshape_backwards ==
 		  (sector >= rdev->mddev->reshape_position)))
-		bio.bi_iter.bi_sector = sector + rdev->new_data_offset;
+		data_offset = rdev->new_data_offset;
 	else
-		bio.bi_iter.bi_sector = sector + rdev->data_offset;
-	__bio_add_page(&bio, page, size, 0);
+		data_offset = rdev->data_offset;
 
-	submit_bio_wait(&bio);
-
-	return !bio.bi_status;
+	return __sync_page_io(rdev, sector, size, page, opf, metadata_op,
+			      data_offset);
 }
 EXPORT_SYMBOL_GPL(sync_page_io);
 
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..a42d1ae60031 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -937,6 +937,9 @@ void md_write_metadata(struct mddev *mddev, struct md_rdev *rdev,
 extern int md_super_wait(struct mddev *mddev);
 extern int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
 		struct page *page, blk_opf_t opf, bool metadata_op);
+extern int sync_page_io_at(struct md_rdev *rdev, sector_t sector, int size,
+			   struct page *page, blk_opf_t opf,
+			   sector_t data_offset);
 extern void md_do_sync(struct md_thread *thread);
 extern void md_new_event(void);
 extern void md_allow_write(struct mddev *mddev);
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 6dcc653bc3de..76400b053707 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2469,19 +2469,21 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 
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
@@ -2555,12 +2557,14 @@ static void recovery_request_write(struct mddev *mddev, struct r10bio *r10_bio)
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
@@ -2620,12 +2624,13 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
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
@@ -2671,7 +2676,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_WRITE)
+					     s, conf->tmppage, REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev))
 			    == 0) {
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: read correction write failed (%d sectors at %llu on %pg)\n",
@@ -2703,7 +2709,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			switch (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_READ)) {
+					     s, conf->tmppage, REQ_OP_READ,
+					     choose_data_offset(r10_bio, rdev))) {
 			case 0:
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: unable to read back corrected sectors (%d sectors at %llu on %pg)\n",
@@ -4951,11 +4958,12 @@ static int handle_reshape_read_error(struct mddev *mddev,
 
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

