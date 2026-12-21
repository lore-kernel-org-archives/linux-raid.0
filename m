Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843199;
	b=2QwBvFgil+vVfJbPn8nFjKor4yM24aPHw8Ks1iqAYbRviuchFODOiulohwzWsfpI1M9B
	 07KsvljRk1LJeR8xMzH7Iaplg16vYPfJfo3TjRy2TUza6epQiMZCJ6WFZkJcRhB+IUG7Y
	 jCLCSU/318lmecoxZ8mmxkHwusWifomDCu64odYe3637FIuEcXw34RADJq/Ulg9IqhonL
	 InCFCkMRL8pV/IOLbQ/nVQgZZJccjuISt9tyC8n/NlRU8K/Y/8nORRcJ6mMGNPSAdMoim
	 33yNP9u/ARRWHR+cj0xLBKMvdUrVC/77XbCwXtHoWSM+7260gNnWsabX13M0PDk420Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843199;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=O8fvq3oahHlyJt8OsImh1c3UhRsuXCdbLEcn9bE/1po=;
	b=Bx6MSZ2DxPBTVGoUs2DmwPtXZBAcgIxzt9burqnvnkLX0OjXCUj9N6ZM357qui1iaPDz
	 EpJN+Kat7bpLglflOzRe3huq6ceOV4VD3vmFB26O97sPES7TDi3lTK44nGtMFI7FXrqeP
	 ETO5/ariZ1x7AbZzwpwd6Qb/PLyR+8mR3RZVEXYCAboGPUCXfE8L/sOKVUgg3aqJ8HI+H
	 kBdusO22/6Y96u+obC8ywvYgQabCwAaM3TvasMRJDcXj+GR2kVza93j1hvfKFhS9FO3o1
	 Yt2Clp3SqPbiE4tIsiklbhgNRzQkl1AlFKm0AQkK9al9dnewPdHp8jcIsUBvJHcbUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nifty.com;
	spf=pass smtp.mailfrom=nifty.com;
	dkim=pass header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=B7WsY8OK;
	arc=none smtp.remote-ip=106.153.227.37
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E489606A339
	for <linux-raid@vger.kernel.org>; Mon, 21 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E489606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nifty.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nifty.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nifty.com header.i=@nifty.com header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=B7WsY8OK
Received: from sakura.ysato.name by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261221085310726.WPHG.117312.sakura.ysato.name@nifty.com>;
          Mon, 21 Dec 2026 17:53:10 +0900
Received: from SIOS1075.constellations.internal (ZM005235.ppp.dion.ne.jp [222.8.5.235])
	by sakura.ysato.name (Postfix) with ESMTPSA id 1C3E51C03A2;
	Mon, 21 Dec 2026 17:53:10 +0900 (JST)
From: Yoshinori Sato <yoshinori.sato@nifty.com>
To: linux-raid@vger.kernel.org
Cc: yo-satoh@sios.com,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	song@kernel.org,
	yukuai@fygo.io,
	xiao@kernel.org
Subject: [RFC PATCH v2 1/4] md: add md_bitmap_has_backing() helper
Date: Mon, 21 Dec 2026 17:53:01 +0900
Message-ID: <20261221085306.106606-2-yoshinori.sato@nifty.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221085306.106606-1-yoshinori.sato@nifty.com>
References: <20261221085306.106606-1-yoshinori.sato@nifty.com>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.com; s=default-1th84yt82rvi; t=1797843190;
 bh=O8fvq3oahHlyJt8OsImh1c3UhRsuXCdbLEcn9bE/1po=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=B7WsY8OKJqeXYPT+GM5STkxmA9ANrO4ZqLFtn0Ix67jW6YMpqmjyxI3nKwqvAMS1/bWfiGLz
 UK6he2FQ7/0jpVMVpD1Oy1fQFwCF4Gj8tFY3S0rNKPG0K6B9aW/ddmUonKM8B56l+7vjgltaUv
 x16bx4P7KSMrW/EPLsJzjiF/iekPGn3UsRR3NyBP6QeVnTU76n7TbjbwEoxPEYJU+a3+aIH55N
 Pkuo/HwQyRcVupSXPCqyVdLO0IYhca1JWccqLbdlRcr6Y24pFx/kKwHoJbNee70RGuvA3V5dBX
 Oz0pi3NdTTKDDZF7Hr2O+rAZ+zT0vA8gEubx0X0POfWHqAIw==

