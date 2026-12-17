Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490769;
	b=1URt6TEA8kkhUZZ1Y9XcztDDDV5PWb1rQV/r3h7Vz+xUWAf17KFjH1PzRwkRD7K867Ax
	 Y+McFME7GBujTqAi3KvM7N8Wtx5mKPBERySVKmjho8vK5Ky6BO1C3VfvQd1YUU5zF9Y1S
	 9YxEZSO0rICe1Es0mrsmSj9mYrsEDBKSD5ACh8pTyRioK/pnWxAvt7j3KwLetSOPDtODn
	 IBfxomVHwRx1iwVbFNDXSE9KRdQcAaG0puHagZzHuSt0d+0moomzKXa6GD57cGOBZsd80
	 M6ijK5mkU7iA4F3UVyLfZMPxXaMltA1EOdJizqLEd+ody199dMbO/rvRvTQS9dvGdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490769;
	h=DMARC-Filter:DKIM-Signature:Subject:Date:References:In-Reply-To:To:
	 From:Message-Id:Mime-Version:Content-Transfer-Encoding:Cc:X-Mailer:
	 X-Lms-Return-Path:X-Original-From:Content-Type;
	bh=XIU0EjMv1MqAW2VO2gBQj9tpp1sl6aLo0KHjrQWue5Y=;
	b=k1YzYiAq57VcjC2YFCsRtdQdMXvZ99alf1kWBXmCLSwTH2K4Zu/dMNJCq3eaECSKMqaQ
	 4eGOvmelNOkrJw6F4dcaZ+DVPIOqhaHgNDCIJE5IljovIxBjnNE2tC9jW51SqUqc1ehLs
	 7OB8/MYuRUPUYJBmkNRU1mblx3zaMqTyuHI79EYaMJTM++P9L75hv29kXBaD+CS81J22F
	 O+OSrwMVboBTnNdTnOjaqPKsY1qTFlHkuJxVJB2ym/+rwzQ4LQ4INQUBkL4NCbFXYuDl/
	 4nXZCQ9+3pQ+l5lLVkjn3sy1vUPmzuU2l3zAkMxBs6uNEm3e7GeBKFuz6ozHL73rlRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZrIvPG7Q;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5154F606A32D
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 06:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5154F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZrIvPG7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797490765; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XIU0EjMv1MqAW2VO2gBQj9tpp1sl6aLo0KHjrQWue5Y=;
 b=ZrIvPG7QX4a7NVjg/yfihNFRte719ElUWz0o8UsYni4mDNfVJ8pczJbhcovffgzkNN2qdU
 khVgAqJsl22VtLlWetEMI6kEiw5WG/J6+OYS82iVFTjyB/RGE8G2vh7gA6cjwj1ByjgS/M
 wwVWv6/UfhRkohv3RfBGkQVnARfLtw8Yx0uHQtJc2NGsis50EJeyaLtiDS94fdWrg0ZuSN
 pZizniGHKsIN1qbckAgbBjvE/lz6MusES4e5v2lPjfTx1AdRHippTP7s7nFayp7vToqM4F
 N4BC+GhLfWMguFVlwG2lAotRAu3DndeQyc8Vu48mZIC5DPKu580CTPoVwUpLaA==
Subject: [PATCH v2 3/3] md/raid0: support single- and cross-chunk I/O polling
Date: Thu, 17 Dec 2026 06:58:39 +0000
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
In-Reply-To: <20261217065839.3994629-1-changfengnan@bytedance.com>
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Jens Axboe" <axboe@kernel.dk>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Message-Id: <20261217065839.3994629-4-changfengnan@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, <linux-raid@vger.kernel.org>, 
	<linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: git-send-email 2.39.5
X-Lms-Return-Path: <lba+26b23884b+703c09+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8

Enable I/O polling on MD RAID0 for both single-chunk and cross-chunk
READ/WRITE bios using the MD core polled clone helpers added in the
previous patch:

- Advertise BLK_FEAT_POLL in raid0_set_limits() (automatically masked
  out by mddev_stack_rdev_limits() if any member disk does not support
  polling) and set raid0_personality.supports_poll = true.
- Factor out raid0_chunk_sectors_left() and raid0_map_piece() so the
  polled and IRQ submission paths share chunk-boundary calculation,
  zone/layout mapping, and broken-rdev handling.
- Implement raid0_make_polled_request(): non-NOWAIT cross-chunk bios
  reach raid0_make_request() unsplit via md_bio_skip_split() from the
  previous patch. Walk chunk pieces across the bio, check member-disk
  BLK_FEAT_POLL and max_sectors, and enforce at most one polled clone
  per member disk. Bios spanning two or more stripes (mapping two pieces
  onto the same member disk) fall back to the normal IRQ split path
  (losing polling so they retain blk_plug request merging without an
  arbitrary clone cap).
- Since cross-chunk REQ_NOWAIT bios are already rejected by
  bio_split_to_limits() in md_submit_bio(), the REQ_NOWAIT branch in
  raid0_make_polled_request() only handles clone allocation failure
  (returning BLK_STS_AGAIN); non-NOWAIT bios fall back to the normal IRQ
  split path.

