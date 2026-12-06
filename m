Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532416;
	b=qMKrs3Y/tGcwF1vNbkLODYb2kt5C6KdqbG5x8QconspTjI1kM2YefnS8oYofOApt36MO
	 QIfLbcTqJRmPtqa8oAU3yPxdAXNMY7dY3QXIy3PvycAr+awxRzLfblEPucmHJyMdTQIZ1
	 h317BECGckoGFdx4ZOM6vHbFh/4eanlKFz0DQUD2TYFBpmz9RzpL4Wzuc1KcMMd6waXXS
	 BwylIZFB1OlzDFnSkcgTqF/Biz4Etl3xNnK/f2Ei25WjdXgWBjSSUHwvVbnHxxNxWS4qE
	 s+Lvk5mW+NYmkFU44lX7gxnG07nuO/apRuiaZ/WYmvyR2/No6qJUJKQJdgg6C3uKDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
	b=cfZE4DaHnFL2HL0ZNtBTy+M1kL3kcSb+68MfiFgQQ4pphtpAf47DT1om6lII8SbBWh1G
	 6mrEnMyP4BqpaN5fNm7zzpXXzwOiIMB+JzEk8aJLjxqAeOK4XuyBmBKzGzx6ADyiavKxM
	 3hg0acy05GAo/gzDUke4wyuWV8RyUIJH+TQClIXgxVNdg6FlU4iACc1gMX268cCy5uD7f
	 pmZCc0pyYcE6OJJIG3vu862nf78Rb8I3Bo+yF5wW77LGlNvk6yrP/rU1jrc9k6XqCQANn
	 CQHeaRIfdNjSWDcb4xgO97A1xTII+ZpemKxh7171KDqty+rabh9Zs0vW+pIRAfJSwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzymk8h2;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25BC606A321
	for <linux-raid@vger.kernel.org>; Sun,  6 Dec 2026 04:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25BC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzymk8h2
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so4780869eec.0
        for <linux-raid@vger.kernel.org>; Sat, 05 Dec 2026 20:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532415; x=1797137215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
        b=gzymk8h2/e7Xkslcsf3S6MtN/2LbuOe+eVS55dh3LF6B1SB625KMHeeib6nN1EJZ5Q
         QqgLnyBg0QwzOGE76xDGcvU8RglCwaPfQa1WfXeAg3rrH3UV2bckL8wI2RQGwKOP9wQU
         Wz/YTrf2UeSxkuv2XAAplSMGv0Wsk5pxQ8p8a9Dvaetz61gnOI1/tCoeaF0/XKOVeR2a
         ABPW+FOQux/5Bd7NpWgjSebN//oJzPEclus/PtfkarnF5rSMQbR3rJnV22bIazM8M8iP
         G/AbTm613WBaBC4K6Z7pt2mnxndl5KXq952+X8Zl1LlYAxyVqOtCEK57wuaT8GVlymMn
         GNAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532415; x=1797137215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hRv4wXnEpjlBLHkWbGSv3wEhkwS300qjaWRo/5Pl8s=;
        b=y2CDR/W9IfrZHIF8ptxp6wzS4S/WnffTas6axFJm1SGsluwPieIi4eAUAPK64mjBbZ
         aV/JpDb/KL/YeoVNoBqKD5m61zGDaZgciwz+NHeefrYN3WtWExuSMP9u5qXaOrXTQD5S
         /HoPTGYG6H/yMTqIIVsEQlOPeqDu9tLbq01LZv8vQUofa/psMDfcE89EjNgL5bGXdfL6
         9QRsIWCWBlPnlO+5aKdUAz54Eco6Vf7Fk8Nh9gAJJUEpPWHENJ4ChXPRJdQk+TjQNxFj
         0G51Dv8xykS+W6uORCAe0Uso/hrQwtNozvBSNg16cT9RWC4CkSQ5GAUo6wWR/mBKsgfq
         rQrw==
X-Forwarded-Encrypted: i=1; AL+hErFDVm4IMvft0OMUMTjkwMlB5joLKo71mtajaGeZMRZt+SpMfiKVv1jq1XHOQ3xEPWKM+lEAQDkYsOQu@vger.kernel.org
X-Gm-Message-State: AB4q+uGGE2PuOCu6l2cYw1bPrLdV4Gkmcrq2Xn9adOcdYX4jOssyueCs
	NATxZ+Pmt0zD4Rm7t6BBqY5EvLhaOT3wtVFptvr8GZQvjx/ydlQ9vbhc
X-Gm-Gg: AZFdTZf+GPnnSB+XBCOlNY1MF4nCUjN3WwP1GNZji70D3wSR38MR6kcQJBrVkUcsiVW
	AcCarIhuqDLJZJMOIytsgqvN7OLuUFSS2bI1Qfr7a2sV6G5xNVXo0IsGC7bZcVxrvo2JURk4yQB
	wixX6WCHQPk3d5zWUCEL6qlg0QtPx4Ed3IxwtkEMT2juej5Ia93CBFvoAcPl+yX62EBxtzQBkW2
	HlC2GxRR6NbMAa1zbxhY15h1eUEwLrvUsqNxC2/l50zCXjpD4FVg58hNFeacS7Vxsk1fAF+axdk
	V9iBYj3obxhxRZRNvr/ouQ3yr5KA2hff0bU/doi4D23QszXmEGEt/xSJGkg35tsagy6RvSTM1JX
	sOdBEoSnJswvSyqSoNZHA+tCnUdx9pX/pxgwflSmtgopLRoPsjqAy4TivpBhUIDgikrkXXiTq+i
	5RNmbSPJRSlhm1zdtUNdDuoDQGusodE7IJI0SG8vTjkhkNhlk+BTltw+0yI5cHoZaO3mWLTAa9G
	mEpYG7Pwyj6b4K2+8cpGjRotPM9DffUrDdgf09GR1YCLr4iFNjpJlFU4tucSygHez9tMWx4htn8
	hKhE/sDLmvkTLpbph2WUgzI2E7G2gRBEkqT+iSCcWbkQtgzrJSvJcnlSJyzTa0Dt2II=
