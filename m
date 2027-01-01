Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768752;
	b=JktjWIx5Dy+L5UPh7X8PTz8ENKGFRg3Y+VDSY3VPxa1e2/nhfrq4wI5vefjy4UkCv7jU
	 DhvupV6d5m/DoRjkfUBSRyR56lADrwrO3+LQJWdUZWzEVSuILRaoyMBfEIxQI8ViBArTL
	 wdYyhTqsjxHHNuKHzxVIZO/vaZoOlxYxg6RqbAZg78VFlV22h+MYwxsySl1zKk/hjAdOu
	 hCz3s3vQ9lifrZ/2rkMtXGEhB1SmISjxVzcwO0L31xPa3mLqJpKTna01sVlWaQda2+OLJ
	 /eJRbde5mAtTwooLt9/DBZXj6bjxIw9dP15AqOLfiL5wvQeY/QKxEE6prz4foW0JD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768752;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1t7pUQF3mkaVfc6icKySQx4cB0PdxSaUk32GhYvZT+4=;
	b=XV/ophz+F2huY3eFTodbelZ80QmbbRKsuTXIuGrFPW4uJ/ibdIbTI812oG9SeZ1v2hJK
	 4C834I/bqYN5sge2oLVsxqYos3NFJ9fPBmppNfEK4E6aiecZK7UQEavM1cH6U1Md2qbym
	 7X+iJOiAooTtotcKb13sa0frr8RCLQZe/QlxaW8OSouGrYU9053hY9snKoKbYRakVLhKN
	 C8uqYtM+JPHH+fFiv2/bgvkr8fHKIOKpCKtVRn62VkmcxcK3EycHR/Bt1/G+jyhEEtqnK
	 s0VqvBBsQyzL8EEwhN1JBtxIcyhjbtBqBZK2UzDEq/AwoTo+CzQTPgmZmqh17HktTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gf+wczsE;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3228606A686;
	Fri,  1 Jan 2027 01:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3228606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gf+wczsE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1t
	7pUQF3mkaVfc6icKySQx4cB0PdxSaUk32GhYvZT+4=; b=Gf+wczsE/Ncys43v0D
	3ud7KeRnVpNIJg+q5IIG6cwr/YKwIH40Uv76hxtsqQV3iO8JpvMJjz3i6sfxwB4K
	9ibK6UbaS+uiy7d/a9C7KmWqA+q8D4aqjxJ+msXJF30kTaexrEc8YzIqMq49vZ8Q
	OBz84y2x00r1A52SgCzkFX0zc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S12;
	Fri, 01 Jan 2027 09:58:55 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 10/12] md/raid10: fix lost write for write IO that waits for blocked rdev
Date: Fri,  1 Jan 2027 09:58:35 +0800
Message-Id: <20270101015837.38477-11-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101015837.38477-1-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S12
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW8CryxXw48GF48Kw1kuFg_yoW5KF4kp3
	9IgF15tFWDKr1Fqa1DJF4DW3s0k348trW2yrW7Kw17t3yfJrZ7KFnYqrWYkryjvFZ3urs8
	Xrs0yrW7CFWqyFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcOzsUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3R-BcGs3CF8dcQAA3U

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
index 45affad2b936..7ef6dbcadfdc 100644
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
@@ -1320,9 +1320,13 @@ static void wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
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
@@ -1334,6 +1338,7 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	int max_sectors;
 	bool atomic = bio->bi_opf & REQ_ATOMIC;
 
+retry:
 	if ((mddev_is_clustered(mddev) &&
 	     mddev->cluster_ops->area_resyncing(mddev, WRITE,
 						bio->bi_iter.bi_sector,
@@ -1380,7 +1385,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	r10_bio->read_slot = -1; /* make sure repl_bio gets freed */
 	raid10_find_phys(conf, r10_bio);
 
-	wait_blocked_dev(mddev, r10_bio);
+	if (wait_blocked_dev(mddev, r10_bio))
+		goto retry;
 
 	max_sectors = r10_bio->sectors;
 

