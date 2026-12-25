Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161951;
	b=YVFx/I5GLLXwp5FptL5jIIU8qYxrfPsrMilRUOEe+mLL44Vra7+9YcYglBBW0/5qsMEN
	 sant5gT2lwuJLBZ/nC8qMgFvlr5xIMgDD8WseeJ/yT8PK3yBAHrFtjhSJJYl4SEEVytNv
	 JIBrPlh7QKu6S1QpbUjYGf9O7/5DisbIY7YvFYmH2u/LvY9++Gr9gsOWSc01vJs4oBwLs
	 pacaiZREx19i5N0GNvgKrkJFLM32ZzqNXTr5WhSh6JMap/QwK36BuTVKXCGIE74prW2Jg
	 WwYqX+2DfsBHq1qyxYuqxEz8bbdRJ5Ueq+lXqy1V1bgnRbbF7/WEy74/r48i0sNoZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161951;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bc9oHtObXWoVDNMKRsJelA21Vny0sKS96AVGmYa7pEo=;
	b=ZLzAiIOlNJdhVawfS1c32yitPXBpJDpCv+Ywxxabmj4IxXGW9FesRRc81SEusT91m3ff
	 tMmf6DBH052kbWBeU0U/zkvg5smb4psGSwaYlfu5G0smZIDMrvdqUEgvsOAPKRuhkRGbh
	 4UKFzHRwaTKRh+asErK2NVLyO4bNDYxf0QGbXcbYcFAZnlsxcX2q9J1NpAxsC5XwaQor2
	 ECDmO8lzsA925wY4P9rM4ZQOZha7WYKGlqHFMq56mSA56LIG/195cf9NzhoGmt18OaGLu
	 oYz3JAS6vAYtugt5fdffrguScoKj0ElESxB2C0E5eVSwuDWIqLF0bTpozielWe0LbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oARygJfO;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70D82606A323;
	Fri, 25 Dec 2026 01:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D82606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oARygJfO
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 968F3C9358; Fri, 25 Dec 2026 10:25:49 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161949;
	bh=zH464MkZ6dxuWkdJDa/4SsuzwqS0X6VgCErm5v9HRks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oARygJfOwUzvIYJQf0viUNfP0+oH0jiAg3+igBBimMVLbosIWHaPkxcLi+NALOP6u
	 yKcTnO5O/XiN85SVqEdPlxW6LCLccTlKApxsmSVIXdalDT39UUDxCBavXO89ZaLDhz
	 Vw3tqzHjCmMrfO5Oz227blFV2eEI1/ob/CszaBgJs4T4CIBeZgDg0ZNa2q3IwdIEUe
	 KxE45hCixBEpiF1l+UCK9wSEOSUnYfIMpYDaNI1teBuE79LsK+x210csaoBLSBT5Ey
	 NsAsFGOb4o0SRlbGxwdHxV58/OTU4gUucDC2WdjvDYu37+Wbm16KaRTWko4mTFhqE9
	 Y8C4al12V0gyQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Amy Chiang <amychiang@qnap.com>,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 3/3] md/raid5: calculate readpos and safepos of a reshape exactly
Message-ID: <20261225-md-raid5-reshape-3@snowrabbit.org>
Date: Fri, 25 Dec 2026 10:24:10 +0900
In-Reply-To: <20261225-md-raid5-reshape-0@snowrabbit.org>
References: <20261225-md-raid5-reshape-0@snowrabbit.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

To see whether the superblocks have to be updated before it writes,
reshape_request() needs to know from which device address on the old
layout still has to be read.  reshape_progress is on a stripe boundary
of the new layout, but it can be in the middle of an old stripe, so a
whole chunk is taken off readpos and safepos to be on the safe side, or
added when the reshape goes backwards.

When the number of data disks stays the same, reshape_progress is on a
stripe boundary of both layouts and there is nothing to allow for.
raid5_run() accepts any change of the data offset by at least a chunk
in that case, and mdadm uses the same minimum.  But with less than two
chunks readpos never gets as far as writepos, and reshape_request()
takes this for a reshape that user space has a backup of.  It then
overwrites data that the superblocks still describe as the old layout,
and if the machine stops the array is wrong after the next assembly,
again without a message.

mdadm --grow --chunk=128 --data-offset=896K on an array that has 64K
chunks and its data at 1M is enough to see this.

Round to the old chunk that reshape_progress is in instead.  That is
where the reads begin, or end when going backwards, for any number of
disks and any chunk size.

When the offset changes by the minimum the superblocks are now written
for every chunk, because the room between the reads and the writes is
only one chunk.

Fixes: b5254dd5fdd9 ("md/raid5: allow for change in data_offset while managing a reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid5.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index cb18a63..04327df 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6455,6 +6455,26 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 
 static sector_t raid5_size(struct mddev *mddev, sector_t sectors, int raid_disks);
 
+/*
+ * Everything from 'pos' on (or up to 'pos' when reshaping backwards) still has
+ * to be read from the old layout.  Return the device address where that begins
+ * (or ends).  'pos' is on a stripe boundary of the new layout only, and the old
+ * stripe that it falls in is needed from its first sector to its last.
+ */
+static sector_t reshape_old_pos(struct r5conf *conf, sector_t pos)
+{
+	sector_t chunk_sectors = conf->prev_chunk_sectors;
+	int data_disks = conf->previous_raid_disks - conf->max_degraded;
+
+	if (conf->mddev->reshape_backwards) {
+		pos = DIV_ROUND_UP_SECTOR_T(pos, data_disks);
+		return round_up(pos, chunk_sectors);
+	}
+
+	sector_div(pos, data_disks);
+	return round_down(pos, chunk_sectors);
+}
+
 static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *skipped)
 {
 	/* reshaping is quite different to recovery/resync so it is
@@ -6470,8 +6490,6 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 	struct stripe_head *sh;
 	struct md_rdev *rdev;
 	sector_t first_sector, last_sector;
-	int raid_disks = conf->previous_raid_disks;
-	int data_disks = raid_disks - conf->max_degraded;
 	int new_data_disks = conf->raid_disks - conf->max_degraded;
 	int i;
 	int dd_idx;
@@ -6519,25 +6537,15 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 	 */
 	writepos = conf->reshape_progress;
 	sector_div(writepos, new_data_disks);
-	readpos = conf->reshape_progress;
-	sector_div(readpos, data_disks);
-	safepos = conf->reshape_safe;
-	sector_div(safepos, data_disks);
+	readpos = reshape_old_pos(conf, conf->reshape_progress);
+	safepos = reshape_old_pos(conf, conf->reshape_safe);
 	if (mddev->reshape_backwards) {
 		if (WARN_ON(writepos < reshape_sectors))
 			return MaxSector;
 
 		writepos -= reshape_sectors;
-		readpos += reshape_sectors;
-		safepos += reshape_sectors;
 	} else {
 		writepos += reshape_sectors;
-		/* readpos and safepos are worst-case calculations.
-		 * A negative number is overly pessimistic, and causes
-		 * obvious problems for unsigned storage.  So clip to 0.
-		 */
-		readpos -= min_t(sector_t, reshape_sectors, readpos);
-		safepos -= min_t(sector_t, reshape_sectors, safepos);
 	}
 
 	/* Having calculated the 'writepos' possibly use it
-- 
2.54.0 (Apple Git-157)
