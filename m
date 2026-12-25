Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194711;
	b=liPnMYtVTr9kSQeM91dzw2zW2fLhSByQXJ2UUQMHEFJC9S8pqxWdZPELU+cFWL30RIQ7
	 hrZdOeLEDnKv86CtSPVTxiRkpIhsQ5C108+6YCUtPmpnxWjAAEARP7i2ZUDB9MsAauRx6
	 jQudYUKfnBfEMTFvSw9LgyfcAerD4DHNRzoSZb2k9m/Dbx9EIShMlRaB+A8Xv9V1jB1+0
	 lYS8RC6jcwvb2kJ/MRmkYeUHA0KAIS5KfQ7+Pcyrg45n9G/AiCI0KRarZi1cFIDVINpDw
	 suf5RvdEKay+xQznVXwAxofCJcj74C0zDge+llRMbSZ5ZLx0N6CEC1MEhAhfBW6tPkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194711;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yScFseJiVZ5dUXbaKfxnb/IYk8cQ3tnh+7AohvOKYoI=;
	b=O+sP2OLS4z0Q+jieoZGxwiZgf3kRVT6XW5ZjsfMk847UdxHaVa5n4kq1f7OUlS9W8UBI
	 qCTZjuOcHhZInxK2o5uFv9Fmni0l4UuJSMwaLrB1I9emk3h8JRcrqQnvMn7RqQQ1HWgkH
	 suv9GAylcpRlDgPR8FT09yorLvATnJWFcZ6JIGxxwvHqQuQ9/tH26iLE/NxAHHiQ2vw6r
	 JsHdaY6D+wAehFKVjyWQccJCSxyfcEn5BN5dYZrkQM8vquIjvw5ixHkxLXzhVZ5acMuRg
	 F6NBcYttQEEQBm340F1n1+PFVnh+PiMdtzSYfiZZZ2+Kjd4z+XuO3RtDV2E7/NO5CNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LI5NqkuC;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDAC606A31A;
	Fri, 25 Dec 2026 10:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LI5NqkuC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yS
	cFseJiVZ5dUXbaKfxnb/IYk8cQ3tnh+7AohvOKYoI=; b=LI5NqkuCBklPx+ZeCt
	8bVCsmn3es7rZot3NpCtEiRxvrQZWS/JANs74TQ3Wt/CXxhkbXzSszm62IwAm17r
	cqbBVF8qKElFQ8bprYn7E9f46fG1BLhPqEjjp3rcC7RAPMmPNIx2zvSyaWXleUqZ
	sb3k+0kqEJOVX130NXu8+KLPs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD376PvRS5rZ4elNw--.61969S4;
	Fri, 25 Dec 2026 18:31:13 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 13/14] md/raid10: use the data IO offset for bad block accounting
Date: Fri, 25 Dec 2026 18:30:55 +0800
Message-Id: <20261225103056.825906-3-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225103056.825906-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
 <20261225103056.825906-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgD376PvRS5rZ4elNw--.61969S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3KF4Utw13Xw4kXryrGr47XFb_yoWDWw15pr
	WDJa4fJrW5JFyrWa1DZrZrWr9Y934fJrWUJ39xW34xG34fK3s7tFy8XrW5WFyj9Fy3Zr1j
	qws8urW7uwsrGFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqv3bUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RHzomsuRfE6zAAA3+

From: Li Youhong <liyouhong@kylinos.cn>

Bad blocks are stored as absolute sectors on the member disk.
rdev_set_badblocks() and rdev_clear_badblocks() add rdev->data_offset
or rdev->new_data_offset according to is_new. is_badblock() always
adds rdev->data_offset, and raid10 always passes is_new 0.

That is wrong while a reshape that changes the data offset is
incomplete. A block that has already been moved is accessed at
new_data_offset, but the bad block check and update still use
data_offset:

	data_offset = 2048
	new_data_offset = 4096
	sector = 1000
	IO address: 5096
	bad block address: 3048

The same mismatch exists in the normal read and write paths, in
wait_blocked_dev(), and in the read-error recovery that now issues IO
with choose_data_offset(). A write can then clear or record a bad
block at the old location, and a known bad block at the new location
can be missed.

