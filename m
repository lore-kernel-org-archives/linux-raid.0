Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892846;
	b=0eLH9CBVuJDV0cBflDs9rXAC73TtL6vDlcKMRNDZSu1kcY2g6oPyDOfbnbwP2fytVIz/
	 cM3eqpjH87ThUmjHQwyhX332DWQ/T2uWYGkmNqmeO/n4DHUyYlbEaVT6c7sP97po11c/I
	 EIWxyAPof6keJooET9Mur41siTUO3zGrc37wMVRKeR+Nqhspnx8kLla2jEMu1caBCRCoO
	 uIIZliPhF8+bvbgSltJ3nI/f0MUAP2/vHt8FcyzCUNP2JD9CHkJOQllhD6iHp3wzYg5S0
	 ZvAdYzBInTBLeOlxRHMaqeYLL7FN0GG+Vg6U+uU5snyBv11gb9/rveQb0/F4M9rMBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hJXRLQFRAgd/BO1i9W/BNXANv+2ccKyBwdEWKlJ2jRE=;
	b=USehDmQ4t1URq/Zrq1x1azc5sBe7gW6K3FFq/+W9cQn8abMkbJmhUwmqI9kj8JtV9o0z
	 wWJB4r975H3irkCDqTcLdicd4JwZgG5f/7afmP+mvd6l6zJ11DA2MUJHHGjOHfdGRMFfx
	 IjPfp56iCRKM2zvr0JMNshHJAUf/Etzj26vtyxrXKor/iGhzAzZsb+45362rVJWvL2HuH
	 6/g3tKehfIQ/R9su1TMIYFIsm0wziA/uCVcXN37n0ZPjibXgSwabaE7PDSZI+FLDPaHqh
	 L2i4b8U0sQ9CNIcKTbKN28gqz4AU0X1X0ua1HVEqsyfmvQ/pQSoVeUBmOw+/cvKXekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ii/zIQPi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C0606A32E;
	Thu, 10 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ii/zIQPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1741F0092B;
	Thu, 10 Dec 2026 08:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892846;
	bh=hJXRLQFRAgd/BO1i9W/BNXANv+2ccKyBwdEWKlJ2jRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ii/zIQPiBlYaynYHTRgAt7f3xyryuUOVdgegH7RSE+DeuZ69BlVNXyr3TXAasR9ke
	 6zvwQDE1G6tD2hq0+k0QR6c5CxvsIRAwv4PbbGKf/wdOhHFyP31ewqWSic4o6MDFBT
	 wNVbHbYeG+4/PUp5nhL0s4uXwLfNWWZjf3L7TNXYdc/uN6pudumSTTdDOpbiF1KYa0
	 gmR1kWMOzHj0bI30LFbOF2PgEivX+ABu6B2ZndiHp2FUkbcrsl0wSbpIvYiyTLFnFj
	 ez3ykeokKsY77Jt49k3yuxE/Dgrk0mW3bXvnxOCS5G1AnFBhJF/NlO3LYFae18LEFK
	 YiEoBe1A+WV0Q==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: map RAID10 recovery offsets before skipping
Date: Thu, 10 Dec 2026 16:53:34 +0800
Message-ID: <20261210085356.413116-4-yukuai@kernel.org>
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

RAID10 recovery advances through sectors on the member devices, while
llbitmap is indexed by array sectors. Passing the recovery cursor
directly to llbitmap_skip_sync_blocks() can read an unrelated bit and
skip data that still needs to be rebuilt on a replacement member.

Add an optional bitmap_sync_sector() personality callback that updates
the device offset and data-copy cursor in place. RAID10 selects
rebuilding members and replacements from conf->mirrors and converts
each offset with raid10_find_virt(). RAID1 and RAID4/5/6 already supply
bitmap offsets, so llbitmap checks those directly when the callback is
absent.

Keep bitmap-state checks and skip-length decisions in llbitmap. Iterate
over mapped offsets and take the minimum skip across all recovery
targets, bounding multi-copy skips by the next RAID chunk because
consecutive device chunks need not map to consecutive array chunks.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 38 +++++++++++++++++++++++++++++---------
 drivers/md/md.h          |  4 +++-
 drivers/md/raid10.c      | 27 +++++++++++++++++++++++++++
 3 files changed, 59 insertions(+), 10 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 95514d621885..81e05ab92fd2 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1737,49 +1737,69 @@ static bool llbitmap_blocks_synced(struct mddev *mddev, sector_t offset)
 }
 
 static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
-	unsigned long p = offset >> llbitmap->chunkshift;
-	int blocks = llbitmap->chunksize - (offset & (llbitmap->chunksize - 1));
+	sector_t blocks = llbitmap->chunksize;
+	sector_t bitmap_offset;
+	unsigned long p;
 	enum llbitmap_state c;
+	int data_copy = 0;
 
 	if (offset == 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery))
 		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
 				       BitmapActionClearUnwritten);
 
