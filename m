Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194041;
	b=dezDYmfODWYFjF+F/ne6fBBqCQYCXei0JpG/kYHkjcaEVptvNPwyUdeGmu7Gc5Qe4Ef3
	 IWZelVRvBGuSIIJ13oXhdqP5D2+WOMpjcjBUWQxKKNtSGcoa+IaBA+/6Kd5bB7o7lOtT9
	 OHRe2Re2Nu+pT8Ac6C22WaQC7BR433GZtceRB+Mtow9PL9o7kz189E1J1jAu+1JdOcM18
	 eTc5quCgOv4UVyz1XI5C8a6qNDzmcGTtZT1ZDQIliolSjvm+eG3fNkX6pG62Ok8a0CWjy
	 bds6VLGBNxE+tVXJC6KIw+oKzGTj+yVZJrLzpbCaQCX4Q6v4LqAdh5jAmuX4qtOBLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194041;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sHG3z+X4/tSATDEWANnNiqDW/8NKOjfuj4j9M3SMfcQ=;
	b=hEwmcq13pUy9uAQzwrrgVoCEz+euBMATcdlEetKv1JirJGxjXqn3mVdu1z0Ab+6rCgPe
	 f5KYAxN46HROwpcq0Mcc5vFwGeptIwSQklAAikO+r1UhlXO9MbaJuBCBRslN4F98tNcfJ
	 zck61qI9JzVzBFoLJhjpiTwsoIf9f7g6jXMCJDJFhWKF3r65C2pfmc3H25KcUOXqj1oAW
	 okI8dFzkynpVXKTpzKkBDiyW6lZWjbSoaNd3gqHDKUGng9IocU+bS93pA/xaBywo5hLo9
	 mt48G4iUiLuVgGKT9an9MyK6z0A3Ek/eDvT5T4k6qK+pTDSOTCu1pciaAIRCtr0tlvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bbdXU02u;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E00606A323;
	Fri, 25 Dec 2026 10:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E00606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bbdXU02u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sH
	G3z+X4/tSATDEWANnNiqDW/8NKOjfuj4j9M3SMfcQ=; b=bbdXU02uU6MS9m2Z41
	3zt15zSrh4xZW4odTdmPeBTBVtfcriBnbaizBzbNs258KE4Ldq7hpZrIFTilwZR9
	lnVUn7J2p96Hh+4k+Lx1qRQFBjy3Nbnze1o+3oFADeU4CWyHOjM34TF5MsiGid+/
	f6dL+9NvipYePIfAB5Fk1rpl4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S11;
	Fri, 25 Dec 2026 18:20:14 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 9/14] md/raid10: fix lost write for write IO that waits for blocked rdev
Date: Fri, 25 Dec 2026 18:19:55 +0800
Message-Id: <20261225102000.793218-10-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225102000.793218-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S11
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW8CryxXw48GF48Kw1kuFg_yoW5KF4kp3
	9IgF45tFWDKr1Fqa1DJF4DW3s0k348JrWayrW7Kw12q3yfJrs7KF1FqrWYkryjvFZ3urs8
	Xrs0yrW7CFWqvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2RRiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+R5O-GsuQ14a7gAA35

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
raid10_write_request() then retries from the beginning, so that the
layout is calculated again, and the bio is checked against the range
that other nodes of the cluster are resyncing again, since a remote
node might start resyncing the range of the bio while waiting. The
barrier stays released until that retry takes it again.
wait_blocked_dev() is also called for discards, which don't have a
layout in r10_bio, and are still retried there.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 81931f76b3a0..8f813139ffa7 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1267,7 +1267,7 @@ static void raid10_write_one_disk(struct mddev *mddev, struct r10bio *r10_bio,
 	}
 }
 
-static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
+static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 {
 	struct r10conf *conf = mddev->private;
 	struct md_rdev *blocked_rdev;
@@ -1318,9 +1318,13 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			"raid10 %s wait rdev %d blocked",
 			__func__, blocked_rdev->raid_disk);
 		md_wait_for_blocked_rdev(blocked_rdev, mddev);
+		if (r10_bio->sectors)
+			return true;
 		wait_barrier(conf);
 		goto retry_wait;
 	}
+
+	return false;
 }
 
 static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
@@ -1332,6 +1336,7 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	int max_sectors;
 	bool atomic = bio->bi_opf & REQ_ATOMIC;
 
+retry:
 	if ((mddev_is_clustered(mddev) &&
 	     mddev->cluster_ops->area_resyncing(mddev, WRITE,
 						bio->bi_iter.bi_sector,
@@ -1378,7 +1383,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	r10_bio->read_slot = -1; /* make sure repl_bio gets freed */
 	raid10_find_phys(conf, r10_bio);
 
-	wait_blocked_dev(mddev, r10_bio);
+	if (wait_blocked_dev(mddev, r10_bio))
+		goto retry;
 
 	max_sectors = r10_bio->sectors;
 

