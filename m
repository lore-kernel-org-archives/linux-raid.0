Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415493;
	b=ZfMivPj4V2fZ1HD2fVKZSJj1yR3FrRrxM+1pyuhkJ1YmyDKiDvWU3VVm3an9A1nSVMvh
	 ILydYpNcTcTgvGiN2vpdPCGKEPK6c73VdeMCZt0Kt2nBQQ6T6hvUwbEFZOUU1VQicx2Kr
	 qLKqwekgd+OA36zq4rWdVtAMQmvtffZI0lIeFp0u6Gvc1OsY+8WQE2FTdP8p4zHpWNVr6
	 JC1n+FHkw56NXo+lf+xcvftFzvJaVN5qQQXQPN4HUvE+l9KGWRVmSRLyW8iOVMJDsBfyT
	 eWHP4Fc0DqaK8vzo28D4B79E/dZlfd5My3feo143quwy+Xo67dp+Fk13nbx5EBHi6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415493;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P0PrrdpYpeNHVNck3iEOqmbWINH5iwylhpB/BtNkcsY=;
	b=MpSOucDSXj4vDB87GMJRVeD2fnomkbN9RTEULxT6BZTrwEBe0nBNpb4jMSlmP64Y+FDX
	 KZRc3vP4Kl3pJWXRtGfSOCSKq5evDepq3utGxIXJV43hi0XsYGhJ0mosI8ItnAhlRiB1N
	 L3bIua8eMyCCJ+4srgXcZbnVwYk0L5i0+VS3r91tf31g64eRiKYBBl9hjgVzzhFafeiMx
	 E887mxaLB8ZOa2sER5VlvVSGGMOu7flIDgydbU06aZgOgvhtARVXzMQcpnvT8MnSXDnbI
	 z1CQA0FyLKfrBsn2Rcywz1++2iOFTTpwEF+5lJSOOJkC2nP0dEUSDH5enZnO5eFr2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=byX1n4Nu;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C360A3829;
	Wed, 16 Dec 2026 10:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175C360A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=byX1n4Nu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415488; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=P0PrrdpYpeNHVNck3iEOqmbWINH5iwylhpB/BtNkcsY=;
	b=byX1n4NuIGBHuEDtAookfVwldrPRDOnXHb6IycZiJ6IB9OFEJxuw7DqO8jDbUWmoPTZGA0W6oCZ8JWdIRnaNtO0f2jS9Zr9/XFXLocFO6d4XzFMPcwqyz8ryZNDxF9Kim5K9/Wycy2ddQD1nRfrRpMKuL/138W/TUudaniVoiv4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHXz2M9_1797415487;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2M9_1797415487 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:47 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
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
	Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y v2 19/19] md/raid5: clear bio status after waiting for reshape
Date: Wed, 16 Dec 2026 18:04:34 +0800
Message-Id: <a8fcff6907df56623d2dafaf3943226e171136a7.1797408897.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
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

Commit 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for
dm-raid456 while io concurrent with reshape"), patch 14 of this series,
sets BLK_STS_RESOURCE on the md clone in the STRIPE_WAIT_RESHAPE path,
and md_end_clone_io() propagates it to the original bio. Neither the
md_handle_request() retry nor the block layer clears a stale bi_status
on a successful retry (req_bio_endio() only writes bi_status on error),
so a retried IO completes with BLK_STS_RESOURCE (-ENOMEM) even after
success.

Upstream clears this in commit 661102bb87e4 ("md/raid5: split reshape
bios before bitmap accounting"), which is an llbitmap feature rework
rather than a fix; its non-split path does 'front_bio->bi_status =
BLK_STS_OK; return false'. 6.6 has no bio split infrastructure, so take
only that status clearing: save front_bio before md_account_bio() and
clear front_bio->bi_status after wait_for_completion() in the
STRIPE_WAIT_RESHAPE path of raid5_make_request(). Without split,
front_bio is the original bio, matching the upstream non-split path.

This is a stable-only patch rather than a full backport of the feature
commit.

Fixes: 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape")
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/raid5.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 1bf829fd5709..5a91b5c93e82 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6193,6 +6193,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 	const int rw = bio_data_dir(bi);
 	enum stripe_result res;
 	int s, stripe_cnt;
+	struct bio *front_bio;
 
 	if (unlikely(bi->bi_opf & REQ_PREFLUSH)) {
 		int ret = log_handle_flush_request(conf, bi);
@@ -6252,6 +6253,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 			md_write_end(mddev);
 		return true;
 	}
+	front_bio = bi;
 	md_account_bio(mddev, &bi);
 
 	/*
@@ -6314,6 +6316,7 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 		bio_endio(bi);
 
 		wait_for_completion(&done);
+		front_bio->bi_status = BLK_STS_OK;
 		return false;
 	}
 
-- 
2.19.1.6.gb485710b

