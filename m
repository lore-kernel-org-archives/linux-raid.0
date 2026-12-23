Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019846;
	b=jrap86zFYzhtioxSKDn9o66tQSxbqa4LET86XW/Hti95zhuzzwU51l6gv+djjl2z4C/U
	 7BiOId029ruBBMxS1GeMqgsjboNM609GbfjNVcMjxcWLfIK2nAeo070hcT3tCaxMg173H
	 9J6TIrTLeDlSGjNUTGZQ8+45gnPSNJ4G+h5UFFn9wurh5AAEOOeTeH4s7uMdEN4WU+995
	 EE1svGcd7fCeIFmpVRLHUu7xVVB36UPjg6MCT3jQbIbwEz+QWkbAAH054tbkaHNoFxfUq
	 rKHLhb/1whSkff4R8jFav44DzFlslp/mQ7ZMAY70QX5g2QDwq+SIncEhNB2zpT/IvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019846;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ay/5a1bixqG/Bf4TODuy9CfaNYuaLX0wGEdz7QL1hbI=;
	b=ytOAQPUYoH3mYCTaEQZG0KQUunHPmfxUQpNKxgsFO0EA6/bZpM9YXqmln5dzicNYaEWq
	 JUN6x/LluHazuxi9BvOlq2/CWP1dArUh3AN8ngKe3oWvyZdEPz+61CEgRjNsd2B7ScCn8
	 gAWN+H20c65Ic9sVEIrN16oKLfgX/9Xbb+I+T2v9x0wzS972pMRs2RK5d4NtD/Cgn73rM
	 iGgeKTfbQS5VuDEDqwPsRvwJGP7iAqv2POZnOGCMtNFWs7YhbjLhgAsCEveFIAQcuk1tp
	 U8grfwU7KcQVJV/N06h2//Lr4Ke6U3k3sISygZ3Zp/IfFXZuYm5oZM24PRPxy7tNctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DrQIZQhk;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ECA606A68E;
	Wed, 23 Dec 2026 09:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ECA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DrQIZQhk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ay
	/5a1bixqG/Bf4TODuy9CfaNYuaLX0wGEdz7QL1hbI=; b=DrQIZQhka44R+fhG4u
	//6kfHzGoKVcc9seNxGbyT4mhoDlLSm7+DR9cOlsmynajT8Z+3ROpERlkhPm59Km
	Kvxcd+1iY2c28sHM487TJrZxsRToChscVQhPqkMMFKSvafOxzhGT+ia/+ne21Wql
	cdreL39Ul6kJECP5+lHdloVcg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S11;
	Wed, 23 Dec 2026 17:57:10 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 9/9] md/raid10: fix lost write for write IO that waits for blocked rdev
Date: Wed, 23 Dec 2026 17:56:54 +0800
Message-Id: <20261223095654.847848-10-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223095654.847848-1-dayou5941@163.com>
References: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S11
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW8CryxXw48GF48Kw1kuFg_yoWrZr1Up3
	9IgF4rJFWDKa1SqanrJF1UWw1Y9w1rJrW3ArW3K343t3yfJrn7KFn5XrWYkryjvrZ3Wrs8
	Xrs0vrWUCFyqvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2RRiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RaJOGsrmvYB0QAA3i

From: Li Youhong <liyouhong@kylinos.cn>

raid10_write_request() calculates the layout of the bio with
raid10_find_phys() first, then calls wait_blocked_dev() to wait for the
blocked rdev to be unblocked. The barrier is released while waiting, so
a concurrent reshape can make progress and pass this bio.

Once the rdev is unblocked, wait_blocked_dev() only retries the blocked
check. The write still uses the layout calculated before the wait:
R10BIO_Previous is set, so that the write is submitted to data_offset,
which is the old location that is already moved away by the reshape.
The new location will never get this write, and the old data will be
read back after the reshape is done. Note that the caller is not aware
of this as the write is successful.

This can be reproduced with a reshape that changes data offset:

1) Pause the reshape before a specific sector.
2) Set one member disk to blocked state, then write to the sector, the
   write will wait for the blocked disk.
3) Resume the reshape until it passes the sector, and pause again.
4) Clear the blocked state of the member disk, the write goes to the
   old location of the sector and is lost.

Fix this problem by letting wait_blocked_dev() return to the caller
right after the bio waited for a blocked rdev, instead of retrying the
blocked check with the layout calculated before the wait.
raid10_write_request() then releases the barrier and retries from the
beginning, so that the layout is calculated again, and the bio is
checked against the range that other nodes of the cluster are
resyncing again, since a remote node might start resyncing the range
of the bio while waiting. wait_blocked_dev() is also called for
discards, which don't have a layout in r10_bio, and are still retried
there.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 33 +++++++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 5637d3910510..4e7df6ecfa77 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1273,10 +1273,16 @@ static void raid10_write_one_disk(struct mddev *mddev, struct r10bio *r10_bio,
 	}
 }
 
-static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
+/*
+ * Returns true if the bio waited for a blocked rdev. The barrier is
+ * released while waiting, so reshape can pass this bio and the caller
+ * must calculate the layout again.
+ */
+static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 {
 	struct r10conf *conf = mddev->private;
 	struct md_rdev *blocked_rdev;
+	bool waited = false;
 	int i;
 
 retry_wait:
@@ -1325,8 +1331,19 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			__func__, blocked_rdev->raid_disk);
 		md_wait_for_blocked_rdev(blocked_rdev, mddev);
 		wait_barrier(conf);
+		waited = true;
+		/*
+		 * The layout of the bio can be changed by a reshape while
+		 * waiting, go back to the caller to recalculate the layout,
+		 * instead of retrying with a stale layout. Discards don't
+		 * have a layout, and the caller doesn't recalculate it.
+		 */
+		if (r10_bio->sectors)
+			return true;
 		goto retry_wait;
 	}
+
+	return waited;
 }
 
 static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
@@ -1338,6 +1355,7 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	int max_sectors;
 	bool atomic = bio->bi_opf & REQ_ATOMIC;
 
+retry:
 	if ((mddev_is_clustered(mddev) &&
 	     mddev->cluster_ops->area_resyncing(mddev, WRITE,
 						bio->bi_iter.bi_sector,
@@ -1391,7 +1409,18 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	r10_bio->read_slot = -1; /* make sure repl_bio gets freed */
 	raid10_find_phys(conf, r10_bio);
 
-	wait_blocked_dev(mddev, r10_bio);
+	if (wait_blocked_dev(mddev, r10_bio)) {
+		/*
+		 * The barrier was released while waiting for the blocked
+		 * rdev, reshape can pass this bio, and another node of the
+		 * cluster might start resyncing the range of this bio.
+		 * Retry from the beginning, so that the layout is
+		 * calculated again, and the resyncing range is checked
+		 * again.
+		 */
+		allow_barrier(conf);
+		goto retry;
+	}
 
 	max_sectors = r10_bio->sectors;
 
-- 
2.25.1

