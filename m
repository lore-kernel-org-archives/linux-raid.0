Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431107;
	b=FtrLX2SR3Aok/10SoRQzXBoHiHVYzMvrJHTMqOnrluzIzG1+f0zJ1IkEIfsoImv/6SVR
	 HfLkX34Eol6M3teWmAcR76jVxUWJQc/XTBUOfQQIXOIYl6ZJ3L7Msa0COxGELmnWzblrS
	 njJj+xCg93ko9xrqCGsHGHUT2FKR3f13BbfV/lC4Kkr61/35ulb7rTI560NP5CjPR04GP
	 TMJM4s1LM9WCqS9iN8GCEvja700gmXm1MGt4CTDPnoIHrHgC5X6zBCIV/2bxqVOdEdpUk
	 Zs/k4WWOHI9PjU1FFsiGy7vJEdYgtb7xwbXowXQ0zWJWTQhatzCoAIzWmkwXnCVAZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431107;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YnmWl3ZmR6AnbXdFxkreQYet3Llh0MFFoOVymplu04o=;
	b=NQEVsr93nsXzpsnOz+YjsSpAfyxe/Sxw3o0vKXYxDmdpHjYZ1AgQqpIUGZ7k93zxyMkT
	 b55eCzZ0lzY1tYKphWWmICofJcfSIRRxIWhiXZzbHnlagBGPu0p/6EM1JMeYeyGfpyrei
	 pZgLAa6F+f9Rooq5v4JsOUJsBeZvxc6qVP4d5Xtvh5LDqwy6fZyFjjAd5wb65DeFQRW4e
	 fcBsB8TRRzoDONIXV93H46jZ60h7UF8fSct/KAFoU4YsXvDy7xc7wM9cVAaQaI3Igo0JL
	 WM9oQrrkUFVBdHO5MNzyZWFizgRsnEJKw4YLAEdKQzsbtwPb7Df+qMLAueDxcokLuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=a07mnp1o;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3E1606A682
	for <linux-raid@vger.kernel.org>; Mon, 28 Dec 2026 04:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3E1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=a07mnp1o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798431103; x=1798690303;
	bh=YnmWl3ZmR6AnbXdFxkreQYet3Llh0MFFoOVymplu04o=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=a07mnp1on4l9uWILQegxCWf8a/xtewrF391FSE8LHXxORIaOi4K3JO37GXriygoOR
	 NFF6fFgumEtsPfU4OAztSYV5XrE5vbD/fep46AKN60XV9KIxQKBt876ELwH3djcWiP
	 5hfYCKLTUfh6b/YUtKH3Dfy6XxJb6a9fKcCW0y0DA7FtbW1mPZm4EjP73k687GXRve
	 anNDxvm3uN3FA90vM039wdFrxr4uTCI4rK4tc7XBbXlvB7HGAHEhDVQOjOgjMde2m4
	 wCYyHWx8onLMqM22EC2DGpJU9BsCUezXmUBEkFvkHPBsRkpvyg0N48oWmcuxGfTb8X
	 lOpXU5KUgnmdw==
X-Pm-Submission-Id: 4jyNFS52dfz1DFF9
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: check for a reshape before a resync
Date: Mon, 28 Dec 2026 04:11:34 +0000
Message-ID: <20261228041134.2734962-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

If the machine crashes during a reshape while the array is written,
both resync_offset and reshape_position are set at the next start. md
continues the reshape, but md_get_active_sync_action() checks
resync_offset first and returns ACTION_RESYNC.

md_finish_sync() then marks the resync as complete, although only the
reshape has run. A stripe with a write in flight during the crash can
keep wrong parity. After a disk failure, reads from it return wrong
data.

->finish_reshape() is also not called. After a chunk size change, a
RAID5 superblock keeps the old chunk size, and reads return wrong data
after the next start. RAID10 starts the finished reshape again and hits
a BUG_ON() in reshape_request().

Check reshape_position first as in md_choose_sync_action() to make the
resync run after the reshape.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 6dd3aa08e83b ("md: factor out sync completion update into helper")
Fixes: 8ff59a72478d ("md: move finish_reshape to md_finish_sync()")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Reproducer for the chunk size change, in a VM. The last command finds a
difference without the patch:

  seq -w 1048576 > /tmp/data
  mdadm -CR /dev/md0 -l5 -n3 -c64 -z40M /dev/vd[abc]
  mdadm --wait /dev/md0
  dd if=/tmp/data of=/dev/md0 bs=1M oflag=direct
  echo 3000 > /sys/block/md0/md/sync_speed_max
  mdadm --grow /dev/md0 --chunk=128
  while :; do
    dd if=/dev/zero of=/dev/md0 bs=4k seek=20000 count=1 oflag=direct
  done 2> /dev/null &
  sleep 4; echo b > /proc/sysrq-trigger

  # after the reboot
  seq -w 1048576 > /tmp/data
  mdadm -A /dev/md0 /dev/vd[abc]
  mdadm --wait /dev/md0
  cmp -n 8388608 /tmp/data /dev/md0
  mdadm -S /dev/md0
  mdadm -A /dev/md0 /dev/vd[abc]
  cmp -n 8388608 /tmp/data /dev/md0

I used an LLM for help with this.

 drivers/md/md.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890fc1f4..8916e7e95af5 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5221,12 +5221,13 @@ static enum sync_action md_get_active_sync_action(struct mddev *mddev)
 	struct md_rdev *rdev;
 	bool is_recover = false;
 
-	if (mddev->resync_offset < MaxSector)
-		return ACTION_RESYNC;
-
+	/* the same order as in md_choose_sync_action() */
 	if (mddev->reshape_position != MaxSector)
 		return ACTION_RESHAPE;
 
+	if (mddev->resync_offset < MaxSector)
+		return ACTION_RESYNC;
+
 	rcu_read_lock();
 	rdev_for_each_rcu(rdev, mddev) {
 		if (rdev_needs_recovery(rdev, MaxSector)) {

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

