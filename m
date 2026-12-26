Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308320;
	b=ZGKnw8J163mK5L2nsDyvPYcM8INfIC4QTjbYXHQfiDAzWBPUVbUp3E6MsMEt4P5espWQ
	 ohQVK/hUWSxl4qv+LYRf9lGG1vD7hDvkku61HkPbRjB61WcLVtBC8+VgT33bDIO9/b0lw
	 iSRYxrS93IHnHDKlY8ME9TubB3/tLoD60R1E6h2BzMQoRy6wuznK4+bZKpw6l18pyvGpf
	 BkChV1ntCeWiazg21wEQLetp22uOH+ZSgUyle9fg6C+a6jQpACl57As74ntEMrv9cmrBP
	 HyRtw/tvpPNnT8cznabW4ux5PYTBomeaxsWQ8YNvN2mt7UJLVVWLi/TQRoeMja1I+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308320;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FN7KPJdCeH9LQf9TqyDTEoAmfzm2UczmIbj2vlF3k80=;
	b=TlHcGgWYqMmEZkRzCsM0L5J5bPS5X81xDxPcaMzrhdR/QDrNIDbcYoj2gvn3BXBVe1JI
	 fPQaV2swsdOD7/c+1o1+ONC2DaCRzdOBtag2rcktO8mWS+Sntv9SwnFcTuBjknBatsQ3D
	 mokyO8+wcd/mLlhMhZgc3dIVYmBf143sL999/cIYRvSgSiN8+eE8nsQRs9E5P6RrRU0ze
	 TjevCe4AhQhn80WBmzY3uWBLBKdQy6LfRb7iv+AxQJE8I3wbtsGGm75nsRmBYgtAkO5XP
	 037vPCQ3KSz3YQmRPtzQfWvnOqg4d5jwZWywL41MLrw1jaGUAhR5BzkqkMrhSAgxlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=mRgciPjr;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BC8606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=mRgciPjr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798308317; x=1798567517;
	bh=FN7KPJdCeH9LQf9TqyDTEoAmfzm2UczmIbj2vlF3k80=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mRgciPjrjAzmZsIBRRo1rrgFBkwW2QOY4o5K+0roNYo5q+MwjyeDIvH7GB/UTcZP1
	 uh4BmNfxyscLdiPZK6tYDD69mxN+dJySqmeJB+qFH1U/+xYHpMLrwjk+7nvv5AVi63
	 UkHEWzseqt45nrz2nE1M+0c/nzs/kKQGNaeETI5EoA/MkjTBIJBqNRoQdlwV3XGosa
	 EfzOQdSGI7aOmwsZtnW34dmtjWhaljjKNNEP/1edSb7ecDdxoF1UCFIOq65wpbNSqQ
	 nmDwoBpEpl8IE5ImGjXvn766DNKvzzNJ4UkVZj0374iBomsDqlof7ZjNzISs+69uGN
	 9BLjVxc57ANcA==
X-Pm-Submission-Id: 4jxVrC2gb0z2Sd44
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Goldwyn Rodrigues <rgoldwyn@suse.com>,
	NeilBrown <neil@brown.name>,
	Mykola Marzhan <mykola@meshstor.io>,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	Nigel Croxon <ncroxon@redhat.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH v2 2/3] md/md-bitmap: copy recently written chunks to a re-added member
Date: Sat, 26 Dec 2026 18:05:01 +0000
Message-ID: <20261226180502.1118456-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226180502.1118456-1-mc@raidlab.org>
References: <20261226180502.1118456-1-mc@raidlab.org>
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

A member that loses power also loses the writes in its volatile cache.
md has already completed these writes. When the member is re-added, only
the chunks marked NEEDED are copied, and these are the chunks that were
written while it was away. The lost writes are not copied, and the array
is reported as clean.

The bitmap still knows these chunks, because their counters stay above
zero for some seconds after the last write. Copy all chunks with such a
counter in a recovery, and don't clear the counters while the array is
degraded. This also covers the chunks of an interrupted recovery, which
has already removed their NEEDED mark, and an array that is started
degraded. A resize of the bitmap now keeps the counters, too.

The bitmap of a new array has all bits set, although nothing was
written. On a degraded array they would now stay. Clear them when the
bitmap is loaded, except where a resync is needed.

A bitmap that is added to a running array also has all bits set. A
degraded array keeps them, because any chunk can have been written
shortly before. A re-added member is then copied completely.

The daemon now keeps running every 5 seconds while the array is degraded
and there are counters to keep. With 1M chunks, a run took up to 50 ms
in a VM, with interrupts disabled.

