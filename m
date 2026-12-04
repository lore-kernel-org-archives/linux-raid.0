Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360738;
	b=GKLm9itwopfMkUQC1+gd/tlwLuxUEGzpxLLeGdvRPhgUr00f5k5eRVdk4opvGjMEd+x7
	 nklJCcoVgsmGDdVFNFASq1UOEN3nK2mg0X8OUPc+j5laup1v1hgIto3anXa/rIQwrDEs3
	 Yg0g3QtjwsjS+FZHFdQj75pL2ALiqhJNnFMkmJYUwynQqqGGqjlIasLoAbcz0jJRkMAhC
	 jyvLVJJlCpGAw2fJBmqmf4vMs5jjwdtpCCpfO3sYMJcuvHgBd88mDjnFfQKI8XGjToEXt
	 YlB+vRCtxSVNgNGKAalKrRjW+mpIneAh9gpxLe3nJ/J7biVl8llM/+YkXlB0kDNKm5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360738;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZDe/2n2/sgV81CjLwyhaD76v8nkatjDXIU8fF0kSjSQ=;
	b=f6O2jJ/1R89o3oVqtkw7ka+26mTuILhBnbfeHhdSkvF8QS24fxlcu3E+RoVeNQycIquT
	 ok4TGxpEpu6DYbMZz+4MWGYe/LMK08M715Qqn0t3bGggZTEaYjH2kDNj21erzmTEL2M0s
	 9KDtwFx/y0Fk1It/cWtxPlZSMKtZ3kWzM51ZHbVkUqtUsP4HKXJ9U6HHUKYPZO1qZ6Ige
	 77+M/BfZge/YLykzRgEfcQBuaFLNHOtyjXarNHYNc4MYn9rO9vT9ODTUp2nH8A33jrXrc
	 kZZ90OQvSnMlmnz782wmf1OKiQ/YrOFlqDTH86zjcu6xhLDZsNXnqfLKxZEQYbQyagw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=exYI62SI;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fNFhHDEZ;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49D2606A32D
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 05:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=exYI62SI;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=fNFhHDEZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360735;
	bh=Lv3eL7mlzfwVZbIH8fwi4RxXAcQdqeOO2HeiAO4Upig=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=exYI62SIGOPzKzi+MPC6IV2cCVQUWAyR7+752ybi5lFiAienbjLko1BaD4FCn2TEb
	 uF+fuVVOLleZvPXSkpTU9QsjjpG/yLZwswVBGnkYmFwqY981i6m5Yr3yCeBWdsL4Ok
	 JFn47QiRtrBXKe+jbDEURBwAndpgJ0VYz2UHHxcfA93ME2Tyt+JbBfpaGYbZlReWTr
	 nfq/vRtnPIotBTYx2+NaLZus/XAjoCM2fgujNHHQtOtUIpGoKAS3zNaO+1i/NYUOkY
	 IkO7GmFe7henJMLifc8jY0p2ZXa4EhdUUpAgVD0NIkO9EbXk8lBqMIQpXmlF+LTkH+
	 sH8SYbIqHU7hw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id Ns9JU4gZSi+Jzq-3U2xbaQ
  for <linux-raid@vger.kernel.org>;
  Fri, 04 Dec 2026 05:05:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360735; bh=Lv3eL7mlzfwVZbIH8fwi4RxXAcQdqeOO2HeiAO4Upig=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=fNFhHDEZzk1ksVZ4QiBZmSDJVm6AXM82qFEnYrvRnAhnUapvU659nTMFFlMqpp2qj
	 rW44qj0eYETimRT1KK/NkWlqct0G07FylUueeqTmDqBWwIjQe7nfoOemAN0kfmTppx
	 AtR6z8BMIUJlFcTKoyAny9S0UF+VZ+Xmucw6HjQyvR2wzUr77eDPI3l1e/ER82pOwV
	 yv3Zr0wDeKNNpguzMDrEX1RdvayvX6Ob/NisR0747K2WyeWf++xr9tqV4SAHLHyJw6
	 0Xm2XZKUtC+b23GY8OlsCPdX3jvJ9gZ3bTZyGJvVsZNiNMTZK52hiClQ2V0Errx1Gv
	 uqMC0WMFo5jvQ==
X-Session-ID: 7PVRTF4lQzW0goHIQT0Rog
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YqnZKqMlFqJZ+HmdKqK/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 7PVRTF4lQzW0goHIQT0Rog
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:05:34 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] md: validate v1 dev_number while loading superblock
Date: Fri,  4 Dec 2026 14:05:34 +0900
Message-ID: <179633270874.4188427.754201874835622807@skku.edu>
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

super_1_load() copies the v1 dev_number into rdev->desc_nr without
checking that the descriptor exists in dev_roles.  A sysfs-configured
array can reach super_1_sync() without super_1_validate() and index
beyond the role array.

Reject an out-of-range descriptor as part of the initial superblock
header validation, before changing any rdev geometry.  This also keeps a
failed clustered reload from leaving data_offset or sb_size inconsistent
with the restored superblock.

Fixes: 31b65a0d3894 ("[PATCH] md: set desc_nr correctly for version-1 superblocks")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Move the dev_number check into the initial header validation so a failed
  load cannot alter rdev geometry (Sashiko review).
- Rebase onto md-7.5.

Link to v2: https://lore.kernel.org/all/179632352675.3850376.17102584105921885328@skku.edu/
Link to v1: https://lore.kernel.org/all/179621082761.2397410.3913367575512805215@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 drivers/md/md.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..571fd3f2ba14 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1858,6 +1858,7 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 	if (sb->magic != cpu_to_le32(MD_SB_MAGIC) ||
 	    sb->major_version != cpu_to_le32(1) ||
 	    le32_to_cpu(sb->max_dev) > (4096-256)/2 ||
+	    le32_to_cpu(sb->dev_number) >= le32_to_cpu(sb->max_dev) ||
 	    le64_to_cpu(sb->super_offset) != rdev->sb_start ||
 	    (le32_to_cpu(sb->feature_map) & ~MD_FEATURE_ALL) != 0)
 		return -EINVAL;
-- 
2.43.0

