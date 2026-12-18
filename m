Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584096;
	b=B0Cj3SDtsy/FAsphZmKHJsIkPnSyqbV1BWAHlE5/iYeDOshJpLzrJTudt2IYUsRbXYqZ
	 SXlBp1zJ8hO/lc08OSg/9PrnxCY9WKIHB4orIZC2YPH+wbF+KYrCE1o/ANk6tvWF8pBOz
	 JYLGQnEDLFFUQNkUU0h2Sct6eAuwl5zEt/IoNFp0bqmMB1FLFdfHbkXMnj3l4I8WL9pJY
	 3f+xTjMh1FWH2U93KY159F0h5kCn9Itjd9810pkdeL9M2noXZQM0qGDSlTS68U8SlnsMY
	 vzmmOdNX1zgojVDg0ANqf+Zt1Xhg1V1di4BJSmy1vsB5jdJNtFsWyZ68fDcqUhlckzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584096;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=auL03EedVJJwA/zPc13bUaE3Op38a0hdiEQo6WYzSO0=;
	b=EqyPXsF5X8XQ2rvlwXbw+/mf/d9NbzZrpjs3iUsq/7lChqOkJFg7gcnsNkpqNqE3llXG
	 bgumvCdIXK5ZSgldcctqjWptg8c9UyCStFa4arIqR13K3NqtLvZiNNP9I9gfu3p+Wb3RS
	 aTSdraxTgobebI2IEKYRT5roVFceS9fC6kTowudsy2RXj/YNMkC35rsI8IuU8MFggdKGg
	 VZ/FZrsXTC9euyHSJOFJd3ukVm3DET0XRdX0qyfikFJ1jh7s25xHXQ9isbCRR2wdIrnSD
	 Jts8NJ+Q8Y2z8TpXKmRAukKiT/IaIo2Oa1D7bcDQEr8WFpzEZQFR391lqC1tAS5YTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=np0nYJtu;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B08606A32D;
	Fri, 18 Dec 2026 08:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=np0nYJtu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=au
	L03EedVJJwA/zPc13bUaE3Op38a0hdiEQo6WYzSO0=; b=np0nYJtudUXVuEtwzs
	qKLPHTIx7cSgWTJ5yIL+PtVGMYi1277nzrJ+PP4Zyk4BBtSdk+LFND1J8sQHNeJR
	NQ9QWja/QxE/QVaID5vZTX+4TUUrRCzbYgbRuX69Epasgf6LPMqHcgzLwsJcA8R9
	Xc2jTqTM7lyaYM44VrqaO2Xzk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S8;
	Fri, 18 Dec 2026 16:54:34 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 6/6] md/raid10: fix lost write for write IO that waits for blocked rdev
Date: Fri, 18 Dec 2026 16:54:25 +0800
Message-Id: <20261218085425.1168894-7-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218085425.1168894-1-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW8CryxXw48GF48KF48WFg_yoW5Kw4fp3
	9IgF43JFWqkr4aganrJF4DWa4Y934rtrW3Ary7Kw1aq3y3Jr92kF1vqrW5KryqvFZ3urs8
	Xrs8ArW7CryqvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzFALUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+gtTAmsk9MuD9gAA3l

From: Li Youhong <liyouhong@kylinos.cn>

raid10_write_request() calculates the layout of the bio with
raid10_find_phys() first, then calls wait_blocked_dev() to wait for the
blocked rdev to be unblocked. The barrier is released while waiting, so
a concurrent reshape can make progress and pass this bio.

Once the rdev is unblocked, the write still uses the layout calculated
before the wait: R10BIO_Previous is set, so that the write is submitted
to data_offset, which is the old location that is already moved away by
the reshape. The new location will never get this write, and the old
data will be read back after the reshape is done. Note that the caller
is not aware of this as the write is successful.

This can be reproduced with a reshape that changes data offset:

1) Pause the reshape before a specific sector.
2) Set one member disk to blocked state, then write to the sector, the
   write will wait for the blocked disk.
3) Resume the reshape until it passes the sector, and pause again.
4) Clear the blocked state of the member disk, the write goes to the
   old location of the sector and is lost.

Fix this problem by letting wait_blocked_dev() return whether the bio
waited for a blocked rdev. If so, raid10_write_request() releases the
barrier and retries from regular_request_wait(), so that the layout is
recalculated.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 1d2abc6a0ecc..8926522488c8 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1264,10 +1264,16 @@ static void raid10_write_one_disk(struct mddev *mddev, struct r10bio *r10_bio,
 	}
 }
 
-static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
+/*
+ * Returns true if the bio had to wait for a blocked rdev to be unblocked.
+ * The barrier is released while waiting, so a reshape can make progress
+ * in the meantime, and the caller must recalculate the layout of the bio.
+ */
+static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 {
 	struct r10conf *conf = mddev->private;
 	struct md_rdev *blocked_rdev;
+	bool waited = false;
 	int i;
 
 retry_wait:
@@ -1316,8 +1322,11 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			__func__, blocked_rdev->raid_disk);
 		md_wait_for_blocked_rdev(blocked_rdev, mddev);
 		wait_barrier(conf);
+		waited = true;
 		goto retry_wait;
 	}
+
+	return waited;
 }
 
 static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
@@ -1340,6 +1349,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	}
 
 	sectors = r10_bio->sectors;
+
+retry:
 	regular_request_wait(mddev, conf, bio, sectors);
 
 	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
@@ -1374,7 +1385,17 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	r10_bio->read_slot = -1; /* make sure repl_bio gets freed */
 	raid10_find_phys(conf, r10_bio);
 
-	wait_blocked_dev(mddev, r10_bio);
+	if (wait_blocked_dev(mddev, r10_bio)) {
+		/*
+		 * The layout was calculated before waiting for the blocked
+		 * rdev, a reshape might have passed this bio in the
+		 * meantime. If the write still goes to the old location, the
+		 * new location will never get this write, and the write will
+		 * be lost after the reshape is done.
+		 */
+		allow_barrier(conf);
+		goto retry;
+	}
 
 	max_sectors = r10_bio->sectors;
 
-- 
2.25.1

