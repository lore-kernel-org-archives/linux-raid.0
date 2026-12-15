Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328066;
	b=cbI86XhiIJvd2jOKJXmh/Je77VJoSh8gZxoHAtEtFketLmd9TpFACGPOItsAZXcSE1xE
	 Mvio/QHmxAGP9SJWsJTXIPPIeKhaN+GwmkgtSUtkWzXdYHxa8nApTAJ7Xyjws3y9vyoie
	 ENJd4sjrNbTPCnJNRVWxHRxIdslFr2DKUU276nMISt7E7hNwsdMfg9/jm5slDYZHEoTsI
	 tLFcS6Lmxor08kPalFVxG3RQp3hh/I4neMcyCUi8emXQdlukhPlC2R3btFhH4VEgfHZTl
	 whzaO0kYQd5tOJ63U/EMQEf4zfrde/Q2+jqYwApZdduaLrDOU85DLYyr/YshMNJzF8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328066;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fUO2wcGm58Ll2mk6ODc3V5xuzyhezhT/Q6uqXRTw8i8=;
	b=yL2VI0GGftD+2kVmYGxJ8ksKIW1UGYEsme0jw15ScltGK9QhG6Upt66TLiLnXMjNIXHn
	 704lf6HoUQy9qXxzZXIpM7vX79WkczzjTRs5v8cIyGQZYCVpH1wWdicAaNL2pKSKxnOaU
	 hTuX4/ywi8VHPW9tzXR3cSB6YyGKTEzckEDOgQRxtVQHMmLNjD3154GBgQkJG+qoqH98N
	 TdARATzTPTSrm7aqt6oJj3CQD4URVHZaATciHui5NmyxUaDpJjDEZl1T2E2p7orIVmJqA
	 U9lcCw1BTINOULaQfbyU+ng50gEjysfWZ9e/ZPTdwkCo4sIraO6/BsOahaJkWsu2ouw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gEvF5cAt;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7781E606A32D;
	Tue, 15 Dec 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7781E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gEvF5cAt
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328063; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=fUO2wcGm58Ll2mk6ODc3V5xuzyhezhT/Q6uqXRTw8i8=;
	b=gEvF5cAtXHMxR5bt4hr7mUBVk8IdajgUVsi0ZjZPxyVLNCv5mUIinMTbbd0vPu4UO+LSutTMwvcMl7hkLIZSqBa7d7BkSkIIhi1aVv9+uM3HcJ9LMEpqE3u3epxCIdsIlHlf6ztLCWj166/Xm7HRdcPdm4HKpCML/e76VsDAzoo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNN6_1797328062;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNN6_1797328062 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:42 +0800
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
Subject: [PATCH 6.6.y 08/17] md: add a new helper reshape_interrupted()
Date: Tue, 15 Dec 2026 17:47:28 +0800
Message-Id: <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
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

[ Upstream commit 503f9d43790fdd0c6e6ae2f4dd3f70b146ac4159 ]

The helper will be used for dm-raid456 later to detect the case that
reshape can't make progress.

Cc: stable@vger.kernel.org # v6.7+
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Xiao Ni <xni@redhat.com>
Acked-by: Mike Snitzer <snitzer@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/r/20240305072306.2562024-5-yukuai1@huaweicloud.com

[yunye: placed reshape_interrupted() after is_md_suspended() in the 6.6
 md.h layout.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/md/md.h b/drivers/md/md.h
index 0ce09171e4c3..a5a939505e90 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -588,6 +588,25 @@ static inline bool is_md_suspended(struct mddev *mddev)
 	return percpu_ref_is_dying(&mddev->active_io);
 }
 
+static inline bool reshape_interrupted(struct mddev *mddev)
+{
+	/* reshape never start */
+	if (mddev->reshape_position == MaxSector)
+		return false;
+
+	/* interrupted */
+	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery))
+		return true;
+
+	/* running reshape will be interrupted soon. */
+	if (test_bit(MD_RECOVERY_WAIT, &mddev->recovery) ||
+	    test_bit(MD_RECOVERY_INTR, &mddev->recovery) ||
+	    test_bit(MD_RECOVERY_FROZEN, &mddev->recovery))
+		return true;
+
+	return false;
+}
+
 static inline int __must_check mddev_lock(struct mddev *mddev)
 {
 	return mutex_lock_interruptible(&mddev->reconfig_mutex);
-- 
2.19.1.6.gb485710b

