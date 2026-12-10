Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892873;
	b=ublN4uMnTzssYvFIknYO9RLCxQGocFmtCkiaoZozDT24UbeH1KTNYZXES7v0o6GY9fAH
	 qmXTUX/J91icbmt7PXSxZFHG11a9clLdNJCUPgTcLILMNu+RiSZTikl81iX1hSgFWI/c4
	 dpmDh0a5tnruaVEyafL4yf7dNen+rysRCRJSqsk/jy+Cjx5qdd+Ulfc6KZbUjhA+U2wZE
	 RSwkKmCJ57BNQSgiSsSGTYyGoX3VuDqy9+JzWLaYLBjSeVYDyzIYO8Mn2VoIEzV4mfegm
	 iBwL4pzpeVAlUipCngbYCdyA7MxpZ/TfFdLdP9XOwl0GrzEaRcv0sXRsGZ/RDdiwmrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KuQ7Is1CmNIDigJf4OlyBx6hSzGRbgudC25+FlUvuPs=;
	b=bNsPx2lHmGpP6H7sFWS0Kqkk1atUn/fO+Bceo08NsnViioIfS6net4lfqb+hx8ISn+uK
	 hW1gF4zqN0zjTd6uuA1pi9TNC11cgZ9bi74E67hyAAgsFaAr7J2YEH+qLnJ9+N02XWdsI
	 330vbLKwfSItwMXQ1fWtMHnKNrp0vGbWNJD85PJwLzR6mD2RcKcMyORU4wIixCKajLek0
	 4oAVHhe6BHYvc3RJqxkR9bwBooAeFgyLZOT1U8buVPoGTmw2s9iqN97got7/C//E3pe69
	 KX/5clknJrof2Ey6kWihyB5WJ/f0UGUNpJ8qINj/vsem/BPka94fUs6fUZBi9KIQOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbDI+uIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F0E606A33C;
	Thu, 10 Dec 2026 08:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbDI+uIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400001F00A07;
	Thu, 10 Dec 2026 08:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892872;
	bh=KuQ7Is1CmNIDigJf4OlyBx6hSzGRbgudC25+FlUvuPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbDI+uIxRp2hj2/WAIOASYoLFFV85wqUO5ISoADzL8T/WgmlA2cHIZQ4qbpAsrYBh
	 knJOs4MZ1rIkJ72xtFlLZeaVXyirFa1NJcdgjli/8b/S93hCTrB2g0FRS3O02yryEs
	 6B8E0sB8GYHcM9HXJpZ+3QBDBU9hrtbnXRK4qQJn8Vlu0FvoXQYEWT5ZNfPwav0lHq
	 4I9+WXHdSl0ChOfCIe5xEm7ljo4OAj3iGerqI2st1KeC6yoOs1OkAVH7bGw8kLyQbg
	 mgmNDO1O1XBATpGFkX8tpX7hxxn4P1McP9ybJTGcKoaXlngwYhEcW+kOxKucWCv0CZ
	 iGO9pTaJmYeyQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: add rdev_for_each_active() helper
Date: Thu, 10 Dec 2026 16:53:46 +0800
Message-ID: <20261210085356.413116-16-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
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

From: Yu Kuai <yukuai@fygo.io>

rdev_for_each() also visits spare and faulty devices. Callers that only
operate on active array members have to repeat the raid_disk and Faulty
checks in each loop.

Add rdev_for_each_active() to apply that predicate as part of the
iteration, and convert existing loops that use the same filter.

No functional change.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-cluster.c  | 27 ++++++++++++---------------
 drivers/md/md-llbitmap.c | 20 +++++---------------
 drivers/md/md.c          | 20 +++++++-------------
 drivers/md/md.h          |  6 ++++++
 drivers/md/raid10.c      |  7 ++-----
 drivers/md/raid5.c       |  4 +---
 6 files changed, 33 insertions(+), 51 deletions(-)

diff --git a/drivers/md/md-cluster.c b/drivers/md/md-cluster.c
index 24dac6f09da8..3570e32de0f0 100644
--- a/drivers/md/md-cluster.c
+++ b/drivers/md/md-cluster.c
@@ -467,15 +467,14 @@ static void process_suspend_info(struct mddev *mddev,
 		clear_bit(MD_CLUSTER_WAITING_FOR_SYNC, &cinfo->state);
 		md_wakeup_thread(mddev->thread);
 		return;
 	}
 
