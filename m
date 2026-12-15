Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328072;
	b=u4dVpBaBBX8bF1apt9vzIsHfIYMC6BU40pDO5YdCdv2PQFKjWpSn6Pi0Q95lFjlvSmU9
	 XZaD8t1tmZMBohDzyKlsEbsAKVEx+8mHNakxhJl5HTU8A/boSypB2ZD2VISdGjTFbtCXy
	 KhcqvKTRuiCRrugbjkFsf/2SRNbYxK/D1EJNi/K6tUnbDAj6+8NS+yUV0syHFtCCSOeVk
	 Cfebw33o7e/WjX0f42W0vThCEEi7GdaHKJFdb+rcPomDJcyUcYwGPSHzlex+ICvcZebCv
	 pdWwXNSeO5487nZS2RMUToJXKdt9XoxOJeAPWyHza5li3PYhtkpT6aD6JNXW2BIY6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328072;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uks7eXvkCYnt7y11c/S80LS0TmOxcEHNeaRlPRN1IkQ=;
	b=ORgAmLwKXJVjrNOUSRHlW/vwJ4QNO81S46TASQcezTkbYUsWif/NRiqjJ1Iro6d1+V+U
	 +PdbU7CUNyYl6OxrHtsFG9fGTF2sSt4mck7CCuppS4RK+KKp3pPxbyu01YGKJQwY4tTN2
	 t7MyiJJhPSiTOk+3fvfpUGQrqG6HpvotPgw6KeyxrKIVgHK9vbiplLyOj2IRJpOvVvZ3u
	 Ns6qrbWyFGmN3me+DNSqxk1YzBf/Ouk8xJBV5tLnJSqfSv0jqWszdp91OFiELez/N9j6/
	 SRqnBKjw5sHbJu+nDRaxz9igGXoy0Lx7YNkUFdJGPzoopRBosFL5vsGkN0s1/gm/Gag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pPi4nK3U;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB660A2608;
	Tue, 15 Dec 2026 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45AB660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pPi4nK3U
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328063; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=Uks7eXvkCYnt7y11c/S80LS0TmOxcEHNeaRlPRN1IkQ=;
	b=pPi4nK3U3rs+ZDvdPbLFv440leBorSsNrSv6Qmk0e0vmyiVLXfpgTdUgPU9MzQBOKQmCsmQ2kmAdadbhuf3uqQYePp7hScZfY1UTgLpMccP8373xEPqwkX+r1RD993be8OrFaTUcV2sCARcmUClSfD9cc4f751XiqF86CR5d7I4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R351e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNMm_1797328061;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNMm_1797328061 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:41 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y 06/17] md: don't clear MD_RECOVERY_FROZEN for new dm-raid until resume
Date: Tue, 15 Dec 2026 17:47:26 +0800
Message-Id: <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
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

From: Yu Kuai <yukuai3@huawei.com>

[ Upstream commit 2f03d0c2cd451c7ac2f317079d4ec518f0986b55 ]

After commit 9dbd1aa3a81c ("dm raid: add reshaping support to the
target") raid_ctr() will set MD_RECOVERY_FROZEN before md_run() and
expect to keep array frozen until resume. However, md_run() will clear
the flag by setting mddev->recovery to 0.

Before commit 1baae052cccd ("md: Don't ignore suspended array in
md_check_recovery()"), dm-raid actually relied on suspending to prevent
starting new sync_thread.

Fix this problem by keeping 'MD_RECOVERY_FROZEN' for dm-raid in
md_run().

Fixes: 1baae052cccd ("md: Don't ignore suspended array in md_check_recovery()")
Fixes: 9dbd1aa3a81c ("dm raid: add reshaping support to the target")
Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Xiao Ni <xni@redhat.com>
Acked-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240305072306.2562024-2-yukuai1@huaweicloud.com

Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 21168872780b..7f23ab99cfe4 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -6167,7 +6167,10 @@ int md_run(struct mddev *mddev)
 			pr_warn("True protection against single-disk failure might be compromised.\n");
 	}
 
-	mddev->recovery = 0;
+	/* dm-raid expect sync_thread to be frozen until resume */
+	if (mddev->gendisk)
+		mddev->recovery = 0;
+
 	/* may be over-ridden by personality */
 	mddev->resync_max_sectors = mddev->dev_sectors;
 
-- 
2.19.1.6.gb485710b

