Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406389;
	b=EktY20ZX2S8n6GSEjISdPizpr9SsHjs1UkIWnSHU9M/Io3JWaZK6Nh0OACd/g/6zP9ND
	 SKrU/7aoB7gxuMD4mEtzAqisu523A2lQNT9uLvrhtQ5xFYZQY0s3riu6IwwQbfWAcSUw8
	 iazqi4jPfsVNOW34kD4ZgatPof6uI7xxIxDzJejeUp0EsVNqFPt327AO081AWY5D96INf
	 uTgyXKYZ5/jpg3+cf1twT0tzqJh0fuJLnbT6nsTj1PPptQzzs1e16d0mEtyiwAbBX7K80
	 zIOWAQuwsgrwXhWPkfJTJrqB/p/0L68UiavwmbXDzwmjg7dxhQGud1buJOq4ONPdYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406389;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B69bkE/1Atz0pLKQ84I83txw6WRkm1aR6nTQd9HZMns=;
	b=jvPXg7r+Q9guWHiucE47+XS/vI5OMlxyy6842aubVfYnuAviZNkS+rGVqJXx88FyITuh
	 Lghfp2Qe2ulunfqYQc9WdGRBCx89kmWUejopNUfr75C/Uq5JcWuWQXmXqcFvRrKlgyOq2
	 GoG5OgsD6d3gA2rTerdn9ozg9E/GpNE/Ze2XCvQLUYXO2XlHb8j8R6JhUiR2dSMRm9cDw
	 +9zG20C3HEwNGKqUSJWayvOOyVQqqD2bqgEs5/2TxsLETpYILjO/L+sUi24jOk1HgYiKA
	 llMVBw6cK5Wsztm/3AbMmkXen8j+ZAT3fstaif9Ynh3ymUuu2RFepzahx7FH3RNns2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=o1mksB3T;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282A0606A334
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 17:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=o1mksB3T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796406382;
  bh=B69bkE/1Atz0pLKQ84I83txw6WRkm1aR6nTQd9HZMns=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=o1mksB3TTUMMrfXPdC62ekZaQRHmn7Np63VlhlMfeS4p4aosypSVvQAZVnPER4Yat
  SNwzCA/nYNjlW8xTgQXGRtRdtA6kTMnXi9JlfLXrNY5ymuX5n1f9Xya7JPD/zZNaEK
  /hQNSiNC35wbKvoLP27iKGI06x/dFcv49Z90RcKOKP1AEJX6AhXbvKXyK22pfYl8sI
  mZjuH4c8kAs/25dw2iPfjneOtY1Hha5Wt4PPN32Jkm4Dw2i9vswXBZFwSnIm1h4gtl
  b2oZL+GsjFMvzsMZDovqaNzq5euQF8oxCR57YIevqqjwSVncXJj5pNQPiAnAYGlKpX
  PBus3eNLEpkYA==
From: Eric Hagberg <ehagberg@janestreet.com>
To: Song Liu <song@kernel.org>,
 	Yu Kuai <yukuai@fygo.io>
Cc: Jason Chu <jaschu@janestreet.com>,
 	Li Nan <magiclinan@didiglobal.com>,
 	Xiao Ni <xiao@kernel.org>,
 	linux-raid@vger.kernel.org,
 	linux-kernel@vger.kernel.org,
 	Eric Hagberg <ehagberg@janestreet.com>
Subject: [PATCH RESEND 2/3] md/raid10: re-arm in-progress bitmap chunks when recovery is interrupted
Date: Fri,  4 Dec 2026 12:46:19 -0500
Message-ID: <20261204174621.3475573-3-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204174621.3475573-1-ehagberg@janestreet.com>
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
  <20261204174621.3475573-1-ehagberg@janestreet.com>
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

From: Jason Chu <jaschu@janestreet.com>

Recovery walks member sectors, but the write-intent bitmap tracks array
sectors. When raid10_sync_request() finds work at a member sector it
calls md_bitmap_start_sync() for the array sector that maps to it. With
the classic bitmap this moves the bitmap chunk from NEEDED to RESYNC. The
same bitmap chunk can cover copies at member sectors that recovery has
not reached yet:

 - With the far layout, a bitmap chunk larger than the raid chunk covers
   array chunks whose copies on the recovering member are far apart: near
   the start of the member for one array chunk, and in the far section
   for the next.

 - With two members recovering together, a bitmap chunk is started when
   the cursor reaches the copy on one member. The copy of the same data
   on the other member can be at a later member sector.

When recovery is interrupted, the final call to raid10_sync_request()
ends only the chunks that curr_resync maps to, one per slot.
bitmap_close_sync() then clears RESYNC on all other chunks without
setting NEEDED, as if their work was done. md saves curr_resync as the
recovery offset. When recovery resumes from there, start_sync() reports
those chunks as clean, the remaining copies are skipped, and the member
is marked In_sync while it holds old data.

No device error is needed. Writing "frozen" to sync_action during a
bitmap based recovery, and then letting recovery continue, is enough.