-	if (p >= llbitmap->chunks)
-		return 0;
-	c = llbitmap_read(llbitmap, p);
-
 	/*
 	 * Reshape progress is tracked by array metadata rather than llbitmap.
 	 * Skipping reshape ranges from stale bitmap state can lose data after a
 	 * restart before the corresponding bits are checkpointed to disk.
 	 */
 	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
 		return 0;
 
+retry:
+	bitmap_offset = offset;
+	if (mddev->pers->bitmap_sync_sector &&
+	    !mddev->pers->bitmap_sync_sector(mddev, &bitmap_offset, &data_copy))
+		goto out;
+
+	p = bitmap_offset >> llbitmap->chunkshift;
+	if (p >= llbitmap->chunks)
+		return 0;
+	c = llbitmap_read(llbitmap, p);
+	blocks = min(blocks, llbitmap->chunksize -
+			    (bitmap_offset & (llbitmap->chunksize - 1)));
+
 	/* always skip unwritten blocks */
 	if (c == BitUnwritten)
-		return blocks;
+		goto skip;
 
 	/* Skip CleanUnwritten after recovery converted them back to Unwritten. */
 	if (c == BitCleanUnwritten)
-		return blocks;
+		goto skip;
 
 	/* For degraded array, don't skip */
 	if (mddev->degraded)
 		return 0;
 
 	/* For resync also skip clean/dirty blocks */
 	if ((c == BitClean || c == BitDirty) &&
 	    test_bit(MD_RECOVERY_SYNC, &mddev->recovery) &&
 	    !test_bit(MD_RECOVERY_REQUESTED, &mddev->recovery))
-		return blocks;
+		goto skip;
 
 	return 0;
+
+skip:
+	if (data_copy)
+		goto retry;
+out:
+	if (data_copy)
+		blocks = min(blocks, mddev->chunk_sectors -
+				    (offset & (mddev->chunk_sectors - 1)));
+	return blocks;
 }
 
 static bool llbitmap_start_sync(struct mddev *mddev, sector_t offset,
 				sector_t *blocks, bool degraded)
 {
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 487f276e8e0c..403496ab34b6 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -790,15 +790,17 @@ struct md_personality
 	 * array.
 	 */
 	void *(*takeover) (struct mddev *mddev);
 	/* Changes the consistency policy of an active array. */
 	int (*change_consistency_policy)(struct mddev *mddev, const char *buf);
-	/* convert io ranges from array to bitmap */
+	/* Convert I/O ranges from array sectors to bitmap sectors. */
 	void (*bitmap_sector)(struct mddev *mddev, sector_t *offset,
 			      unsigned long *sectors);
 	void (*bitmap_sector_map)(struct mddev *mddev, sector_t *offset,
 				  unsigned long *sectors, bool previous);
+	bool (*bitmap_sync_sector)(struct mddev *mddev, sector_t *offset,
+				   int *data_copy);
 	sector_t (*bitmap_sync_size)(struct mddev *mddev, bool previous);
 	sector_t (*bitmap_array_sectors)(struct mddev *mddev, bool previous);
 };
 
 struct md_sysfs_entry {
diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index ae2aaf88e5f0..8dadd85db00f 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -710,10 +710,36 @@ static sector_t raid10_find_virt(struct r10conf *conf, sector_t sector, int dev)
 	vchunk = chunk * geo->raid_disks + dev;
 	sector_div(vchunk, geo->near_copies);
 	return (vchunk << geo->chunk_shift) + offset;
 }
 
+static bool raid10_bitmap_sync_sector(struct mddev *mddev, sector_t *offset,
+				      int *data_copy)
+{
+	struct r10conf *conf = mddev->private;
+
+	if (!test_bit(MD_RECOVERY_RECOVER, &mddev->recovery)) {
+		*data_copy = 0;
+		return true;
+	}
+
+	while (*data_copy < conf->geo.raid_disks) {
+		int disk = (*data_copy)++;
+		struct md_rdev *rdev = conf->mirrors[disk].rdev;
+		struct md_rdev *replacement = conf->mirrors[disk].replacement;
+
+		if ((rdev && !test_bit(Faulty, &rdev->flags) &&
+		     !test_bit(In_sync, &rdev->flags)) ||
+		    (replacement && !test_bit(Faulty, &replacement->flags))) {
+			*offset = raid10_find_virt(conf, *offset, disk);
+			return true;
+		}
+	}
+
+	return false;
+}
+
 /*
  * This routine returns the disk from which the requested read should
  * be done. There is a per-array 'next expected sequential IO' sector
  * number - if this matches on the next IO then we use the last disk.
  * There is also a per-disk 'last know head position' sector that is
@@ -5079,10 +5105,11 @@ static struct md_personality raid10_personality =
 	.takeover	= raid10_takeover,
 	.check_reshape	= raid10_check_reshape,
 	.start_reshape	= raid10_start_reshape,
 	.finish_reshape	= raid10_finish_reshape,
 	.update_reshape_pos = raid10_update_reshape_pos,
+	.bitmap_sync_sector = raid10_bitmap_sync_sector,
 	.bitmap_sync_size = raid10_bitmap_sync_size,
 	.bitmap_array_sectors = raid10_bitmap_sync_size,
 };
 
 static int __init raid10_init(void)
-- 
2.51.0
