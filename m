Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624862;
	b=aiH7W0DvMNq/O5oWPb3i1108tLDCFDIM1U9ixS3tt+7hKcdM0ZbQKvYaGD9ll+U+/XEn
	 rGJXrQlYiq1mv8jOmce0lWKH/Tu5v9sHav/brGB77Ob8tCs8KbklQE9jv2uDPwU4ZaPnn
	 ohh6d3GsWq/VzKBY8jrIcUmUcXvkXUVHqHqEi69GWwqpo6ujuLqXxtCyJbz+U6OhU2BgO
	 OSoLSIPgr85y7G9Ko2DBW0QFzLpmr+GUgsIr7s+e5qry7JQN0ioQKaZJRT2s+duQRlQlE
	 p2bjdP7YNIvq7W0Is6vYsOcO2SDdmK0DZcGk8n3+gdJW+H6h6jqEUZZNCfF+AYAokpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UDtbKnjsTYl//YJokVhyPBlavdXraDyQElKfVxGVjPA=;
	b=iW7g13S5tCiFt35W98RHNG3MJsiSG3/+xzXNj4cWhbSeMLoxrIzqXAQmhBAqKa+YNohR
	 Q7zgrXGa8H8VQiMgaRTBYO20laeQayYMkbGlcNglUlUW/Q2psPriLtod9CEZi8zHISFKN
	 Mt+L8J21lEKsnu+iIFD1Es+KFCx4X3ehexpCCU6CelYQNyVOi/ZYz6bCN+k60BxDxqF0n
	 er+ATlhAsiPrwBPJR3WtDVeUIi3Vd/VJJGCKZRvcAFFsN5zDGEM5ZXsTghyi6AchmBCP+
	 UAZozum7zd0jNr3rBfGo8njmzeeBym1sYAJ7ixBEZaz6GtOjN0TfmrwlDz65hIhn4pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nHRFpHO0;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A41606A682;
	Wed, 30 Dec 2026 10:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A41606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nHRFpHO0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=UD
	tbKnjsTYl//YJokVhyPBlavdXraDyQElKfVxGVjPA=; b=nHRFpHO0PVKktlLP5n
	gh6GOdMDyya/AaQCBl17JfuLVU3gDAdTpeuTJrGGbo6vgO+vydX5lQ9GIaFmglnJ
	6j03mMiEf6CR4f9+VWBjXr+QBsoXLVaEbatSUuccP3uqjbIQjC+oQAgji4NUCjgp
	vsr1pQCWH1ZMCYOp5TQfSvIw4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P7lN1jRr81pASA--.40861S4;
	Wed, 30 Dec 2026 18:00:47 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 13/14] md/raid10: use the data IO offset for bad block accounting
Date: Wed, 30 Dec 2026 18:00:43 +0800
Message-Id: <20261230100044.814590-3-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3P7lN1jRr81pASA--.40861S4
X-Coremail-Antispam: 1Uf129KBjvAXoW3KF4Utw1DuF1fWF47AFW5KFg_yoW8Jr15Wo
	Wrtw13uw15Xr13WrWktFyFyr4Yga98uryrJwsY9rs8Grs8uws0kw1fGryrX3y3Jay3ZFyU
	J34vqFyrAFWvyrW3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU3_HUUUUUU
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+Q+wX2s01k+OLwAA3+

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

Fix this problem by checking and updating bad blocks at the data
offset of the IO. Add is_badblock_at() and rdev_has_badblock_at(),
which take is_new like rdev_set_badblocks() and rdev_clear_badblocks()
do, and pass is_new from raid10 whenever the IO uses a data offset
other than rdev->data_offset.

The completion handlers of a write must not calculate is_new again
from the reshape state when the write completes: the state can have
changed by then, and the result can differ from the offset that the
write was submitted with. So raid10_find_phys() records in
R10BIO_NewDataOffset whether the data of the IO is at
rdev->new_data_offset, and the completion handlers use that record.

