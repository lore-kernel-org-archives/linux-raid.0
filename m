Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327435;
	b=ni3oa9C60C97OceTg9UHqhJgWvRjNsaTMQJ/NrZCduCDgL+vpR6JgDT5ZHHziFCofjHh
	 oE5MnM+vUd7/t/V0RMLKcqxHfGJPaa18WO9XLfP2QMi+DflVrSVwUzSYjdMiqY2FtXmOT
	 7Yfj47tVATp3I8ZqJE5DVFmhaIdMMRCbofJXwVd7P0NDfPv0w0bN7dZrcIb0wzHQBswu/
	 9+B3M6q7w8KxWvZc7dn2u0PleUaxrQIrJKYBG+Tgtj3D67jVrjk/yRfWUJzw+27wUVXUQ
	 WsUji63CctfGRQGgWNY9ZHqS1Q2wisBwUbIVk/mhz5MjZIx4rW+DC1sfPTBlPxn831Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327435;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTpQ97e7yEt4CjtOetMYR+RQ333EIVghDrr7lGOpHjo=;
	b=crtrwX2GV9PnnRmo7bT5r5kCotjfKkwoFC9ECQwM34qEHPwlc5jzXJohLxoBfDb2J51m
	 BypLj/e4UrKJ9P/oKz5uq3xJRLBUEFhlfWbu3J6sQw03XxURjhFGFSD0IuB1eX/HEE4+r
	 WC0pgvgWBK9FMni41gBSsEqf2N2Hd1WUC4wBToG7sz46+DcPcZIOZ/OhU5rDLCQ+IQbeo
	 3Q8kXlJgjdPaYV5FsHIJpqliJoYtHKUMAJjw36HXZpVqaVKgGrkTTJXA0YB4S91rypX8c
	 IUxdBfV4ZnigLaajuo/8N+eS3ZxLBsrrqmaL4WxFnnuGEWrHDjUPuGSWWFBRsYnCUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=cJqE5xg9;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MkPMzEKz;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6172C606A322
	for <linux-raid@vger.kernel.org>; Thu,  3 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6172C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=cJqE5xg9;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MkPMzEKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327427;
	bh=22AQvFvq8yUb+v19xiWnZen005JzgYUQj7Ub0eVDJGE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cJqE5xg9GQQwyBaqGujzlo16mWc3OlPlISsETQikhvekASGf5HKQD4PH0Jjmcdyg3
	 I1ueBQDJHnmI3te+Zfg+QdB06biberSdtWoapkOIPHXjjgRT6uvOQQnmiZfDrPsW9K
	 2XOF5J+JQM7cIc8djTA4oIQlSCLjQMbiJR8EqDuM5E3lRplqN/YZpvQy+i2XuxblWj
	 UpIk8x7eObzLVCzez+A181NW/mU9vfqNtM6yFRS5flTfIQT2CWqqhkU07RoYvW+89N
	 NkZIVK9LZsneKRT1cmmLx/15ncWjq3DngYyJuNV5PaclhriEVCL9923C0OIWCehZBN
	 LDzb5/fmIf6Bg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id PtCKenHtR6ms8+T3A6Sadw
  for <linux-raid@vger.kernel.org>;
  Thu, 03 Dec 2026 19:50:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327427; bh=22AQvFvq8yUb+v19xiWnZen005JzgYUQj7Ub0eVDJGE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MkPMzEKzBGFwCBcfwSRCta4RrWWJyhKWtjRcNn6+U8KkLSiGnakK1qn0FNENfx6Za
	 WOYiq/El1nEglPCKc95wThLWq1LPlJxXk/ubB8f9sogzwahxB4bGuhDr1TlZ0EnlN/
	 U9AYhu9IpV43bdIHmMx/xhZ0Qgfccez49gJ0ZGJ/hq/DoVHD4ngeX/JJWk5AvP6Eew
	 ywQNJThP+G0jbYo1wVvPWQLWNDjmQV7e5uBPfKIqE5NtsBNKQYubxhZKdsSnXTiJjT
	 Y5s68d/fYblXbFkkssRjNo2GfsNYpJIr7VswlE4gaN1eqwFm6Iy9yPapX2UPxClDj3
	 T1PsPV0WR35pw==
X-Session-ID: 048kmF3PTcatRietRvzBOg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VZblKoMlFqJZ+HmrKog9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 048kmF3PTcatRietRvzBOg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:50:26 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] md: validate v1 dev_number while loading superblock
Date: Fri,  4 Dec 2026 04:50:26 +0900
Message-ID: <179632352675.3850376.17102584105921885328@skku.edu>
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

super_1_load() copies the v1 dev_number into rdev->desc_nr without checking
that the descriptor exists in dev_roles. A sysfs-configured array can reach
super_1_sync() without super_1_validate() and index beyond the role array.

Reject an out-of-range descriptor before publishing it in the rdev. This
also avoids treating a normalized negative descriptor as a spare and later
indexing dev_roles[-1].

Fixes: 31b65a0d3894 ("[PATCH] md: set desc_nr correctly for version-1 superblocks")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Reject an invalid dev_number before assigning rdev->desc_nr instead of
  normalizing it after publication, as suggested by the Sashiko review.
- Correct the Fixes tag to the commit that moved desc_nr assignment into
  super_1_load().

v1: https://lore.kernel.org/all/179621082761.2397410.3913367575512805215@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 drivers/md/md.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..fe97ae811bc8 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1902,8 +1902,10 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 	    && rdev->new_data_offset < sb_start + (rdev->sb_size/512))
 		return -EINVAL;
 
-	rdev->desc_nr = le32_to_cpu(sb->dev_number);
+	if (le32_to_cpu(sb->dev_number) >= le32_to_cpu(sb->max_dev))
+		return -EINVAL;
 
+	rdev->desc_nr = le32_to_cpu(sb->dev_number);
 	if (!rdev->bb_page) {
 		rdev->bb_page = alloc_page(GFP_KERNEL);
 		if (!rdev->bb_page)
-- 
2.43.0

