Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426301;
	b=IfO2CNVpChs24TkLb/klXmtArBa985afYK4FHSaclP5z06sVcE8U1gqIeaGoYMomTRut
	 9XBkBtrT+arkAJbh6RwgeV0xloDQ5crj9EZ67zKYYyhn6yPZIEUPFQVSKX9SABABsJ2rg
	 T2p1DmljqDN8TpbQHAcv0VUmJG88fhtjOS3gVlDk/d8KvhR3NqrQdBEra9EXxytb0csy0
	 h74xUPzuiu38b3bE/67irsvf++2UCYN/E+0iR7R+BYKP+6pHYPvP4iCBXxqRZSI2sfE7T
	 AkcrBv3gazY6TbSpw+P9v7ZXxFhupOSJz9hOO0vyS+wm8HmDrs+3w8Mh7q6nI/5rSaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426301;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ka+Xd4C5US4h1Yin+jYE5wRra4EPQlk72aa2vNrP3Kc=;
	b=SoZUh4DESh6mdYtD1FBq9JlWmmCuWOonWsFDsyjt6we9BvJ44l8H/1Pkz1AudZPdxjc5
	 XzUaSa8gOlro0GQv50ETCW4ZfjEAt3WEOIBKVcw9C1LfXmh/E0x7nN6fnn1EGAzrC4YOj
	 FQH2N/eXlSIoXkwk78WY7IrjXaxPE9Hwo5pp2NPaAjFYIstsDB8k9MML8HuKm5n3jajy4
	 W+ZQQjmP7UbwNM76s4nyMVr22/vSWJ7xdj99rhmOPPWVXpXpmiC9tgXeYe/yHXKBmD3kw
	 K7MPh3QSKbXv0/6AY5KD8Jr8M0ye84ZZz0eSOatfevoGhPbUpMCCD8fQhrJN1ztqu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FrwVQ5tK;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1183606A321;
	Wed, 16 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1183606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FrwVQ5tK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797426295; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=ka+Xd4C5US4h1Yin+jYE5wRra4EPQlk72aa2vNrP3Kc=;
	b=FrwVQ5tKkawOwmJFLT7p0KmsFgXBoRdXFh4NM37ZlndaonMFYAT4sSFk5LdSLEHA8PQ5S7EMv+36esqplXTn3/RAopcywwzZZ/ocvTjmkL+XMVGHTOD0BI8JT1pwrsPiI+bhpNxfMz5OrmWpF8ni1nZCjuWEH9GJVmefXXQm0xw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHYRCK3_1797426295;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHYRCK3_1797426295 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 21:04:55 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	linux-raid@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	joseph.qi@linux.alibaba.com,
	yunye.zhao@linux.alibaba.com
Subject: [PATCH 6.12.y] md/raid5: clear bio status after waiting for reshape
Date: Wed, 16 Dec 2026 21:04:54 +0800
Message-Id: <20261216130454.61083-2-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>
References: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>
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

The STRIPE_WAIT_RESHAPE path sets BLK_STS_RESOURCE on the md clone and
md_end_clone_io() propagates it to the original bio. A successful retry
never clears it (req_bio_endio() only writes bi_status on error), so the
IO completes with -ENOMEM. Clear front_bio->bi_status after the reshape
wait, as the non-split path of upstream commit 661102bb87e4 ("md/raid5:
split reshape bios before bitmap accounting") does.

This is a stable-only patch taking just that status clearing. It applies
on top of commit 418b3e64e445 ("md/raid5: Fix UAF on IO across the
reshape position") queued for 6.18.y/6.12.y, which replaces
md_free_cloned_bio() with the completion wait.

Fixes: 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape")
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/raid5.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 30f7fd3b6..1552b48d5 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6150,6 +6150,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 	const int rw = bio_data_dir(bi);
 	enum stripe_result res;
 	int s, stripe_cnt;
+	struct bio *front_bio;
 
 	if (unlikely(bi->bi_opf & REQ_PREFLUSH)) {
 		int ret = log_handle_flush_request(conf, bi);
@@ -6208,6 +6209,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 			md_write_end(mddev);
 		return true;
 	}
+	front_bio = bi;
 	md_account_bio(mddev, &bi);
 
 	/*
@@ -6276,6 +6278,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 		bio_endio(bi);
 
 		wait_for_completion(&done);
+		front_bio->bi_status = BLK_STS_OK;
 		return false;
 	}
 
-- 
2.19.1.6.gb485710b