This includes fix_recovery_read_error(), where it doesn't change
anything because recovery can't run until the reshape is finished.
The other resync and recovery paths use rdev->data_offset directly,
so they keep is_new 0.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: f8c9e74ff083 ("md/raid10: Introduce 'prev' geometry to support reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.h     | 45 +++++++++++++++++---------
 drivers/md/raid10.c | 79 +++++++++++++++++++++++++++++++++------------
 drivers/md/raid10.h |  4 +++
 3 files changed, 92 insertions(+), 36 deletions(-)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index d31211d2b210..2da3398c1881 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -296,36 +296,49 @@ enum flag_bits {
 	Nonrot,			/* non-rotational device (SSD) */
 };
 
-static inline int is_badblock(struct md_rdev *rdev, sector_t s, sector_t sectors,
-			      sector_t *first_bad, sector_t *bad_sectors)
+static inline int is_badblock_at(struct md_rdev *rdev, sector_t s,
+				 sector_t sectors, int is_new,
+				 sector_t *first_bad, sector_t *bad_sectors)
 {
 	if (unlikely(rdev->badblocks.count)) {
-		sector_t data_offset = READ_ONCE(rdev->data_offset);
-		int rv;
-
-		rv = badblocks_check(&rdev->badblocks, data_offset + s,
-				    sectors,
-				    first_bad, bad_sectors);
+		sector_t offset = is_new ? READ_ONCE(rdev->new_data_offset)
+				 : READ_ONCE(rdev->data_offset);
+		int rv = badblocks_check(&rdev->badblocks, offset + s,
+					sectors,
+					first_bad, bad_sectors);
 		if (rv) {
-			/* The bad range can start before data_offset */
-			if (*first_bad < data_offset) {
-				*bad_sectors -= data_offset - *first_bad;
-				*first_bad = data_offset;
+			/* The bad range can start before offset */
+			if (*first_bad < offset) {
+				*bad_sectors -= offset - *first_bad;
+				*first_bad = offset;
 			}
-			*first_bad -= data_offset;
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
index 5b6207e3c43d..9380e60b8584 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -71,6 +71,7 @@ static void allow_barrier(struct r10conf *conf);
 static void lower_barrier(struct r10conf *conf);
 static int _enough(struct r10conf *conf, int previous, int ignore);
 static int enough(struct r10conf *conf, int ignore);
+static int r10_bio_is_new(struct r10bio *r10_bio);
 static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
 				int *skipped);
 static void reshape_request_write(struct mddev *mddev, struct r10bio *r10_bio);
@@ -539,8 +540,9 @@ static void raid10_end_write_request(struct bio *bio)
 			set_bit(R10BIO_Uptodate, &r10_bio->state);
 
 		/* Maybe we can clear some bad blocks. */
-		if (rdev_has_badblock(rdev, r10_bio->devs[slot].addr,
-				      r10_bio->sectors) &&
+		if (rdev_has_badblock_at(rdev, r10_bio->devs[slot].addr,
+					 r10_bio->sectors,
+					 r10_bio_is_new(r10_bio)) &&
 		    !ignore_error) {
 			bio_put(bio);
 			if (repl)
@@ -664,6 +666,18 @@ static void raid10_find_phys(struct r10conf *conf, struct r10bio *r10bio)
 	} else
 		clear_bit(R10BIO_Previous, &r10bio->state);
 
+	/*
+	 * Record which data offset the IO uses, so that the same offset
+	 * is used for the bad blocks when the IO completes, even if the
+	 * reshape state changes in between.
+	 */
+	if (!test_bit(R10BIO_Previous, &r10bio->state) &&
+	    (conf->reshape_progress != MaxSector ||
+	     test_bit(MD_RECOVERY_RESHAPE, &conf->mddev->recovery)))
+		set_bit(R10BIO_NewDataOffset, &r10bio->state);
+	else
+		clear_bit(R10BIO_NewDataOffset, &r10bio->state);
+
 	__raid10_find_phys(geo, r10bio);
 }
 
@@ -783,8 +797,9 @@ static struct md_rdev *read_balance(struct r10conf *conf,
 			continue;
 
 		dev_sector = r10_bio->devs[slot].addr;
-		if (is_badblock(rdev, dev_sector, sectors,
-				&first_bad, &bad_sectors)) {
+		if (is_badblock_at(rdev, dev_sector, sectors,
+				   r10_bio_is_new(r10_bio),
+				   &first_bad, &bad_sectors)) {
 			if (best_dist < MaxSector)
 				/* Already have a better slot */
 				continue;
@@ -1077,6 +1092,17 @@ static sector_t choose_data_offset(struct r10bio *r10_bio,
 		return rdev->new_data_offset;
 }
 
+/*
+ * Whether the data of an IO is at rdev->new_data_offset.  raid10_find_phys()
+ * recorded this when the IO was submitted.  It must not be calculated again
+ * from the reshape state when the IO completes, because the state can have
+ * changed in between.
+ */
+static int r10_bio_is_new(struct r10bio *r10_bio)
+{
+	return test_bit(R10BIO_NewDataOffset, &r10_bio->state);
+}
+
 static void raid10_unplug(struct blk_plug_cb *cb, bool from_schedule)
 {
 	struct raid1_plug_cb *plug = container_of(cb, struct raid1_plug_cb, cb);
@@ -1290,8 +1316,9 @@ static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			 */
 			if (test_bit(WriteErrorSeen, &rdev->flags) &&
 			    r10_bio->sectors &&
-			    rdev_has_badblock(rdev, dev_sector,
-					      r10_bio->sectors) < 0)
+			    rdev_has_badblock_at(rdev, dev_sector,
+						 r10_bio->sectors,
+						 r10_bio_is_new(r10_bio)) < 0)
 				/*
 				 * Mustn't write here until the bad
 				 * block is acknowledged
@@ -1412,8 +1439,9 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 			sector_t bad_sectors;
 			int is_bad;
 
-			is_bad = is_badblock(rdev, dev_sector, max_sectors,
-					     &first_bad, &bad_sectors);
+			is_bad = is_badblock_at(rdev, dev_sector, max_sectors,
+						r10_bio_is_new(r10_bio),
+						&first_bad, &bad_sectors);
 			if (is_bad && first_bad <= dev_sector) {
 				/* Cannot write here at all */
 				bad_sectors -= (dev_sector - first_bad);
@@ -2500,13 +2528,17 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 			 * it really is bad so there is no loss in not
 			 * recording it yet
 			 */
-			rdev_set_badblocks(rdev, addr, s, 0);
+			rdev_set_badblocks(rdev, addr, s,
+					   r10_bio_is_new(r10_bio));
 
 			if (rdev != conf->mirrors[dw].rdev) {
 				/* need bad block on destination too */
 				struct md_rdev *rdev2 = conf->mirrors[dw].rdev;
+				int is_new;
+
+				is_new = r10_bio_is_new(r10_bio);
 				addr = r10_bio->devs[1].addr + sect;
-				ok = rdev_set_badblocks(rdev2, addr, s, 0);
+				ok = rdev_set_badblocks(rdev2, addr, s, is_new);
 				if (!ok) {
 					/* just abort the recovery */
 					pr_notice("md/raid10:%s: recovery aborted due to read error\n",
@@ -2567,7 +2599,9 @@ static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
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
@@ -2578,7 +2612,7 @@ static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
 		rdev_record_write_error(rdev);
 	}
 	/* need to record an error - either for the block or the device */
-	rdev_set_badblocks(rdev, sector, sectors, 0);
+	rdev_set_badblocks(rdev, sector, sectors, is_new);
 	return 0;
 }
 
@@ -2627,9 +2661,10 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (rdev &&
 			    test_bit(In_sync, &rdev->flags) &&
 			    !test_bit(Faulty, &rdev->flags) &&
-			    rdev_has_badblock(rdev,
-					      r10_bio->devs[sl].addr + sect,
-					      s) == 0) {
+			    rdev_has_badblock_at(rdev,
+						 r10_bio->devs[sl].addr + sect,
+						 s,
+						 r10_bio_is_new(r10_bio)) == 0) {
 				atomic_inc(&rdev->nr_pending);
 				success = sync_page_io_at(rdev,
 							  r10_bio->devs[sl].addr +
@@ -2659,7 +2694,7 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 				    rdev,
 				    r10_bio->devs[slot].addr
 				    + sect,
-				    s, 0)) {
+				    s, r10_bio_is_new(r10_bio))) {
 				r10_bio->devs[slot].bio
 					= IO_BLOCKED;
 			}
@@ -2786,11 +2821,13 @@ static void narrow_write_error(struct r10bio *r10_bio, int i)
 		bio_trim(wbio, sector - bio->bi_iter.bi_sector, sectors);
 		wsector = r10_bio->devs[i].addr + (sector - r10_bio->sector);
 		wbio->bi_iter.bi_sector = wsector +
-				   choose_data_offset(r10_bio, rdev);
+				   (r10_bio_is_new(r10_bio) ?
+				    rdev->new_data_offset : rdev->data_offset);
 		wbio->bi_opf = REQ_OP_WRITE;
 
 		if (submit_bio_wait(wbio) &&
-		    !rdev_set_badblocks(rdev, wsector, sectors, 0)) {
+		    !rdev_set_badblocks(rdev, wsector, sectors,
+					r10_bio_is_new(r10_bio))) {
 			/*
 			 * Badblocks set failed, disk marked Faulty.
 			 * No further operations needed.
@@ -2898,7 +2935,8 @@ static void handle_write_completed(struct r10conf *conf, struct r10bio *r10_bio)
 				rdev_clear_badblocks(
 					rdev,
 					r10_bio->devs[m].addr,
-					r10_bio->sectors, 0);
+					r10_bio->sectors,
+					r10_bio_is_new(r10_bio));
 				rdev_dec_pending(rdev, conf->mddev);
 			} else if (bio != NULL && bio->bi_status) {
 				fail = true;
@@ -2911,7 +2949,8 @@ static void handle_write_completed(struct r10conf *conf, struct r10bio *r10_bio)
 				rdev_clear_badblocks(
 					rdev,
 					r10_bio->devs[m].addr,
-					r10_bio->sectors, 0);
+					r10_bio->sectors,
+					r10_bio_is_new(r10_bio));
 				rdev_dec_pending(rdev, conf->mddev);
 			}
 		}
diff --git a/drivers/md/raid10.h b/drivers/md/raid10.h
index b711626a5db7..347c9939f2ed 100644
--- a/drivers/md/raid10.h
+++ b/drivers/md/raid10.h
@@ -172,6 +172,10 @@ enum r10bio_state {
  * flag is set
  */
 	R10BIO_Previous,
+	/* The data of this IO is at rdev->new_data_offset, see
+	 * r10_bio_is_new()
+	 */
+	R10BIO_NewDataOffset,
 /* failfast devices did receive failfast requests. */
 	R10BIO_FailFast,
 	R10BIO_Discard,

