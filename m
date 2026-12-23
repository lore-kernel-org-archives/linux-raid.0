Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019851;
	b=l54qve7Eqkfp5fxP15mLEFpT1kopZ9Wk6RWw6N+OPwQaXXtK6k7ybiO7tOIopvdRxRqv
	 fy1BjLD0oidddCm5be4qWMU24m1teBiPMW2g3uybwNsz0Y03XsBNm2ZKNCMh3h0WWRkeV
	 gK539Wzbph70g9rrMWq4wX4Hl+luNUdLvthkRy3M/Xoyefe54b6GPMvDT2cpyrHPSd0/F
	 67zjNc4ng0lM+BYF+1Eiq4SJBm44+U/vxglbBLzTj/Sh571znzSp9dmg2ZsUHGKtxBNVl
	 9d9khdULyCS/1Nn8Qq7Fy9i33GZ2dUsJCVo/qin2tr212gC08F2BCEAer9JfAvjo2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019851;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ul17WI3R+UjJGfcaZ4+QEyP/oKu7whB6QvROdIrbDeI=;
	b=HGa1RfhvJDQvikPoWf1O2r4WJ0eEgXSwNqMvCxp7W1fqy3+E1n7BRFn7JY2vDveVbj8m
	 xtPkP81qPCf3XWpnk+tQ9gYoHxaQtcPF+7WSe+gkNhCFc6SMPNkpUaMP36cD6qe0JYGTj
	 +r4zG/Efxd7O1uwXnxgrD4yeP4a0f2WcE0gNggUzgxhF92LnIhPme6UqeqMHdTiGIJeji
	 FnYUV3l2/Bulbk4OjH0jnlK8cpEX2Rwv6/xGCsoZnnmcb/yM+01xXvJxHxCbC3EeHZCgg
	 9If5NJeZAYQlXC1aJeo0IrHmeHMwGM99a1zm/SKx/pk8LMjWwKpN9Vk/UvkPBcWYxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gqVF5e04;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BA6606A31A;
	Wed, 23 Dec 2026 09:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gqVF5e04
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ul
	17WI3R+UjJGfcaZ4+QEyP/oKu7whB6QvROdIrbDeI=; b=gqVF5e04cSbA4eAA1e
	vUsZvU7IsBABHJ9J0aR+MunM86BVuEplAAhXNB7X+V8G2fg6YJcPqarplvlp6jMm
	OBQJqz6MmmkQQxHqg6orpdxulW/mGkwmkid8tLww6iBbsShP7P2xhTTfp6m/p8zD
	Fm/erU/97iOEeiK/y0uid5wz4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S8;
	Wed, 23 Dec 2026 17:57:07 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 6/9] md/raid10: fix wrong data offset for read error with reshape
Date: Wed, 23 Dec 2026 17:56:51 +0800
Message-Id: <20261223095654.847848-7-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223095654.847848-1-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4ruF1Uury3ury8Ww4UJwb_yoWfGw15p3
	98tasay398Ja43Xw17JF97CFyFg34S9rW8t3srG34S9w1fKryqyFyUJFW0gFykJF98Cr42
	q3yYqrW3uwn7G3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcb1bUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+ROIN2srmvMBngAA3j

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

Note that handle_reshape_read_error() reads the data from the old
layout before it is moved, and the temporary r10bio in it doesn't have
R10BIO_Previous set, so rdev->data_offset is used directly.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: 1fdd6fc92f33 ("md: teach sync_page_io about new_data_offset.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.c     | 54 +++++++++++++++++++++++++++++++++--------
 drivers/md/md.h     |  3 +++
 drivers/md/raid10.c | 58 ++++++++++++++++++++++++++-------------------
 3 files changed, 80 insertions(+), 35 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index fab22eaa267b..b68f6e1903a9 100644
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
@@ -1198,20 +1199,53 @@ int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
 	else
 		bio_init(&bio, rdev->bdev, &bvec, 1, opf);
 
-	if (metadata_op)
-		bio.bi_iter.bi_sector = sector + rdev->sb_start;
-	else if (rdev->mddev->reshape_position != MaxSector &&
-		 (rdev->mddev->reshape_backwards ==
-		  (sector >= rdev->mddev->reshape_position)))
-		bio.bi_iter.bi_sector = sector + rdev->new_data_offset;
-	else
-		bio.bi_iter.bi_sector = sector + rdev->data_offset;
+	bio.bi_iter.bi_sector = sector + data_offset;
 	__bio_add_page(&bio, page, size, 0);
 
 	submit_bio_wait(&bio);
 
 	return !bio.bi_status;
 }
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
+	sector_t data_offset = rdev->data_offset;
+
+	if (metadata_op)
+		data_offset = rdev->sb_start;
+	else if (rdev->mddev->reshape_position != MaxSector &&
+		 (rdev->mddev->reshape_backwards ==
+		  (sector >= rdev->mddev->reshape_position)))
+		data_offset = rdev->new_data_offset;
+
+	return __sync_page_io(rdev, sector, size, page, opf, metadata_op,
+			      data_offset);
+}
 EXPORT_SYMBOL_GPL(sync_page_io);
 
 static int read_disk_sb(struct md_rdev *rdev, int size)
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
index 5fb348d2624f..bb54a538c743 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2472,19 +2472,21 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 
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
@@ -2558,12 +2560,14 @@ static void recovery_request_write(struct mddev *mddev, struct r10bio *r10_bio)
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
@@ -2623,12 +2627,13 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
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
@@ -2674,7 +2679,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_WRITE)
+					     s, conf->tmppage, REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev))
 			    == 0) {
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: read correction write failed (%d sectors at %llu on %pg)\n",
@@ -2706,7 +2712,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			switch (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_READ)) {
+					     s, conf->tmppage, REQ_OP_READ,
+					     choose_data_offset(r10_bio, rdev))) {
 			case 0:
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: unable to read back corrected sectors (%d sectors at %llu on %pg)\n",
@@ -4954,11 +4961,12 @@ static int handle_reshape_read_error(struct mddev *mddev,
 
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
-- 
2.25.1