Reproduced on v7.4-rc5 in a KVM guest with the script in the cover
letter. Both tests stop recovery with "frozen" while it is paused at
sync_max, and then let it finish:

  recovery-abort-far (3 members, far=2, one member re-added)
    before: verdict=FAIL stale_copies_on_readded_member=2/2
            mismatch_cnt=256
    after:  verdict=PASS stale_copies_on_readded_member=0/2
            mismatch_cnt=0

  recovery-abort-offset (3 members, offset=3, two members re-added)
    before: verdict=FAIL stale_copies=1/6 mismatch_cnt=64
    after:  verdict=PASS stale_copies=0/6 mismatch_cnt=0

On an aborted recovery with the classic bitmap, do not call close_sync().
Walk the bitmap and end every chunk as aborted, which turns RESYNC back
into NEEDED. A chunk whose copies were all finished before the
interruption stays dirty and is copied again later. That is extra work,
but no copy is skipped.

The walk steps by the span that end_sync() reports. A counter page that
is missing or hijacked reports the span of a whole page, and a hijacked
page has one counter for each half, so the walk also visits the last
sector of such a span.

llbitmap is left alone: llbitmap_end_sync() already aborts every syncing
chunk from the given offset to the end of the bitmap. llbitmap was not
tested.

Fixes: 6cce3b23f6f8 ("[PATCH] md: write intent bitmap support for raid10")
Cc: stable@vger.kernel.org
Signed-off-by: Jason Chu <jaschu@janestreet.com>
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
---
 drivers/md/raid10.c | 59 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 57 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 3ef0143..e42abe7 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -3071,6 +3071,51 @@ static void raid10_set_cluster_sync_high(struct r10conf *conf)
 	conf->cluster_sync_high = conf->cluster_sync_low + window_size;
 }
 
+/*
+ * llbitmap's end_sync already aborts every syncing chunk from the given
+ * offset to the end.  The classic bitmap ends one chunk per call.
+ */
+static bool raid10_classic_bitmap(struct mddev *mddev)
+{
+	return mddev->bitmap_id == ID_BITMAP && md_bitmap_enabled(mddev, false);
+}
+
+/*
+ * Re-arm the classic bitmap's in-progress chunks from @start to the end of
+ * the array, so that they are synced again.
+ *
+ * Recovery walks member sectors, but the bitmap tracks array sectors.  A
+ * chunk that was started for one copy can still cover copies that recovery
+ * has not reached: on another returning member, or further into the same
+ * member for the far layout.  An aborted recovery therefore re-arms every
+ * in-progress chunk (@start == 0).  A chunk whose copies are all done may
+ * stay dirty and be copied again, but an unfinished copy is not skipped.
+ */
+static void raid10_abort_sync_bitmap(struct mddev *mddev, sector_t start)
+{
+	/* The bitmap chunk size is a power of two. */
+	sector_t chunk_sectors = mddev->bitmap_info.chunksize >> SECTOR_SHIFT;
+	sector_t limit = mddev->resync_max_sectors;
+	sector_t sector = round_down(start, chunk_sectors);
+
+	while (sector < limit) {
+		sector_t blocks;
+
+		mddev->bitmap_ops->end_sync(mddev, sector, &blocks);
+		blocks = min(blocks, limit - sector);
+		sector += blocks;
+		/*
+		 * Missing and hijacked counter pages report a whole page
+		 * span.  A hijacked page has two counters, one for each
+		 * half.  Visit the last sector of the span as well, in
+		 * case it uses the other counter.
+		 */
+		if (blocks > chunk_sectors)
+			mddev->bitmap_ops->end_sync(mddev, sector - 1, &blocks);
+		cond_resched();
+	}
+}
+
 /*
  * perform a "sync" on one "block"
  *
@@ -3136,6 +3181,8 @@ static sector_t raid10_sync_request(struct mddev *mddev, sector_t sector_nr,
 			return 0;
 
 	if (sector_nr >= max_sector) {
+		bool aborted = mddev->curr_resync < max_sector;
+
 		conf->cluster_sync_low = 0;
 		conf->cluster_sync_high = 0;
 
@@ -3154,7 +3201,7 @@ static sector_t raid10_sync_request(struct mddev *mddev, sector_t sector_nr,
 			return 0;
 		}
 
-		if (mddev->curr_resync < max_sector) { /* aborted */
+		if (aborted) {
 			if (test_bit(MD_RECOVERY_SYNC, &mddev->recovery))
 				md_bitmap_end_sync(mddev, mddev->curr_resync,
 						   &sync_blocks);
@@ -3182,8 +3229,16 @@ static sector_t raid10_sync_request(struct mddev *mddev, sector_t sector_nr,
 			}
 			conf->fullsync = 0;
 		}
-		if (md_bitmap_enabled(mddev, false))
+		if (aborted && raid10_classic_bitmap(mddev) &&
+		    !test_bit(MD_RECOVERY_SYNC, &mddev->recovery)) {
+			/*
+			 * close_sync would clear in-progress chunks that
+			 * still have copies outstanding.
+			 */
+			raid10_abort_sync_bitmap(mddev, 0);
+		} else if (md_bitmap_enabled(mddev, false)) {
 			mddev->bitmap_ops->close_sync(mddev);
+		}
 		close_sync(conf);
 		*skipped = 1;
 		return 0;
-- 
2.43.7

