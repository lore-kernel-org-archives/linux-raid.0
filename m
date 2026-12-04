Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413887;
	b=CvwPA/QaWgx/ap8TRTm+5Zmp78EqD7GYSp85H9cGhLBrN8Geh0fPCmLgvL5BSfa69wf+
	 x85jNePgcLbYrC9lYIIGLyd1KAuP/2qBMVU3EirZ6p7AtGojR18PY8Y4WAaeMiZMuht4J
	 /QUo+QpzFDHPtTX8a1tEJEEvdBBc2JzFiKMS69SfT/NsoAT/qtKlMDllw0jhXZd8hj4PA
	 Ss8iz6fpzJD0uWWD7mXhaws8i3kxw+chOysxRtax7qT3SuGroxqe5gQnSKdlc0bVmiwue
	 A2NczkW/jaNDN1GpbK0Sx685RpwvO6NP1VsEB6a4iTjW3vk4SD6XGHQqQUfQrHAl/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FMCAifmASbJRZDEGbCx87lV0ieNifext1ED6LygSmGY=;
	b=I+PeC8i9d1XEpBD7vol0gWoztXd6gjkNR0Fs8Whb7qeqI1thRa/zjpkoj9PJ9jDAtZR4
	 RaiO7DqAJq4QET/Wdrh8htdWrzLNT2EmeAbyU2Md8Bq0OaBTvwKqrJAySW+6CB1lOFtdO
	 fY9E32bnhG4rXiAqWJnCPfvDXAr7SFmVy1fAirYAPL3dtGe70QZLloiXMecPkBkvMmGor
	 7mOe2U33sDjPtoNer56VZcjIxxHfQ4ZqKBBrbD92iVIck81P614vSS2x70v1q8g8Z2H1M
	 //QNQnt8R+PpC5W3qQnsxpBKAP1vLjvLVGWzf5n9m4UebcC8PXb1JcN58bbeSNubUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yods3Ntb;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43709606A322
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 19:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43709606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yods3Ntb
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so1609744c88.0
        for <linux-raid@vger.kernel.org>; Fri, 04 Dec 2026 11:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413885; x=1797018685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMCAifmASbJRZDEGbCx87lV0ieNifext1ED6LygSmGY=;
        b=Yods3NtbkrdTRmnqp0MQQCYiFoXS5ZMMLyIkU4BrRoMtBMVL6VugdFQsMfXRV2V+rN
         MsfDnATprcXVEYP2c+YOLwSuiiEvjp5Q084w1TrHNbGX1jN25ZdEvvHGKmtKyQc6X7I6
         pk5LCCB8DgEL0SE0MuPbhD/QCgfwJDmV8rhZ36L2azlbfiV1mk0JQ75RTN9XmznLp9A9
         SWaI73dEq8pBSYQn6qVEhkMJb5kFk1zwLRJI3W6CXyJLsLIidH3d9meq3DhBL0ah3bA0
         EH9XoQv+MqKe9xSzOpPeViEF+2EnwfH9Rc+XQXjFtvkA0JniWHozGYx2vo/ORJk8KZ7V
         i/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413885; x=1797018685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMCAifmASbJRZDEGbCx87lV0ieNifext1ED6LygSmGY=;
        b=yGaJhzh/LHUqssbk42r0U4NU+Wrm0mjc9R5uwBqGm/5pqEJtahwS8akpgZA7Cuicw7
         wAnCg++UaIiw/N+PGPvpozMVJQSr1BqWmi6hodmaG+OqYISBYJYFyyFTxamihyLcAmDB
         CmRy5ZI2ygSA6DAHfdEGd2jbsmaM2uHSGGVTwfdoBfa8vlYLbsfzMl10zS7GLNE1bO+J
         b6HosdUN6ZMFmahicZoawIGT7FkSq7cITSpe/iB5/0Y2Ptt2im977pz3pRbvfTOpB8mB
         crMJs3DoWMXjyeijhYvu1teHObCII8jiKCOzo/Bivec479H/VD4aioKvEBPyPA6YRbbG
         OQMA==
X-Forwarded-Encrypted: i=1; AL+hErEaWNexrOpV8HrbxnIC2stPQdQPbd+6+ko6naOxJDeo9NJ/tW7X19Dvw88CxxeF9vOPVfVvHvNPR8Ll@vger.kernel.org
X-Gm-Message-State: APuU4Z8+6cxAAGA++fuU48qsUbqWqGFghHwKPUcK9gxJ0ALsQbchfwZ6
	/jcQVHVoQApFigvFoZx3GuUkUSAFJa5vPggnKTWMsaWMBX7IzU3gyLG+