Fixes: 41158c7eb223 ("[PATCH] md: optimise reconstruction when re-adding a recently failed drive.")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Reproducer, mismatch_cnt is 128 without the series and 0 with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 128 > $d/size; echo 1 > $d/memory_backed
    echo 32 > $d/cache_size; echo 1 > $d/power
  done
  mdadm -CR /dev/md0 -l1 -n2 --assume-clean -b internal \
    --bitmap-chunk=64K /dev/n0 /dev/n1
  sleep 15 # the bits of the new bitmap are cleared
  dd if=/dev/urandom of=/dev/md0 bs=4k count=1 oflag=direct
  echo 0 > n1/power # n1 loses its cache
  sync /dev/md0 # succeeds
  dd if=/dev/zero of=/dev/md0 bs=4k count=1 seek=9999 oflag=direct
  echo 1 > n1/power
  mdadm /dev/md0 --remove failed
  mdadm /dev/md0 --re-add /dev/n1
  mdadm --wait /dev/md0
  echo check > /sys/block/md0/md/sync_action
  mdadm --wait /dev/md0
  cat /sys/block/md0/md/mismatch_cnt

 drivers/md/md-bitmap.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4eb56bf7ef85..6c3b84a67677 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -1322,6 +1322,8 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 {
 	bool outofdate = test_bit(BITMAP_STALE, &bitmap->flags);
 	struct mddev *mddev = bitmap->mddev;
+	/* all bits of a new array's bitmap are set, written or not */
+	bool new = mddev->persistent && !mddev->events;
 	unsigned long chunks = bitmap->counts.chunks;
 	struct bitmap_storage *store = &bitmap->storage;
 	struct file *file = store->file;
@@ -1419,11 +1421,15 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 
 		if (was_set) {
 			/* if the disk bit is set, set the memory bit */
+			sector_t sec = (sector_t)i << bitmap->counts.chunkshift;
 			int needed = ((sector_t)(i+1) << bitmap->counts.chunkshift
 				      >= start);
-			md_bitmap_set_memory_bits(bitmap,
-						  (sector_t)i << bitmap->counts.chunkshift,
-						  needed);
+
+			if (new && !needed) {
+				md_bitmap_file_clear_bit(bitmap, sec);
+				continue;
+			}
+			md_bitmap_set_memory_bits(bitmap, sec, needed);
 			bit_cnt++;
 		}
 	}
@@ -1582,7 +1588,13 @@ static void bitmap_daemon_work(struct mddev *mddev)
 			j |= PAGE_COUNTER_MASK;
 			continue;
 		}
-		if (*bmc == 1 && !bitmap->need_sync) {
+		/*
+		 * A chunk that was written or copied shortly before a member
+		 * failed is still counted, but not NEEDED. The member may have
+		 * lost the data with its write cache, so a degraded array
+		 * keeps the counters, and a recovery copies the chunks.
+		 */
+		if (*bmc == 1 && !bitmap->need_sync && !mddev->degraded) {
 			/* We can clear the bit */
 			*bmc = 0;
 			md_bitmap_count_page(counts, block, -1);
@@ -1795,9 +1807,17 @@ static bool __bitmap_start_sync(struct bitmap *bitmap, sector_t offset,
 		/* locked */
 		if (RESYNC(*bmc)) {
 			rv = true;
-		} else if (NEEDED(*bmc)) {
+		} else if (NEEDED(*bmc) ||
+			   (*bmc && bitmap->mddev->degraded)) {
 			rv = true;
 			if (!degraded) { /* don't set/clear bits if degraded */
+				/*
+				 * With a flag set the counter must be at least
+				 * 2: bitmap_start_write() raises only a plain
+				 * 0 or 1 to 2.
+				 */
+				if (*bmc == 1)
+					*bmc = 2;
 				*bmc |= RESYNC_MASK;
 				*bmc &= ~NEEDED_MASK;
 			}
@@ -2515,7 +2535,7 @@ static int __bitmap_resize(struct bitmap *bitmap, sector_t blocks,
 		int set;
 
 		bmc_old = md_bitmap_get_counter(&old_counts, block, &old_blocks, 0);
-		set = bmc_old && NEEDED(*bmc_old);
+		set = bmc_old && *bmc_old;
 
 		if (set) {
 			bmc_new = md_bitmap_get_counter(&bitmap->counts, block, &new_blocks, 1);
@@ -2534,7 +2554,7 @@ static int __bitmap_resize(struct bitmap *bitmap, sector_t blocks,
 					md_bitmap_count_page(&bitmap->counts, block, 1);
 					md_bitmap_set_pending(&bitmap->counts, block);
 				}
-				*bmc_new |= NEEDED_MASK;
+				*bmc_new |= NEEDED(*bmc_old);
 			}
 			if (new_blocks < old_blocks)
 				old_blocks = new_blocks;
-- 
2.53.0

