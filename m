Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793677;
	b=j+OCVWZUDJLtoUG25DgBY1fzVjRqPmYgFQ/OqjGuf3UMfOmhL3Jvr5pe9v1huOFAkvov
	 zRz0H5b3lfxK8aY58sw+y3NeMcO2zpuj+0qb2eWydlcebnKd/bu+YbvcRv9FonAtW5qUj
	 zgh+kmyl/lvqMSCRXlbulJpU133nUNDaAMa32ue6WxefM5sRP5qVGkxL6pqEKhfobzkLM
	 N3GxuoQ02Oui/SlZYYiSq+FG3tdTA2ozN5b8k3ZJvN8kGeR79otKvjQ5248qK/NWZ+NsL
	 BPFEQ5EoZG92w5SpGhbWlhLrgtqTczOp57FpNPRiDIkJDP+mA5Xb0M/XtsXYNleIFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uySBKBmqiNOrZQ7TEF4TY0C+JoTpqJUanBkSmQeXtUo=;
	b=h/+hf9Fa3X3pNOHfW/XJLWGliNUGYiaequVRqnTB4rsk5/HakCwPIJECJXmsRdxbraw9
	 wO/IZN8vaIJMAHzT2zhqZdJDiwMYxhIuccQZ9VtgjNXqbh5F2M6RPfHBknB0xW0pEijJL
	 BcFy1lF4Tp+eIfByoIvYuysY4n/Q8SuARQ4eExw7MbIgJh2ZWeWxujQqkNaTpRyrwqglv
	 rgMFAQ/wyUE5tIdTIR9qukgTX1I48ANiu1OKNL5yCsU4fmmvKgHI+f1mAQSfAzgn4wzkr
	 b2VOgbPckgqDadgsyfOh9szBSOwcTipA94GBndo/gktkVtQDJ5UHLFQd2DEwpZMBvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UBfM//85";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76F3606A683
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 08:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfM//85
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso16470381eec.0
        for <linux-raid@vger.kernel.org>; Fri, 01 Jan 2027 00:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793676; x=1799398476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uySBKBmqiNOrZQ7TEF4TY0C+JoTpqJUanBkSmQeXtUo=;
        b=UBfM//85s8IdPsUC6ZmTERYPCfXW/sJ6l6+RaiR8OpiAy3teq708DnsAtD35Lf7PCh
         3jJiTAMjxa5iNGWivAWar8FqPzqiUAs769mJEg+irZ8BEEm0lmX8KhyKrIE0EtZY0FQQ
         QQ1RP/vww3XlP3okKx09NFXOoOHjSqTwao/6FJlUwXdFMrB6JC2N0aysWw8OiWo4rnNm
         hN8C3Ozv/GdNmJ5KhQ3B16taleDk//BajOEI7RNuOD0FmbWNqKF3ZYsESovEU5BLbHA7
         1mzR1pyi/01FPIgbMNHkOiUfoISJutA0wXFYex2WpquvZwCYnZr6XhumZwD4bu3/1Qcm
         8JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793676; x=1799398476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uySBKBmqiNOrZQ7TEF4TY0C+JoTpqJUanBkSmQeXtUo=;
        b=hH77Gc6O9dHHVBGkiXEu0s10TAxNvdb0a4HzhJKMwCy9dE0743jWCNpVfDo9atcr0z
         yghp1P6QEShAQB9oK+O+kNCDbJpv5zmYpvoht5N5MCnaCZ6/wmgGDQXnxWHTLLV01yd9
         GsTmKS5UAkXqG/vkFqNHSGLVPbgvGerM+C5W82Sc0b+OhPuNVKgeq/jt800RTM68J1To
         cfttw4KAW2EUEyC8yiRDQanXoPpVXlQcuRX5fPJzXnwaHESkr9eKt0yt+pdRwjuuGJAR
         CdpSMCSFFmYZ3iP/Z6SDlTFLjHM1lxXPhEv7Z/rAdnjuZIFd/qY5CO5FhUVLBdxFXAgY
         hFyA==
X-Forwarded-Encrypted: i=1; AL+hErHmGJXUBRiaoPNEtE92HFWUyOktMCU7RmvxxNpXP5g0/f8eHlxOZq/vxjDLZdClht8MVHMl6QiYqRXs@vger.kernel.org
X-Gm-Message-State: AB4q+uF9mRG8OSrgNI4zbRQMcMI75zQX9fahBxm/hbLFncF3ahhfCFae
	cvvXq3LAE3l/KLBU81GIfCp6urLh1margRC8zCWWm+SMMLd0MJupYX/P
