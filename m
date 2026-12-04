Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406390;
	b=AhfxaW4rWAtOVqdA+BCKU2/r4xDijQLecrq3m1Fd/P9Xgbio/OU4IHLkXT7jw1XjdKhY
	 DIG8x+KjMgp49QsbwnPm9FOFw4bsalA3sYoMT2kKYIMuVyog6dAJBoIDpXNuQcq/mpetl
	 BoE3x2ikA7DgAOswpqgEVoLp+kTzXp0RC3Hohli0DvebjdODD/bwlpLzWelrUPHH/jcpW
	 SC2ABP0Vx1A2472HqZR/rhGi5CZbmhsvcUE2t+8RTfrb7u29UYnH9C+6ZWIWFvOt5aOLs
	 /h95kgvC2ZHrEnGAYsmnZeGjgfRbBhG9f2Uok63b9NtE1i3OaNCGiCvSytJUdgZ4wlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406390;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DGm5VVQ4c+Dd6fQv/CNECPDzzCBEOxDKO76qh/SYGo4=;
	b=n7Yig8lZBl3cvks4izKzY3cEtcD7zdmCKlWVx3LAMxYs81o7CMvVp5bMKfg9KurKsg91
	 bCfyQjCccx07nOz1VNXU8gWFHNmXrVoSvKUaS4Wwg8AM6hbJI9Iimk3xPKrPATjMNBJYA
	 jnsoFl+woBLNvKjaVuULPS0ZsQnORlPBPRBhUokWSyG4o8ca3VOYeaI7Wxjb3r8KU+UBS
	 E7IEO6z13ghq68dodsQZKcHFfgmKRZTh4+pdhGHZEcYsvjqNl9u/c9TUOyjHTi9Yy8963
	 F0sK7Hh4f0iAvOr9HjEx424/ZSdL6prwSbsTbAHEipYIUf7+cV+fwN+HomyzEdSqKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=PQkJwlXa;
	arc=none smtp.remote-ip=64.215.233.21