-	rdev_for_each(rdev, mddev)
-		if (rdev->raid_disk > -1 && !test_bit(Faulty, &rdev->flags)) {
-			sb = page_address(rdev->sb_page);
-			break;
-		}
+	rdev_for_each_active(rdev, mddev) {
+		sb = page_address(rdev->sb_page);
+		break;
+	}
 
 	/*
 	 * The bitmaps are not same for different nodes
 	 * if RESYNCING is happening in one node, then
 	 * the node which received the RESYNCING message
@@ -1108,15 +1107,14 @@ static int metadata_update_finish(struct mddev *mddev)
 
 	memset(&cmsg, 0, sizeof(cmsg));
 	cmsg.type = cpu_to_le32(METADATA_UPDATED);
 	/* Pick up a good active device number to send.
 	 */
-	rdev_for_each(rdev, mddev)
-		if (rdev->raid_disk > -1 && !test_bit(Faulty, &rdev->flags)) {
-			raid_slot = rdev->desc_nr;
-			break;
-		}
+	rdev_for_each_active(rdev, mddev) {
+		raid_slot = rdev->desc_nr;
+		break;
+	}
 	if (raid_slot >= 0) {
 		cmsg.raid_slot = cpu_to_le32(raid_slot);
 		ret = __sendmsg(cinfo, &cmsg);
 	} else
 		pr_warn("md-cluster: No good device id found to send\n");
@@ -1306,15 +1304,14 @@ static void update_size(struct mddev *mddev, sector_t old_dev_sectors)
 		return;
 	}
 
 	memset(&cmsg, 0, sizeof(cmsg));
 	cmsg.type = cpu_to_le32(METADATA_UPDATED);