X-Received: by 2002:a05:693c:41d7:20b0:387:6345:48b0 with SMTP id 5a478bee46e88-38763454b30mr4289976eec.31.1796532414826;
        Sat, 05 Dec 2026 20:46:54 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42175438eec.18.2026.12.05.20.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:46:54 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] md: reject inconsistent reshape state during assembly
Date: Sun,  6 Dec 2026 13:46:50 +0900
Message-ID: <179643369147.1996725.14454060339934285854@gmail.com>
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

slot_store() permits a slot below raid_disks + delta_disks while a
reshape prepares additional slots. The v0.90 and v1.x validators can
copy a nonzero delta_disks from a superblock whose reshape_position is
MaxSector. The stale delta lets slot_store() pass an out-of-range slot
to a personality whose table was allocated for raid_disks only.

KASAN reports:

  BUG: KASAN: slab-out-of-bounds in raid10_add_disk (drivers/md/raid10.c:2106)
  Call Trace:
   raid10_add_disk (drivers/md/raid10.c:2106)
   slot_store (drivers/md/md.c:3370)
   rdev_attr_store (drivers/md/md.c:3788)

Validate each metadata format's raw reshape state while loading the
superblock, before it can be copied into rdev or mddev. Reject zero-disk
v1.x metadata and inactive reshape state that carries changed geometry,
direction, or data-offset fields.

Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a spare.")
Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Changes in v3:
- Validate inactive reshape state in each format's load path, reject zero
  raid_disks and stale NEW_OFFSET/RESHAPE_BACKWARDS flags in v1.x, and
  compare the raw new_layout that super_1_validate() copies.
- Keep Fixes: ba1b41b6b4e3: the suggested f67055780caa introduced reshape
  loading, but ba1b41b6b4e3 made stale delta_disks admit the out-of-range
  slot involved in this OOB. These changes address the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-250602@kernel.org/

Changes in v2:
- Validate the raw superblock before committing its geometry to mddev, so a
  failed RUN_ARRAY retry cannot skip the check.
- Canonicalize an implicit RAID0 layout to -1 on both sides of the comparison.
- Keep Fixes: ba1b41b6b4e3 because that commit made stale delta_disks expand
  slot_store()'s accepted index range. These changes address the Sashiko AI
  review:
  https://lore.kernel.org/all/sashiko-outbox-248433@kernel.org/

v2: https://lore.kernel.org/all/179637501342.1425433.17124866246346683813@gmail.com/
v1: https://lore.kernel.org/all/179631974158.3729010.8619704387637000613@gmail.com/

The bug was found with an LLM-guided test generator. The original report is at
https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/.
A reproducer is available on request.

 drivers/md/md.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..076992ec8fc5 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1415,6 +1415,13 @@ static int super_90_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor
 		goto abort;
 	}
 
+	if (sb->minor_version >= 91 && sb->reshape_position == MaxSector &&
+	    (sb->delta_disks != 0 || sb->new_level != sb->level ||
+	     sb->new_layout != sb->layout || sb->new_chunk != sb->chunk_size)) {
+		pr_warn("md: inconsistent reshape state on %pg\n", rdev->bdev);
+		goto abort;
+	}
+
 	rdev->preferred_minor = sb->md_minor;
 	rdev->data_offset = 0;
 	rdev->new_data_offset = 0;
@@ -1817,6 +1824,7 @@ static __le32 calc_sb_1_csum(struct mdp_superblock_1 *sb)
 static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_version)
 {
 	struct mdp_superblock_1 *sb;
+	u32 features;
 	int ret;
 	sector_t sb_start;
 	sector_t sectors;
@@ -1867,6 +1875,21 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 			rdev->bdev);
 		return -EINVAL;
 	}
+
+	features = le32_to_cpu(sb->feature_map);
+	if (!le32_to_cpu(sb->raid_disks))
+		return -EINVAL;
+
+	if ((features & MD_FEATURE_RESHAPE_ACTIVE) &&
+	    le64_to_cpu(sb->reshape_position) == MaxSector &&
+	    (le32_to_cpu(sb->delta_disks) != 0 ||
+	     sb->new_level != sb->level || sb->new_layout != sb->layout ||
+	     sb->new_chunk != sb->chunksize ||
+	     (features & (MD_FEATURE_NEW_OFFSET |
+			  MD_FEATURE_RESHAPE_BACKWARDS)))) {
+		pr_warn("md: inconsistent reshape state on %pg\n", rdev->bdev);
+		return -EINVAL;
+	}
 	if (le64_to_cpu(sb->data_size) < 10) {
 		pr_warn("md: data_size too small on %pg\n",
 			rdev->bdev);
@@ -3915,7 +3938,6 @@ static struct md_rdev *md_import_device(dev_t newdev, int super_format, int supe
 /*
  * Check a full RAID array for plausibility
  */
-
 static int analyze_sbs(struct mddev *mddev)
 {
 	struct md_rdev *rdev, *freshest, *tmp;
-- 
2.43.0