Measured on a 2x Samsung PM1743 NVMe RAID0 (64 KiB chunk, XFS,
nvme.poll_queues=2, fio io_uring direct=1, hipri=1 vs hipri=0):
- 4k randread QD64/128: +40.7% / +52.9% IOPS (546K->768K / 546K->835K)
- 4k randwrite QD1/64:  +19.8% / +52.5% IOPS (mean 7.6->6.3 us at QD1)
- 8k cross-chunk randread QD64: +65.1% IOPS (316K->522K)
- 8k cross-chunk randwrite QD1/16/64: +26.4% / +73.9% / +80.9% IOPS
- 128k aligned (2-chunk) randwrite QD1: +7.1% IOPS (NVMe IRQs -> 0)
- 128k unaligned / 256k (>=2 stripes): falls back to IRQ, preserving
  member-disk blk_plug merging within noise of the IRQ baseline.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 drivers/md/raid0.c | 166 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 147 insertions(+), 19 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 453e8abda22ba..6f03e1e0b8ee4 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -10,6 +10,8 @@
 
 */
 
+#include <linux/bio-integrity.h>
+#include <linux/blk-crypto.h>
 #include <linux/blkdev.h>
 #include <linux/seq_file.h>
 #include <linux/module.h>
@@ -401,6 +403,7 @@ static int raid0_set_limits(struct mddev *mddev)
 	lim.chunk_sectors = mddev->chunk_sectors;
 	lim.features |= BLK_FEAT_ATOMIC_WRITES;
 	lim.features |= BLK_FEAT_PCI_P2PDMA;
+	lim.features |= BLK_FEAT_POLL;
 	err = mddev_stack_rdev_limits(mddev, &lim, MDDEV_STACK_INTEGRITY);
 	if (err)
 		return err;
@@ -561,17 +564,15 @@ static void raid0_handle_discard(struct mddev *mddev, struct bio *bio)
 	bio_endio(bio);
 }
 
-static void raid0_map_submit_bio(struct mddev *mddev, struct bio *bio)
+static struct md_rdev *raid0_map_piece(struct mddev *mddev, sector_t bio_sector,
+				       sector_t *mapped_sector)
 {
 	struct r0conf *conf = mddev->private;
 	struct strip_zone *zone;
 	struct md_rdev *tmp_dev;
-	sector_t bio_sector = bio->bi_iter.bi_sector;
 	sector_t sector = bio_sector;
 
-	md_account_bio(mddev, &bio);
-
-	zone = find_zone(mddev->private, &sector);
+	zone = find_zone(conf, &sector);
 	switch (conf->layout) {
 	case RAID0_ORIG_LAYOUT:
 		tmp_dev = map_sector(mddev, zone, bio_sector, &sector);
@@ -581,29 +582,150 @@ static void raid0_map_submit_bio(struct mddev *mddev, struct bio *bio)
 		break;
 	default:
 		WARN(1, "md/raid0:%s: Invalid layout\n", mdname(mddev));
-		bio_io_error(bio);
-		return;
+		return NULL;
 	}
 
 	if (unlikely(is_rdev_broken(tmp_dev))) {
-		bio_io_error(bio);
 		md_error(mddev, tmp_dev);
+		return NULL;
+	}
+
+	*mapped_sector = sector + zone->dev_start + tmp_dev->data_offset;
+	return tmp_dev;
+}
+
+static void raid0_map_submit_bio(struct mddev *mddev, struct bio *bio)
+{
+	struct md_rdev *tmp_dev;
+	sector_t bio_sector = bio->bi_iter.bi_sector;
+	sector_t mapped_sector;
+
+	md_account_bio(mddev, &bio);
+
+	tmp_dev = raid0_map_piece(mddev, bio_sector, &mapped_sector);
+	if (unlikely(!tmp_dev)) {
+		bio_io_error(bio);
 		return;
 	}
 
 	bio_set_dev(bio, tmp_dev->bdev);
-	bio->bi_iter.bi_sector = sector + zone->dev_start +
-		tmp_dev->data_offset;
+	bio->bi_iter.bi_sector = mapped_sector;
 	mddev_trace_remap(mddev, bio, bio_sector);
 	mddev_check_write_zeroes(mddev, bio);
 	submit_bio_noacct(bio);
 }
 