Fix this problem by checking and updating bad blocks at the same data
offset as the IO. Add helpers that take is_new, and pass is_new from
raid10 whenever the IO uses choose_data_offset(). This includes
fix_recovery_read_error(), where it doesn't change anything because
recovery can't run until the reshape is finished. The other resync and
recovery paths use data_offset directly, so they keep is_new 0.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: f8c9e74ff083 ("md/raid10: Introduce 'prev' geometry to support reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.h     | 38 +++++++++++++++++++--------
 drivers/md/raid10.c | 63 +++++++++++++++++++++++++++++++--------------
 2 files changed, 71 insertions(+), 30 deletions(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index 50b932b568ed..c38670480b7c 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -296,33 +296,49 @@ enum flag_bits {
 	Nonrot,			/* non-rotational device (SSD) */
 };
 
-static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors,
-			      sector_t *first_bad, sector_t *bad_sectors)
+static inline int is_badblock_at(struct md_rdev *rdev, sector_t s,
+				 sector_t sectors, int is_new,
+				 sector_t *first_bad, sector_t *bad_sectors)
 {
+	sector_t offset = is_new ? rdev->new_data_offset : rdev->data_offset;
+
 	if (unlikely(rdev->badblocks.count)) {
-		int rv = badblocks_check(&rdev->badblocks, rdev->data_offset + s,
+		int rv = badblocks_check(&rdev->badblocks, offset + s,
 					sectors,
 					first_bad, bad_sectors);
 		if (rv) {
-			/* The bad range can start before data_offset */
-			if (*first_bad < rdev->data_offset) {
-				*bad_sectors -= rdev->data_offset - *first_bad;
-				*first_bad = rdev->data_offset;
+			/* The bad range can start before offset */
+			if (*first_bad < offset) {
+				*bad_sectors -= offset - *first_bad;
+				*first_bad = offset;
 			}
-			*first_bad -= rdev->data_offset;
+			*first_bad -= offset;
 		}
 		return rv;
 	}
 	return 0;
 }
 
-static inline int rdev_has_badblock(struct md_rdev *rdev, sector_t s,
-				    sector_t sectors)
+static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors,
+			      sector_t *first_bad, sector_t *bad_sectors)
+{
+	return is_badblock_at(rdev, s, sectors, 0, first_bad, bad_sectors);
+}
+
+static inline int rdev_has_badblock_at(struct md_rdev *rdev, sector_t s,
+				       sector_t sectors, int is_new)
 {
 	sector_t first_bad;
 	sector_t bad_sectors;
 
-	return is_badblock(rdev, s, sectors, &first_bad, &bad_sectors);
+	return is_badblock_at(rdev, s, sectors, is_new, &first_bad,
+			      &bad_sectors);
+}
+
+static inline int rdev_has_badblock(struct md_rdev *rdev, sector_t s,
+				    sector_t sectors)
+{
+	return rdev_has_badblock_at(rdev, s, sectors, 0);
 }
 
 extern bool rdev_set_badblocks(struct md_rdev *rdev, sector_t s, sector_t sectors,
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index b4050382bf4c..4b5c2bda11b6 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -71,6 +71,9 @@ static void allow_barrier(struct r10conf *conf);
 static void lower_barrier(struct r10conf *conf);
 static int _enough(struct r10conf *conf, int previous, int ignore);
 static int enough(struct r10conf *conf, int ignore);
+static sector_t choose_data_offset(struct r10bio *r10_bio,
+				   struct md_rdev *rdev);
+static int r10_badblocks_is_new(struct r10bio *r10_bio, struct md_rdev *rdev);
 static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
 				int *skipped);
 static void reshape_request_write(struct mddev *mddev, struct r10bio *r10_bio);
@@ -539,8 +542,9 @@ static void raid10_end_write_request(struct bio *bio)
 			set_bit(R10BIO_Uptodate, &r10_bio->state);
 
 		/* Maybe we can clear some bad blocks. */
-		if (rdev_has_badblock(rdev, r10_bio->devs[slot].addr,
-				      r10_bio->sectors) &&
+		if (rdev_has_badblock_at(rdev, r10_bio->devs[slot].addr,
+					 r10_bio->sectors,
+					 r10_badblocks_is_new(r10_bio, rdev)) &&
 		    !ignore_error) {
 			bio_put(bio);
 			if (repl)
@@ -783,8 +787,9 @@ static struct md_rdev *read_balance(struct r10conf *conf,
 			continue;
 
 		dev_sector = r10_bio->devs[slot].addr;
-		if (is_badblock(rdev, dev_sector, sectors,
-				&first_bad, &bad_sectors)) {
+		if (is_badblock_at(rdev, dev_sector, sectors,
+				   r10_badblocks_is_new(r10_bio, rdev),
+				   &first_bad, &bad_sectors)) {
 			if (best_dist < MaxSector)
 				/* Already have a better slot */
 				continue;
@@ -1077,6 +1082,11 @@ static sector_t choose_data_offset(struct r10bio *r10_bio,
 		return rdev->new_data_offset;
 }
 
+static int r10_badblocks_is_new(struct r10bio *r10_bio, struct md_rdev *rdev)
+{
+	return choose_data_offset(r10_bio, rdev) != rdev->data_offset;
+}
+
 static void raid10_unplug(struct blk_plug_cb *cb, bool from_schedule)
 {
 	struct raid1_plug_cb *plug = container_of(cb, struct raid1_plug_cb, cb);
@@ -1296,8 +1306,10 @@ static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			 */
 			if (test_bit(WriteErrorSeen, &rdev->flags) &&
 			    r10_bio->sectors &&
-			    rdev_has_badblock(rdev, dev_sector,
-					      r10_bio->sectors) < 0)
+			    rdev_has_badblock_at(rdev, dev_sector,
+						 r10_bio->sectors,
+						 r10_badblocks_is_new(r10_bio,
+								      rdev)) < 0)
 				/*
 				 * Mustn't write here until the bad
 				 * block is acknowledged
@@ -1418,8 +1430,10 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 			sector_t bad_sectors;
 			int is_bad;
 
-			is_bad = is_badblock(rdev, dev_sector, max_sectors,
-					     &first_bad, &bad_sectors);
+			is_bad = is_badblock_at(rdev, dev_sector, max_sectors,
+						r10_badblocks_is_new(r10_bio,
+								     rdev),
+						&first_bad, &bad_sectors);
 			if (is_bad && first_bad <= dev_sector) {
 				/* Cannot write here at all */
 				bad_sectors -= (dev_sector - first_bad);
@@ -2507,13 +2521,17 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 			 * it really is bad so there is no loss in not
 			 * recording it yet
 			 */
-			rdev_set_badblocks(rdev, addr, s, 0);
+			rdev_set_badblocks(rdev, addr, s,
+					   r10_badblocks_is_new(r10_bio, rdev));
 
 			if (rdev != conf->mirrors[dw].rdev) {
 				/* need bad block on destination too */
 				struct md_rdev *rdev2 = conf->mirrors[dw].rdev;
+				int is_new;
+
+				is_new = r10_badblocks_is_new(r10_bio, rdev2);
 				addr = r10_bio->devs[1].addr + sect;
-				ok = rdev_set_badblocks(rdev2, addr, s, 0);
+				ok = rdev_set_badblocks(rdev2, addr, s, is_new);
 				if (!ok) {
 					/* just abort the recovery */
 					pr_notice("md/raid10:%s: recovery aborted due to read error\n",
@@ -2574,7 +2592,9 @@ static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
 			    int sectors, struct page *page, enum req_op op,
 			    sector_t data_offset)
 {
-	if (rdev_has_badblock(rdev, sector, sectors) &&
+	int is_new = data_offset != rdev->data_offset;
+
+	if (rdev_has_badblock_at(rdev, sector, sectors, is_new) &&
 	    (op == REQ_OP_READ || test_bit(WriteErrorSeen, &rdev->flags)))
 		return -1;
 	if (sync_page_io_at(rdev, sector, sectors << 9, page, op,
@@ -2585,7 +2605,7 @@ static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
 		rdev_record_write_error(rdev);
 	}
 	/* need to record an error - either for the block or the device */
-	rdev_set_badblocks(rdev, sector, sectors, 0);
+	rdev_set_badblocks(rdev, sector, sectors, is_new);
 	return 0;
 }
 
@@ -2634,9 +2654,11 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (rdev &&
 			    test_bit(In_sync, &rdev->flags) &&
 			    !test_bit(Faulty, &rdev->flags) &&
-			    rdev_has_badblock(rdev,
-					      r10_bio->devs[sl].addr + sect,
-					      s) == 0) {
+			    rdev_has_badblock_at(rdev,
+						 r10_bio->devs[sl].addr + sect,
+						 s,
+						 r10_badblocks_is_new(r10_bio,
+								      rdev)) == 0) {
 				atomic_inc(&rdev->nr_pending);
 				success = sync_page_io_at(rdev,
 							  r10_bio->devs[sl].addr +
@@ -2666,7 +2688,7 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 				    rdev,
 				    r10_bio->devs[slot].addr
 				    + sect,
-				    s, 0)) {
+				    s, r10_badblocks_is_new(r10_bio, rdev))) {
 				r10_bio->devs[slot].bio
 					= IO_BLOCKED;
 			}
@@ -2797,7 +2819,8 @@ static void narrow_write_error(struct r10bio *r10_bio, int i)
 		wbio->bi_opf = REQ_OP_WRITE;
 
 		if (submit_bio_wait(wbio) &&
-		    !rdev_set_badblocks(rdev, wsector, sectors, 0)) {
+		    !rdev_set_badblocks(rdev, wsector, sectors,
+					r10_badblocks_is_new(r10_bio, rdev))) {
 			/*
 			 * Badblocks set failed, disk marked Faulty.
 			 * No further operations needed.
@@ -2905,7 +2928,8 @@ static void handle_write_completed(struct r10conf *conf, struct r10bio *r10_bio)
 				rdev_clear_badblocks(
 					rdev,
 					r10_bio->devs[m].addr,
-					r10_bio->sectors, 0);
+					r10_bio->sectors,
+					r10_badblocks_is_new(r10_bio, rdev));
 				rdev_dec_pending(rdev, conf->mddev);
 			} else if (bio != NULL && bio->bi_status) {
 				fail = true;
@@ -2918,7 +2942,8 @@ static void handle_write_completed(struct r10conf *conf, struct r10bio *r10_bio)
 				rdev_clear_badblocks(
 					rdev,
 					r10_bio->devs[m].addr,
-					r10_bio->sectors, 0);
+					r10_bio->sectors,
+					r10_badblocks_is_new(r10_bio, rdev));
 				rdev_dec_pending(rdev, conf->mddev);
 			}
 		}