X-Gm-Gg: AZFdTZdyXwTZ+WmC3QpbM+wVgljq6mQvjdKk87rb1TWS+Q31XgiCxmKUP41DCo/fX+B
	SrjSWRgqiEnKJsqeJGPpFbdYSpaT32WdZijsYHC/57TvhDF7ZEiyV67D95ChBGizWvaQXdLwGzx
	jZaHrYZ0axLGhPfGNrxGIcvO7fHAZbzf0lMxruaUihBfzM/ann+jbqv33YDy9uHxYfMSCxUUVCf
	Lot+OH+BafDopIFTVsmOYg0ed94M+PMivOoT0H3AtnC39Z6nfM7n2dI2FnE1HyX2Vld7K4U7Jp/
	5a4g1fzUv71ppMKWm3vzrnLfQvxUZSSScjQ8eq5Bn00uLaMnMSGnUJnVtedQDBka6ywd+1tIeKY
	Q9gZnsMl4KEIAjK6mGstmn4jMlYyLVT3+FMu9603pJ5kaV/oAfn+7M4JeGMY20OSRZSZoSfWMkz
	WAt5gVvx5znrEpRM3TM1/4eLVgzl3hpXcegO6HTL2FbtmF5Hd8sJOxrnWqA0qJIRsgm4uQYgeNJ
	JYYHnyEh+NMIfQOsRoxO2YxBytti/lM8FPSaYbqMQIlDWmyWRawi1e+O6CKmU833Vl1eHxAVjG3
	eWRTNl0rcO9gWgbtCwIkY6A8If8E++aM6OF7MIOtyhL1bntJFThOYFS0mZBKnU2S1Bk=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr3415070c88.39.1796413884711;
        Fri, 04 Dec 2026 11:51:24 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm10459974c88.0.2026.12.04.11.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:51:24 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md: reject inconsistent reshape state during assembly
Date: Sat,  5 Dec 2026 04:51:20 +0900
Message-ID: <179637501342.1425433.17124866246346683813@gmail.com>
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

Validate the freshest superblock's raw reshape tuple before
validate_super() commits it to mddev. This makes a failed RUN_ARRAY retry
metadata again. Treat an implicit RAID0 layout as the canonical -1 on both
sides of the comparison so ordinary RAID0 arrays remain valid.

Fixes: ba1b41b6b4e3 ("md: range check slot number when manually adding a spare.")
Closes: https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Changes in v2:
- Validate the raw superblock before committing its geometry to mddev, so a
  failed RUN_ARRAY retry cannot skip the check.
- Canonicalize an implicit RAID0 layout to -1 on both sides of the comparison.
- Keep Fixes: ba1b41b6b4e3 because that commit made stale delta_disks expand
  slot_store()'s accepted index range. These changes address the Sashiko AI
  review:
  https://lore.kernel.org/all/sashiko-outbox-248433@kernel.org/

v1: https://lore.kernel.org/all/179631974158.3729010.8619704387637000613@gmail.com/

The bug was found with an LLM-guided test generator. The original report is at
https://lore.kernel.org/linux-raid/179489219553.3099317.5403557298223708081@gmail.com/.
A reproducer is available on request.

 drivers/md/md.c | 56 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..519695040e6c 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -3916,6 +3916,57 @@ static struct md_rdev *md_import_device(dev_t newdev, int super_format, int supe
  * Check a full RAID array for plausibility
  */
 
+static bool inactive_reshape_is_consistent(struct mddev *mddev,
+					   struct md_rdev *rdev)
+{
+	int level, layout, new_level, new_layout;
+
+	if (mddev->major_version == 0) {
+		mdp_super_t *sb = page_address(rdev->sb_page);
+
+		if (sb->minor_version < 91 ||
+		    sb->reshape_position != (sector_t)-1)
+			return true;
+
+		level = sb->level;
+		layout = level == 0 ? -1 : sb->layout;
+		new_level = sb->new_level;
+		new_layout = new_level == 0 ? -1 : sb->new_layout;
+
+		return level == new_level &&
+		       layout == new_layout &&
+		       sb->chunk_size == sb->new_chunk &&
+		       sb->delta_disks == 0;
+	}
+
+	if (mddev->major_version == 1) {
+		struct mdp_superblock_1 *sb = page_address(rdev->sb_page);
+		u32 features = le32_to_cpu(sb->feature_map);
+
+		if (!(features & MD_FEATURE_RESHAPE_ACTIVE) ||
+		    le64_to_cpu(sb->reshape_position) != (sector_t)-1)
+			return true;
+
+		level = le32_to_cpu(sb->level);
+		layout = le32_to_cpu(sb->layout);
+		new_level = le32_to_cpu(sb->new_level);
+		new_layout = le32_to_cpu(sb->new_layout);
+		if (!(features & MD_FEATURE_RAID0_LAYOUT)) {
+			if (level == 0)
+				layout = -1;
+			if (new_level == 0)
+				new_layout = -1;
+		}
+
+		return level == new_level &&
+		       layout == new_layout &&
+		       sb->chunksize == sb->new_chunk &&
+		       sb->delta_disks == 0;
+	}
+
+	return true;
+}
+
 static int analyze_sbs(struct mddev *mddev)
 {
 	struct md_rdev *rdev, *freshest, *tmp;
@@ -3941,6 +3992,11 @@ static int analyze_sbs(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (!inactive_reshape_is_consistent(mddev, freshest)) {
+		pr_warn("md: %s: inconsistent reshape state\n", mdname(mddev));
+		return -EINVAL;
+	}
+
 	super_types[mddev->major_version].
 		validate_super(mddev, NULL/*freshest*/, freshest);
 