X-Gm-Gg: AZFdTZeWzLLZnajY52CwrGTTrm72ptIu1fM4pYuRwfqP0tR/5p4vUrD8prSwPY8Wh1N
	CgEhTAMh/7iK0TQ9ZnvibtVXo/NxrWiHmPkMhYsNfxDerYqeIYYYwjA8TGdcluPvWd+pHDTNk84
	72Ed+6NuWX9BQS5pbtfJd6+ehZ6ZywSvsT1cK5il6vCiIeamKnzV1pEcNmUpXlX549fXA5p3D9p
	adsEJQBOS59GHfwZXm4yg/GJ0UJJyTsYsrT8hQJCGHTC4D37FzKzpBzpN18CHKVqGYH2bcLgeeR
	Z+vwQ4tyapYoxfeHVe3YobNBANGOpxF3C4WRe5ZW9WmtUlx7tx95yVIlIGFrIKJPpU/cZhDfgET
	94J2OyegyIDjeeaaAXnE4z6qA85r5Osm5/hrLAAultWJJoaegccKIdJ34RbP1xEAb3TbRyHVgW6
	G9pC4nvHXf8helmJUzgGz7hmaNnENNhahzNJ2Npd3sT5U0OgpPRK0EDi/CxjHlPNMteyMLTWlaC
	WrmWrgf+7iRlWD3hLBfWEnsrPSPi96pCAxe5edl9EHwJrWc8rRwmpzO7atFAbz9gb4FrpPsKgv7
	3YrM/92gNDjyKEgspPv1IQRArC+E6EertytS6K7vb2NPW9IKnwiq1kMIEWm8lHxZD40ZBiw=
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr45736263eec.21.1798793675831;
        Fri, 01 Jan 2027 00:54:35 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm94719591eec.12.2027.01.01.00.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:54:35 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	nixiao@fygo.io,
	linux-raid@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] md: move the bad block log when a v1.0 superblock moves
Date: Fri,  1 Jan 2027 08:54:20 +0000
Message-ID: <20270101085420.27847-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With v1.0 metadata the superblock is at the end of the device, and the bad
block log is at a fixed offset from it. When the devices get bigger and the
array is grown, super_1_rdev_size_change() writes the superblock at its new
location, but it doesn't write the bad block log there. md_update_sb()
doesn't do it either, because it only writes the log when the list of bad
blocks has changed.

The superblock still has MD_FEATURE_BAD_BLOCKS set, so the next assembly
reads the log from a place where it was never written. What happens then
depends on what that part of the device contains:

- Zeros, as on a newly extended thin volume or sparse file: the first
  entry has a length of 0, badblocks_set() refuses it, and the device is
  rejected with "does not have a valid v1.0 superblock". The array starts
  degraded, or not at all if too many devices have a log.

- 0xff: the log looks empty. The bad blocks are forgotten, and md returns
  whatever these sectors contain instead of reading from another device.

- Anything else: the real bad blocks are forgotten and random ones are
  added.

This needs nothing more than "mdadm --grow --size=max" on a RAID1 with
--metadata=1.0, no internal bitmap and a recorded bad block, after its
devices have been extended.

Write the log at its new location before the superblock. bb_page always
matches the superblock in sb_page, as both are only filled in when the
metadata is loaded or synced.

Tested in QEMU on loop devices grown from 32M to 64M, with a bad block
added through sysfs on one leg of a RAID1 and different data in that
leg's bad range. Without this patch, the leg is rejected when the new
space is zeroed, and all reads of the range return the wrong data when it
is filled with 0xff or with other data. If both legs have a bad block and
the new space is zeroed, the array doesn't start. With this patch, both
legs are kept, the bad block is still there after reassembly and all reads
return the right data. Not tested on real disks.

Fixes: 2699b67223ac ("md: load/store badblock list from v1.x metadata")
Cc: stable@vger.kernel.org
---
 drivers/md/md.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..6a4aed960b98 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2473,7 +2473,9 @@ static unsigned long long
 super_1_rdev_size_change(struct md_rdev *rdev, sector_t num_sectors)
 {
 	struct mdp_superblock_1 *sb;
+	sector_t old_sb_start = rdev->sb_start;
 	sector_t max_sectors;
+
 	if (num_sectors && num_sectors < rdev->mddev->dev_sectors)
 		return 0; /* component must fit device */
 	if (rdev->data_offset != rdev->new_data_offset)
@@ -2507,6 +2509,20 @@ super_1_rdev_size_change(struct md_rdev *rdev, sector_t num_sectors)
 		rdev->sb_start = sb_start;
 	}
 	sb = page_address(rdev->sb_page);
+	if (rdev->sb_start != old_sb_start &&
+	    (le32_to_cpu(sb->feature_map) & MD_FEATURE_BAD_BLOCKS)) {
+		/*
+		 * The bad block log is located relative to the superblock, so
+		 * it has to move too.  Write it before the superblock that
+		 * will refer to it.
+		 */
+		do {
+			md_write_metadata(rdev->mddev, rdev, rdev->sb_start +
+					  (s32)le32_to_cpu(sb->bblog_offset),
+					  le16_to_cpu(sb->bblog_size) << 9,
+					  rdev->bb_page, 0);
+		} while (md_super_wait(rdev->mddev) < 0);
+	}
 	sb->data_size = cpu_to_le64(num_sectors);
 	sb->super_offset = cpu_to_le64(rdev->sb_start);
 	sb->sb_csum = calc_sb_1_csum(sb);
-- 
2.43.0