+static unsigned int raid0_chunk_sectors_left(struct mddev *mddev,
+					     sector_t sector)
+{
+	unsigned int chunk_sects = mddev->chunk_sectors;
+
+	return chunk_sects -
+		(likely(is_power_of_2(chunk_sects))
+		 ? (sector & (chunk_sects - 1))
+		 : sector_div(sector, chunk_sects));
+}
+
+static bool raid0_rdev_can_poll(struct block_device *bdev)
+{
+	return !!(READ_ONCE(bdev_get_queue(bdev)->limits.features) &
+		  BLK_FEAT_POLL);
+}
+
+static bool raid0_make_polled_request(struct mddev *mddev, struct bio *bio)
+{
+	unsigned int md_max = queue_max_sectors(mddev->gendisk->queue);
+	sector_t bio_sector = bio->bi_iter.bi_sector;
+	unsigned int remaining = bio_sectors(bio);
+	unsigned int offset = 0;
+	unsigned int nr_clones = 0;
+	struct bvec_iter iter = bio->bi_iter;
+	bool slow_trim = bio_integrity(bio) || bio_has_crypt_ctx(bio);
+	struct md_poll_io *head = NULL, *tail = NULL;
+
+	while (remaining) {
+		sector_t mapped_sector;
+		unsigned int chunk_left, piece_len, rdev_max;
+		struct md_rdev *tmp_dev;
+		struct md_poll_io *io;
+		struct bio *clone;
+
+		chunk_left = raid0_chunk_sectors_left(mddev, bio_sector);
+		piece_len = min(remaining, chunk_left);
+
+		tmp_dev = raid0_map_piece(mddev, bio_sector, &mapped_sector);
+		if (unlikely(!tmp_dev)) {
+			md_free_polled_clones(head);
+			bio_io_error(bio);
+			return true;
+		}
+
+		if (unlikely(!raid0_rdev_can_poll(tmp_dev->bdev)))
+			goto fallback_irq;
+
+		/* Re-check member max_sectors in case it was lowered via sysfs. */
+		rdev_max = queue_max_sectors(bdev_get_queue(tmp_dev->bdev));
+		if (unlikely((md_max && piece_len > md_max) ||
+			     (rdev_max && piece_len > rdev_max)))
+			goto fallback_irq;
+
+		/*
+		 * Allow at most one polled clone per member disk: bios that
+		 * wrap onto the same member disk benefit from blk_plug merging
+		 * on the normal IRQ split path.
+		 */
+		for (io = head; io; io = io->poll_next) {
+			if (unlikely(io->bio_clone.bi_bdev == tmp_dev->bdev))
+				goto fallback_irq;
+		}
+
+		io = md_alloc_polled_clone(mddev, tmp_dev->bdev, bio);
+		if (unlikely(!io)) {
+			if (bio->bi_opf & REQ_NOWAIT) {
+				md_free_polled_clones(head);
+				bio_wouldblock_error(bio);
+				return true;
+			}
+			goto fallback_irq;
+		}
+
+		clone = &io->bio_clone;
+		if (piece_len < bio_sectors(bio)) {
+			if (unlikely(slow_trim)) {
+				bio_trim(clone, offset, piece_len);
+			} else {
+				clone->bi_iter = iter;
+				clone->bi_iter.bi_size = piece_len << SECTOR_SHIFT;
+				bio_advance_iter(bio, &iter,
+						 piece_len << SECTOR_SHIFT);
+			}
+		}
+		clone->bi_iter.bi_sector = mapped_sector;
+		mddev_trace_remap(mddev, clone, bio_sector);
+
+		if (!head)
+			head = io;
+		else
+			tail->poll_next = io;
+		tail = io;
+		nr_clones++;
+
+		bio_sector += piece_len;
+		offset += piece_len;
+		remaining -= piece_len;
+	}
+
+	md_submit_polled_clones(mddev, bio, head, nr_clones);
+	return true;
+
+fallback_irq:
+	md_free_polled_clones(head);
+	return false;
+}
+
 static bool raid0_make_request(struct mddev *mddev, struct bio *bio)
 {
-	sector_t sector;
-	unsigned chunk_sects;
-	unsigned sectors;
+	unsigned int sectors;
 
 	if (unlikely(bio->bi_opf & REQ_PREFLUSH)
 	    && md_flush_request(mddev, bio))
@@ -614,13 +736,18 @@ static bool raid0_make_request(struct mddev *mddev, struct bio *bio)
 		return true;
 	}
 
-	sector = bio->bi_iter.bi_sector;
-	chunk_sects = mddev->chunk_sectors;
+	if (bio->bi_opf & REQ_POLLED) {
+		if (raid0_make_polled_request(mddev, bio))
+			return true;
 
-	sectors = chunk_sects -
-		(likely(is_power_of_2(chunk_sects))
-		 ? (sector & (chunk_sects-1))
-		 : sector_div(sector, chunk_sects));
+		bio_clear_polled(bio);
+		bio = bio_split_to_limits(bio);
+		if (!bio)
+			return true;
+		bio->bi_opf &= ~REQ_NOMERGE;
+	}
+
+	sectors = raid0_chunk_sectors_left(mddev, bio->bi_iter.bi_sector);
 
 	if (sectors < bio_sectors(bio)) {
 		bio = bio_submit_split_bioset(bio, sectors,
@@ -822,6 +949,7 @@ static struct md_personality raid0_personality=
 	},
 
 	.make_request	= raid0_make_request,
+	.supports_poll	= true,
 	.run		= raid0_run,
 	.free		= raid0_free,
 	.status		= raid0_status,
-- 
2.39.5