Received: from mxout6.mail.janestreet.com (mxout6.mail.janestreet.com [64.215.233.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E67606A32C
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 17:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E67606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=PQkJwlXa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796406382;
  bh=DGm5VVQ4c+Dd6fQv/CNECPDzzCBEOxDKO76qh/SYGo4=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=PQkJwlXaj1kj+Q5+1kI6Yqovb+A+zWX4fcA8fwrJTmQtf9IRvvyXPCgDnn7s3Y4uS
  qWnqswXhyiNzCeHwujoe7cju4RdtIMhtqKjrUMJj1jUKJUR0mbJagumUlSC2tq3Zny
  X1Cf3MBwnNB0mESTpfk7n7qvqHITSXA1x6ZtycDLhgvK3pZIboJsRPTf5Mnj+dm6y1
  V+eOAfC2efjTrRsOZO2uE0/YjMGHuHUNXB6d3hxBh8XoFwACR/hOArIyzX/TeX+nq7
  mFSHbGYrXrdqSm/E7FBhqqBw4jwq6182CHL4FAsa9Bd5jDoRMNIqY6gUBkB1BL9BUB
  7tkw8RdRVszuQ==
From: Eric Hagberg <ehagberg@janestreet.com>
To: Song Liu <song@kernel.org>,
 	Yu Kuai <yukuai@fygo.io>
Cc: Jason Chu <jaschu@janestreet.com>,
 	Li Nan <magiclinan@didiglobal.com>,
 	Xiao Ni <xiao@kernel.org>,
 	linux-raid@vger.kernel.org,
 	linux-kernel@vger.kernel.org,
 	Eric Hagberg <ehagberg@janestreet.com>
Subject: [PATCH RESEND 3/3] md/raid10: keep look-ahead bitmap chunks when resync is interrupted
Date: Fri,  4 Dec 2026 12:46:20 -0500
Message-ID: <20261204174621.3475573-4-ehagberg@janestreet.com>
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

bitmap_start_sync() always covers at least one page worth of sectors from
the offset it is given. If fewer sectors than that remain in the bitmap
chunk that holds the offset, it also moves the next chunk from NEEDED to
RESYNC. Call this the look-ahead.

A resync reaches such an offset when a bad block has shortened an earlier
window, so that the cursor is no longer page aligned. From reading the
code, it also does so whenever the bitmap chunk is smaller than a page.

If the resync is interrupted while the cursor is still inside the first
chunk, the final call to raid10_sync_request() ends the chunk at
curr_resync only. bitmap_close_sync() then clears RESYNC on the
look-ahead chunk without setting NEEDED. The restarted resync skips that
chunk as clean, and copies that differ inside it are not made equal.

Reproduced in a KVM guest with the "resync-abort" test of the script in
the cover letter: 2 members, near=2, 4KiB chunks, 1MiB bitmap chunks,
bitmap chunks 0 and 1 dirty, one bad block on member 0 five sectors
before the end of bitmap chunk 0, and the two copies of one sector in
bitmap chunk 1 different. The test holds the I/O of one member to stop
the resync with its cursor between the bad block and the end of bitmap
chunk 0, then restarts the resync and lets it finish:

  v7.4-rc5 with the two previous patches:
    verdict=FAIL stopped_at=2044 copies_of_sector_3048=differ
    mismatch_cnt=128
  with this patch:
    verdict=PASS stopped_at=2044 copies_of_sector_3048=equal
    mismatch_cnt=0

On an aborted resync with the classic bitmap, re-arm the in-progress
chunks from the one that holds curr_resync to the end, then call
close_sync() as before. md has waited for all resync I/O before the
final call, so the chunks below curr_resync are complete and can be
closed. A resync that is interrupted and restarted again and again
therefore still makes progress.

curr_resync can hold one of the MD_RESYNC_* markers instead of a sector
when the resync is interrupted before its first step. Walk from sector 0
in that case.

The cost is a second walk over the bitmap counters when a resync is
aborted.

Fixes: 1187cf0a3c8b ("md: Allow write-intent bitmaps to have chunksize < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Jason Chu <jaschu@janestreet.com>
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
---
 drivers/md/raid10.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index e42abe7..2de4ec1 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -3090,6 +3090,12 @@ static bool raid10_classic_bitmap(struct mddev *mddev)
  * member for the far layout.  An aborted recovery therefore re-arms every
  * in-progress chunk (@start == 0).  A chunk whose copies are all done may
  * stay dirty and be copied again, but an unfinished copy is not skipped.
+ *
+ * Resync looks ahead: bitmap start_sync puts at least a page worth of
+ * sectors from the cursor in progress, which can include the chunk after
+ * the one that holds the cursor.  An aborted resync re-arms the chunks from
+ * the one that holds the cursor onward.  The caller then closes the chunks
+ * behind it, whose I/O has completed, so that progress is kept.
  */
 static void raid10_abort_sync_bitmap(struct mddev *mddev, sector_t start)
 {
@@ -3236,6 +3242,19 @@ static sector_t raid10_sync_request(struct mddev *mddev, sector_t sector_nr,
 			 * still have copies outstanding.
 			 */
 			raid10_abort_sync_bitmap(mddev, 0);
+		} else if (aborted && raid10_classic_bitmap(mddev)) {
+			sector_t start = mddev->curr_resync;
+
+			/* An MD_RESYNC_* marker, or within the first sectors. */
+			if (start <= MD_RESYNC_ACTIVE)
+				start = 0;
+			/*
+			 * All resync I/O below curr_resync has completed.
+			 * Re-arm the look-ahead from there, then close the
+			 * chunks behind it as a completed sync would.
+			 */
+			raid10_abort_sync_bitmap(mddev, start);
+			mddev->bitmap_ops->close_sync(mddev);
 		} else if (md_bitmap_enabled(mddev, false)) {
 			mddev->bitmap_ops->close_sync(mddev);
 		}
-- 
2.43.7

