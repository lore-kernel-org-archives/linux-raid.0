Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793890;
	b=27h2WAZvPzIPaltnFBCX+plLekmZZwkmKCt+YQP2FYT1VWiiE25fqzUtdRZp/s8VxDHP
	 PDZdis9yh/mfCYq2OjcSS9dpHNkzNLvfDOM5j2frjy+sG1OxIlo201qWdxHIVzcTjQ2Y2
	 L8Pc1J7vUo7NosRHdz+7tubVDhYoicalFlG5lXaZf6Cz63+0CCEsnQtRPQ/4UC1djCADg
	 eVpVCv4TUYvzLc5fgvTDC9Gk7FvqbznagNta862oxvoVIpYONpX+u/HgPL9XN8jMMqs1Z
	 42AaGzGw9yvTqZJKurh+xrAvSD5fKKAOc7AeY5z5BMTmCb77Ec7Gg7oCnEbagTETa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
	b=RadODf7RvU0DCmRtiFkA7mI/uWgLujzq7Kzc1HDqmDppizUfzDmaB6mGHTa2ichIDwzr
	 aneeFYb8CCxwh8e0Y7CLe31FaZ6ThnC0dRXOsIt01iCojG2DcsczA7U3caRUpyLmSj2N3
	 +pQoga0iIPMESQVy1wFOrmX8Ublv3u7ZAFawztDlbEHqII0ZJX9FV0IkQU6fQwrweK0A1
	 gsIS3+IN/fpiQGukuMAkpC6pB8lvbOlFfq/QAymjiY03t1wvc4LEjiBVH/3kHUcHFSGIn
	 VoT7sh2pFwElZN20AW2vE97Ca1LjAEXDnnAaGu4AZEYcJC2/NNyGuLVn3kHUSNkbIsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgxkpsgN;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6E6606A31F
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgxkpsgN
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so2054035eec.1
        for <linux-raid@vger.kernel.org>; Fri, 01 Jan 2027 00:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793889; x=1799398689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
        b=dgxkpsgNkW0bRMJKhBYkQY4t8ICx6Yk6HyCgFEc+l6ZvjtXwL+o5vmq5WQIXEepavC
         JTUexgIimV0HBnOUw3Vz+ki/Ns/qbqzf1oOCayynPHZkSHI1ltS2KN7W3umAZZGHgMSz
         OBtSBpTU11u6Vo7vdGH50FUPsEOozSAWMwbVNWCgjIhmMRGWXDUCWXDAXL5/IGW+tPLn
         06wJbBa/XebyC3aRVVx9p7LslaNUX9VtKvFCeWQRCszz4uGAolQyMSC44tswoOacuUxj
         qNbpcS1kMpr1qe77YAh1vn4LsPUGVduub/Gr6Y6XwQV0kWRQoAaXGA9iRVohZKiOWjx/
         gexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793889; x=1799398689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
        b=ugBma1aQ7ZNQGniF2XlqyLOuxGIrgLlY5gjt5Y0fk/bPCChHpE1upqKSe30gp3Hlyv
         Cf6Cst28JNtikeQ59cB+Cpt+c6a/LpZENT2FZve2+izw5vvDwKIvgIFkrmcJdpfxiGWd
         DyXP/BM2PS8Mi+6rrtK3A5XcSUJelWaSOlcFnFvq1xLd2x2p7ShTA1T4bdq1edfSQr/G
         uX4Izq+ajMdANjbmHz9Hnpra1EyRgCzh99hwru4s5SkoS3XUPfQx9dc9rLMQFQ8ZPKbO
         tuOP5Y7Vo9HiCdFQNmDq3r+y7gE0fBdk58Mhl4HgFtT/v3LaQ8KzA3BZgFH84FDD9eZO
         XahQ==
X-Forwarded-Encrypted: i=1; AL+hErFZxRH3NLjDBwhrABrQPJa1chqOaGRCGqclsxumek/8xe1bjQ5HHN8ulPsMFKZ9QO4rAzMlG0jjZPMp@vger.kernel.org
X-Gm-Message-State: AB4q+uEnVnQzeVX3qSYCqikk8IPPSjSFTQVhh0oSmdvf9K8Z9Rign8wk
	ADyIjKLt7YgSzz6kMl5NFQIZaGhz56CzoN8BtxH+QNwLp3A4Tjue0gqf
X-Gm-Gg: AZFdTZcQQaU4INpbxrpxL5OXRyX7T4S92OqHY/yRchNS3VkVbNo22qJSXwGXBGBykOi
	FtU1Oo7BAd6cTbgnfyktU082CfdaUY/5o0W4VAyUyjdd4Hw/6ZWVHpB6XP4fq6gz2EEwwDLpo+J
	ipIyOCZ6uYVaRQUAIkvhF1UikKa9C1HxJmSzZfut4IpQrWuBBzFiObgMxyNRMOruAaa3AF8F3pd
	lGimJzO8xljUlFmEmA/x/LNCBjcwKDX26nWRaWRBV1o7gPpKLYqaLjjbx+GR7FMcD7rMHHABQDw
	RhN84+mOgWS5x+xXMN7slUaypBg/Fjc7oeC4np27T2hjIdMYkj6CspvVcfLZrb08WJtY5X9r8yw
	sUfz62S8mnK7fEcdoUsagEla2ZXQfO57z31zDpbsIrmOJ2EbLKcYW1Oo0xgSRm6cvhJl4l1YT46
	p3wtVQsfG6TeoPCNLsA6MHQL5gQ2WkukqfNKqUic2qtzv4NxGjwT0IZq6qTd/CCyigqFyNVJFCY
	7ZYHOGay/96ErSYIWLf15Vu6G7H8LJW/BcmbpRMY+/eQDKz8yFbSh48ptuxk9UByXoZOkk49qls
	UBcioc6hLMBKSvqc7BnSTTcgs2345xPOtDmj/ZPde3K+jS2UjPCQ7r0wbvPVVVGTD/vXpGw=
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr45207812eec.5.1798793889274;
        Fri, 01 Jan 2027 00:58:09 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm69213448eec.13.2027.01.01.00.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:58:08 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	nixiao@fygo.io,
	linux-raid@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] md: move the bad block log when a v1.0 superblock moves
Date: Fri,  1 Jan 2027 08:58:01 +0000
Message-ID: <20270101085801.28026-1-prpatra1782@gmail.com>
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
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
v2: add the missing Signed-off-by, no code changes.
v1: https://lore.kernel.org/all/20270101085420.27847-1-prpatra1782@gmail.com/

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