Several places test whether a bitmap location (a file or an offset) is
configured.  Add a helper for that test and use it, so that a new kind
of location only needs to be added in one place.

No functional change.

Signed-off-by: Yoshinori Sato <yoshinori.sato@nifty.com>
---
 drivers/md/md.c        | 8 +++-----
 drivers/md/md.h        | 5 +++++
 drivers/md/raid5-ppl.c | 2 +-
 drivers/md/raid5.c     | 2 +-
 4 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..afb75f16e72c 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1360,7 +1360,7 @@ struct super_type  {
  */
 int md_check_no_bitmap(struct mddev *mddev)
 {
-	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset)
+	if (!md_bitmap_has_backing(mddev))
 		return 0;
 	pr_warn("%s: bitmaps are not supported for %s\n",
 		mdname(mddev), mddev->pers->head.name);
@@ -6817,8 +6817,7 @@ int md_run(struct mddev *mddev)
 			(unsigned long long)pers->size(mddev, 0, 0) / 2);
 		err = -EINVAL;
 	}
-	if (err == 0 && pers->sync_request &&
-	    (mddev->bitmap_info.file || mddev->bitmap_info.offset)) {
+	if (err == 0 && pers->sync_request && md_bitmap_has_backing(mddev)) {
 		err = md_bitmap_create(mddev);
 		if (err)
 			pr_warn("%s: failed to create bitmap (%d)\n",
@@ -6883,8 +6882,7 @@ int md_run(struct mddev *mddev)
 	if (mddev->sb_flags)
 		md_update_sb(mddev, 0);
 
-	if (IS_ENABLED(CONFIG_MD_BITMAP) && !mddev->bitmap_info.file &&
-	    !mddev->bitmap_info.offset)
+	if (IS_ENABLED(CONFIG_MD_BITMAP) && !md_bitmap_has_backing(mddev))
 		md_bitmap_set_none(mddev);
 
 	md_new_event();
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..ca5675a35f4e 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -1042,6 +1042,11 @@ static inline void mddev_unlock_and_resume(struct mddev *mddev)
 	mddev_resume(mddev);
 }
 
+static inline bool md_bitmap_has_backing(struct mddev *mddev)
+{
+	return mddev->bitmap_info.file || mddev->bitmap_info.offset;
+}
+
 struct mdu_array_info_s;
 struct mdu_disk_info_s;
 
diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 0530632f9d2a..81682a32e8f1 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1335,7 +1335,7 @@ int ppl_init_log(struct r5conf *conf)
 		return -EINVAL;
 	}
 
-	if (mddev->bitmap_info.file || mddev->bitmap_info.offset) {
+	if (md_bitmap_has_backing(mddev)) {
 		pr_warn("md/raid:%s PPL is not compatible with bitmap\n",
 			mdname(mddev));
 		return -EINVAL;
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a..841ea816e30c 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8059,7 +8059,7 @@ static int raid5_run(struct mddev *mddev)
 	}
 
 	if ((test_bit(MD_HAS_JOURNAL, &mddev->flags) || journal_dev) &&
-	    (mddev->bitmap_info.offset || mddev->bitmap_info.file)) {
+	    md_bitmap_has_backing(mddev)) {
 		pr_notice("md/raid:%s: array cannot have both journal and bitmap\n",
 			  mdname(mddev));
 		return -EINVAL;
-- 
2.47.3