-	rdev_for_each(rdev, mddev)
-		if (rdev->raid_disk >= 0 && !test_bit(Faulty, &rdev->flags)) {
-			raid_slot = rdev->desc_nr;
-			break;
-		}
+	rdev_for_each_active(rdev, mddev) {
+		raid_slot = rdev->desc_nr;
+		break;
+	}
 	if (raid_slot >= 0) {
 		cmsg.raid_slot = cpu_to_le32(raid_slot);
 		/*
 		 * We can only change capiticy after all the nodes can do it,
 		 * so need to wait after other nodes already received the msg
diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 5a6871046110..38525c479d76 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -770,15 +770,14 @@ static struct page *llbitmap_read_page(struct llbitmap *llbitmap, int idx)
 	if (!page)
 		return ERR_PTR(-ENOMEM);
 	if (idx >= llbitmap_used_pages(llbitmap, llbitmap->chunks))
 		return page;
 
-	rdev_for_each(rdev, mddev) {
+	rdev_for_each_active(rdev, mddev) {
 		sector_t sector;
 
-		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags) ||
-		    !test_bit(In_sync, &rdev->flags))
+		if (!test_bit(In_sync, &rdev->flags))
 			continue;
 
 		sector = mddev->bitmap_info.offset +
 			 (idx << PAGE_SECTORS_SHIFT);
 
@@ -805,17 +804,14 @@ static void llbitmap_write_page(struct llbitmap *llbitmap, int idx)
 
 		if (!test_and_clear_bit(block, pctl->dirty))
 			continue;
 		llbitmap_reset_seq(pctl, block);
 
-		rdev_for_each(rdev, mddev) {
+		rdev_for_each_active(rdev, mddev) {
 			sector_t sector;
 			sector_t bit_sector = llbitmap->io_size >> SECTOR_SHIFT;
 
-			if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
-				continue;
-
 			sector = mddev->bitmap_info.offset + rdev->sb_start +
 				 (idx << PAGE_SECTORS_SHIFT) +
 				 block * bit_sector;
 			md_write_metadata(mddev, rdev, sector,
 					  llbitmap->io_size, page,
@@ -983,14 +979,11 @@ static int llbitmap_alloc_pages(struct llbitmap *llbitmap)
 static bool llbitmap_all_disks_support_wzeroes_unmap(struct llbitmap *llbitmap)
 {
 	struct mddev *mddev = llbitmap->mddev;
 	struct md_rdev *rdev;
 
-	rdev_for_each(rdev, mddev) {
-		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
-			continue;
-
+	rdev_for_each_active(rdev, mddev) {
 		if (bdev_write_zeroes_unmap_sectors(rdev->bdev) == 0)
 			return false;
 	}
 
 	return true;
@@ -1006,14 +999,11 @@ static bool llbitmap_zero_all_disks(struct llbitmap *llbitmap)
 	struct mddev *mddev = llbitmap->mddev;
 	struct md_rdev *rdev;
 	sector_t dev_sectors = mddev->dev_sectors;
 	int ret;
 
-	rdev_for_each(rdev, mddev) {
-		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
-			continue;
-
+	rdev_for_each_active(rdev, mddev) {
 		ret = blkdev_issue_zeroout(rdev->bdev,
 					   rdev->data_offset,
 					   dev_sectors,
 					   GFP_KERNEL, 0);
 		if (ret) {
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 391929c75627..5b19b0c4cd5d 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -612,14 +612,11 @@ bool md_flush_request(struct mddev *mddev, struct bio *bio)
 	 * 'active_io' is already grabbed. Hence it's safe to get rdev directly
 	 * without rcu protection.
 	 */
 	WARN_ON(percpu_ref_is_zero(&mddev->active_io));
 
-	rdev_for_each(rdev, mddev) {
-		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
-			continue;
-
+	rdev_for_each_active(rdev, mddev) {
 		new = bio_alloc_bioset(rdev->bdev, 0,
 				       REQ_OP_WRITE | REQ_PREFLUSH, GFP_NOIO,
 				       &mddev->bio_set);
 		new->bi_private = bio;
 		new->bi_end_io = md_end_flush;
@@ -2820,15 +2817,14 @@ static bool does_sb_need_changing(struct mddev *mddev)
 	struct md_rdev *rdev = NULL, *iter;
 	struct mdp_superblock_1 *sb;
 	int role;
 
 	/* Find a good rdev */
-	rdev_for_each(iter, mddev)
-		if ((iter->raid_disk >= 0) && !test_bit(Faulty, &iter->flags)) {
-			rdev = iter;
-			break;
-		}
+	rdev_for_each_active(iter, mddev) {
+		rdev = iter;
+		break;
+	}
 
 	/* No good device found. */
 	if (!rdev)
 		return false;
 
@@ -8997,14 +8993,12 @@ static int status_resync(struct seq_file *seq, struct mddev *mddev)
 
 	if (resync == MD_RESYNC_NONE) {
 		if (test_bit(MD_RESYNCING_REMOTE, &mddev->recovery)) {
 			struct md_rdev *rdev;
 
-			rdev_for_each(rdev, mddev)
-				if (rdev->raid_disk >= 0 &&
-				    !test_bit(Faulty, &rdev->flags) &&
-				    rdev->recovery_offset != MaxSector &&
+			rdev_for_each_active(rdev, mddev)
+				if (rdev->recovery_offset != MaxSector &&
 				    rdev->recovery_offset) {
 					seq_printf(seq, "\trecover=REMOTE");
 					return 1;
 				}
 			if (mddev->reshape_position != MaxSector)
diff --git a/drivers/md/md.h b/drivers/md/md.h
index f006f51f0274..db7d336786fe 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -14,10 +14,11 @@
 #include <linux/kobject.h>
 #include <linux/list.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
 #include <linux/timer.h>
+#include <linux/util_macros.h>
 #include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/raid/md_u.h>
 #include <trace/events/block.h>
 
@@ -867,10 +868,15 @@ static inline void sysfs_unlink_rdev(struct mddev *mddev, struct md_rdev *rdev)
  * iterates through the 'same array disks' ringlist
  */
 #define rdev_for_each(rdev, mddev)				\
 	list_for_each_entry(rdev, &((mddev)->disks), same_set)
 
+#define rdev_for_each_active(rdev, mddev)			\
+	rdev_for_each(rdev, mddev)				\
+		for_each_if((rdev)->raid_disk >= 0 &&			\
+			    !test_bit(Faulty, &(rdev)->flags))
+
 #define rdev_for_each_safe(rdev, tmp, mddev)				\
 	list_for_each_entry_safe(rdev, tmp, &((mddev)->disks), same_set)
 
 #define rdev_for_each_rcu(rdev, mddev)				\
 	list_for_each_entry_rcu(rdev, &((mddev)->disks), same_set)
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8dadd85db00f..2dddac81db18 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4445,15 +4445,12 @@ static int raid10_start_reshape(struct mddev *mddev)
 				goto abort;
 			else
 				goto out;
 		}
 
-		rdev_for_each(rdev, mddev) {
-			if (rdev->raid_disk > -1 &&
-			    !test_bit(Faulty, &rdev->flags))
-				sb = page_address(rdev->sb_page);
-		}
+		rdev_for_each_active(rdev, mddev)
+			sb = page_address(rdev->sb_page);
 
 		/*
 		 * some node is already performing reshape, and no need to
 		 * call bitmap_ops->resize again since it should be called when
 		 * receiving BITMAP_RESIZE msg
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 946b6c5dd9be..241c2c75df91 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -1136,13 +1136,11 @@ static void defer_issue_bios(struct r5conf *conf, sector_t sector,
 
 static bool raid5_all_disks_support_wzeroes_unmap(struct mddev *mddev)
 {
 	struct md_rdev *rdev;
 
-	rdev_for_each(rdev, mddev) {
-		if (rdev->raid_disk < 0 || test_bit(Faulty, &rdev->flags))
-			continue;
+	rdev_for_each_active(rdev, mddev) {
 		if (!bdev_write_zeroes_unmap_sectors(rdev->bdev))
 			return false;
 	}
 
 	return true;
-- 
2.51.0
