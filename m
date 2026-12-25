Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206506;
	b=HbW06YYY9MNxzbO+3hLA7q2wEyRh5E0iWPXvl8qMLErNjDOyXcjqY6eNmWGiSsw14TyG
	 YGUvWJfI7Fi/gXZH0tomL8/i1AO0apFlIahSq5L4N/FwYK8gT8TZDfIIiL92HkfDOqozy
	 1HQTo8toHfsMh/mKjU8g9y0glsKjaPwffNB9q5gScukg4oZyOd62OmePuyKOgbgDHP3hq
	 I7wi9S5YxM5jG0IEb0TUhR/xhkrOYf+iKzNTfBucuJYsZl9txTqkuZoT9Tk/OGDFbNZzm
	 FBkHQKMZAQ9JeWAwrtQQaYgw/mu7Bdm2w6DFoEPaHApu/v4TTRRV8xWbuIs9W/ZdfbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206506;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QtjqGMful2WskvKzBDw322oMV0g3vBxevv+NWsGX9wI=;
	b=CxneFyP29vTRBvKG8E775/bb1qO7YDKwzggUV2xdxqw4glm7UNtRBh8HRy+z1SV/oBFG
	 ujTUem4nhod6NwDT8/tzfjMf9xWgxIMyGShU3wi3vKdZzGNPTrsZ337z5HEr8wbcHBjSs
	 gsB5Npu+oAbqVsq59WbZisNufX46Xt6Ow/DMo4jUjZjq+YKwt4ZsXKCXx+rXGvik7IBfb
	 OpKgdBO+mKkCN3X18IiZoPlhJoe9c+GooyhKMNjlpNSNQv+quVWd50aEU1swl5hmrTLoH
	 1GNLL0IdipMFtG3OXxE1bulqHfxr/VTJ85Ilkwo8O3LNTZ/1RmSZ1vC8cyXOJdHz5MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="C1FmX6A/";
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5944606A320
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 13:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5944606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=C1FmX6A/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798206503; x=1798465703;
	bh=QtjqGMful2WskvKzBDw322oMV0g3vBxevv+NWsGX9wI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=C1FmX6A/zlk0i6IBWcug31K12WV7tRsMwhawStKqKIxK8vIoXC5ScYtEjEL31PbXw
	 v6gtxPGp5Iv4BzqNNKartt+qlbZc5c9JPC48u5eY8AHyZ9JTWAkOxu8ay2FQh+HpJG
	 BnPFcXZEP5mpkon4xS87uhifiauukoHO9hm2OrjUeyJoRlARqNYJZQLWFNwDBHq46m
	 lDraVaf5fosj2gsTtzFdvyyGtY6o7MgfK7nTb/SIeq7blVBgBWvMtvp1AhV5HdsBCe
	 wzuN6C5trb96GAH90QHNkkpqGjOOg/B9UDUwSozbohbM7H5N5NSCikcJ8HaDwbJ9az
	 osMaKAeSAQcAQ==
X-Pm-Submission-Id: 4jwnBD714dz1DFHS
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
Subject: [PATCH 2/3] md/md-bitmap: copy recently written chunks to a re-added member
Date: Fri, 25 Dec 2026 13:48:10 +0000
Message-ID: <20261225134811.333219-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225134811.333219-1-mc@raidlab.org>
References: <20261225134811.333219-1-mc@raidlab.org>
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
has already removed their NEEDED mark.

A new bitmap starts with all counters set. On a degraded array, these
are still cleared until the first recovery has ended.

The daemon now keeps running every 5 seconds while the array is degraded
and there are counters to keep.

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

 drivers/md/md-bitmap.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4eb56bf7ef85..6a06206f88e5 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -168,6 +168,8 @@ struct bitmap {
 
 	__u64	events_cleared;
 	int need_sync;
+	/* all counters were set by bitmap_load(), not by writes */
+	bool fresh;
 
 	struct bitmap_storage {
 		/* backing disk file */
@@ -1499,6 +1501,17 @@ static void mddev_set_timeout(struct mddev *mddev, unsigned long timeout,
 	rcu_read_unlock();
 }
 
+/*
+ * A chunk that was written or copied shortly before a member failed is still
+ * counted, but not NEEDED. The member may have lost the data with its write
+ * cache, so a degraded array keeps the counters, and a recovery copies the
+ * chunks. The counters of a fresh bitmap are all set and are cleared as usual.
+ */
+static bool bitmap_keep_recent(struct bitmap *bitmap)
+{
+	return bitmap->mddev->degraded && !bitmap->fresh;
+}
+
 /*
  * bitmap daemon -- periodically wakes up to clean bits and flush pages
  *			out to disk
@@ -1582,7 +1595,8 @@ static void bitmap_daemon_work(struct mddev *mddev)
 			j |= PAGE_COUNTER_MASK;
 			continue;
 		}
-		if (*bmc == 1 && !bitmap->need_sync) {
+		if (*bmc == 1 && !bitmap->need_sync &&
+		    !bitmap_keep_recent(bitmap)) {
 			/* We can clear the bit */
 			*bmc = 0;
 			md_bitmap_count_page(counts, block, -1);
@@ -1795,9 +1809,17 @@ static bool __bitmap_start_sync(struct bitmap *bitmap, sector_t offset,
 		/* locked */
 		if (RESYNC(*bmc)) {
 			rv = true;
-		} else if (NEEDED(*bmc)) {
+		} else if (NEEDED(*bmc) ||
+			   (*bmc && bitmap_keep_recent(bitmap))) {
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
@@ -1882,6 +1904,7 @@ static void bitmap_close_sync(struct mddev *mddev)
 		__bitmap_end_sync(bitmap, sector, &blocks, false);
 		sector += blocks;
 	}
+	bitmap->fresh = false;
 }
 
 static void bitmap_cond_end_sync(struct mddev *mddev, sector_t sector,
@@ -2241,11 +2264,13 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	if (mddev->degraded == 0 ||
+	    bitmap->events_cleared == mddev->events) {
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;
+		bitmap->fresh = mddev->degraded;
+	}
 
 	mutex_lock(&mddev->bitmap_info.mutex);
 	err = md_bitmap_init_from_disk(bitmap, start);
-- 
2.53.0

