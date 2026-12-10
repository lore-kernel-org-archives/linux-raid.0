Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892849;
	b=LuZ0af767LeINl9/pvrHk13BhzUe6dBUed6tAFDtA6xOAzm6A2WMYTJ77c6DXQxvzdXT
	 /aY6E935JdKJnsAANJS16HuI16c03sENuWx6lX7Xcwp6uaeDOkiIbvllsakgZu0VZSv1N
	 gEexpv4oYCuUTel+Bu6ku7O9LPwhLvByTduMf1pJpqH3F6DSUEhbXA5wdLVw41rF4oVNh
	 TH6tipQ1ZDqx4FHny8IPZ+QrYRbGpF7ppgGDdm7Ytzm38ska+izQZBDoZppe4Kqbs5FPx
	 mxLEkM6p3wJmhdFWN7yl/ed4lUtNEhfP6B2xkCNmJWBtcYVG+tNIJ7eyQrYRJPB8RtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tsjuTpZpeZI8p+le4Y2dmpUyki3biRoX7qQxTfiJLNk=;
	b=tfuWfzz6ap25SteHaoWDboTFXysI6yQIZ7V/qk/wuPBoB2/O2tELixhdyJP5NJZc8fiJ
	 yBJ2NcvIm2rieZhqizbWvnLjlA5aZr8Jzl2KgwiqgAJvvml3anGuetW1RqZ4nwE/QfsWn
	 Pvvo2z43QNiFtj3muPYmQ1NfDcb6Tvo8tijtoF3Dx94aZK119O0HDVm+Vgz/7LG9Jbn0u
	 S7bs2xs33Py0ukrGxBi5uHbislZ8bU2I0ATgS4Ra4UlT7w6ff1mla/uYTFPIwIF1SWG9G
	 Kh8hBHNl6P07fpAW+NSyfoRbDHfxLpF4gzugawoSh2P5Wk2C6bJFyey0fMb38YPVOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgsKNQkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F124E606A323;
	Thu, 10 Dec 2026 08:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgsKNQkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091A11F00A04;
	Thu, 10 Dec 2026 08:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892848;
	bh=tsjuTpZpeZI8p+le4Y2dmpUyki3biRoX7qQxTfiJLNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hgsKNQkb+9ZdsqWrioomt3aeuH5CoNgAeXa+e3ttQCbOrvMQiRy1A4jOdXH3LhNeh
	 XAo0QHQRNWBfq4r0FWU+WdnC/2nK6QLwjPfo4ZWLb8m7/JleV8bYk0ooEvmZomF30m
	 ntbigYbyf5SxTIpCFlVSZNQjuyOO+9gkTEJVA9Rr1zIf6j7EBM3k2lo9fhs8MVySdp
	 tHsocZvNGLYk1icADOCnywL3m/CYW9GY4dx5kZ1hfIYjInZfG8od06k80FtiaJKVQp
	 Ac+KV/H/dWhJjKXvLOatH4Fo5heQB7uJAk+B1+zhfJVg0Bw+cDiqWbMDUYpimQw5R7
	 KbXZ+aq1VatwQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid1: limit no-write-target skips to one llbitmap range
Date: Thu, 10 Dec 2026 16:53:35 +0800
Message-ID: <20261210085356.413116-5-yukuai@kernel.org>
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

A RAID1 array can have an in-sync read target without a write target,
for example when it is configured with one device. raid1_sync_request()
probes the bitmap at sector_nr, but the no-write-target path then returns
every sector up to max_sector. This advances md_do_sync() past bitmap
ranges that were never started.

With llbitmap, the probe starts one NeedSync chunk. Returning the full
remaining range jumps md_do_sync() to the end, where close_sync finds
more NeedSync chunks and schedules another resync. A one-device array
with 16,352 dirty chunks consequently starts and completes resync 16,352
times after crash recovery.

For llbitmap, use the sync_blocks extent established by the existing
bitmap probe as the no-I/O skip length instead of deriving it from
max_sector. Shorten the range only for an earlier bad-block boundary.
Keep the existing full remaining-range skip for legacy or disabled
bitmaps and arrays without a bitmap. This lets one md_do_sync()
invocation process every llbitmap chunk in a single pass.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/raid1.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 25b80ad52f00..7f3449238e18 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2762,12 +2762,13 @@ static sector_t raid1_sync_request(struct mddev *mddev, sector_t sector_nr,
 	    !test_bit(MD_RECOVERY_REQUESTED, &mddev->recovery) &&
 	    conf->fullsync == 0) {
 		*skipped = 1;
 		return max_sector - sector_nr;
 	}
-	/* before building a request, check if we can skip these blocks..
-	 * This call the bitmap_start_sync doesn't actually record anything
+	/*
+	 * Before building a request, check whether this bitmap range needs
+	 * synchronization. The bitmap implementation may update its state here.
 	 */
 	if (!md_bitmap_start_sync(mddev, sector_nr, &sync_blocks, true) &&
 	    !conf->fullsync && !test_bit(MD_RECOVERY_REQUESTED, &mddev->recovery)) {
 		/* We can skip this block, and probably several more */
 		*skipped = 1;
@@ -2911,20 +2912,28 @@ static sector_t raid1_sync_request(struct mddev *mddev, sector_t sector_nr,
 	if (test_bit(MD_RECOVERY_SYNC, &mddev->recovery) && read_targets > 0)
 		/* extra read targets are also write targets */
 		write_targets += read_targets-1;
 
 	if (write_targets == 0 || read_targets == 0) {
-		/* There is nowhere to write, so all non-sync
-		 * drives must be failed - so we are finished
+		sector_t blocks = max_sector - sector_nr;
+
+		/*
+		 * There is no valid read/write target pair, either because
+		 * non-sync drives failed or the array has only one data disk.
+		 * No I/O is needed.
 		 */
-		sector_t rv;
-		if (min_bad > 0)
-			max_sector = sector_nr + min_bad;
-		rv = max_sector - sector_nr;
+		if (md_bitmap_enabled(mddev, false) &&
+		    mddev->bitmap_id == ID_LLBITMAP) {
+			blocks = sync_blocks;
+			if (min_bad > 0 && min_bad < blocks)
+				blocks = min_bad;
+		} else if (min_bad > 0) {
+			blocks = min_bad;
+		}
 		*skipped = 1;
 		put_buf(r1_bio);
-		return rv;
+		return blocks;
 	}
 
 	if (max_sector > mddev->resync_max)
 		max_sector = mddev->resync_max; /* Don't do IO beyond here */
 	if (max_sector > sector_nr + good_sectors)
-- 
2.51.0
