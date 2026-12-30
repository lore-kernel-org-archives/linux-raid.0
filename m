Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624864;
	b=eak1cudgLBx6AEbX6yr3aHo0UjxX2nmTfBinhVYh6TATcGNzadBboX6WUBuvzEY74SMJ
	 j1YcoT2KZ/i+9SlU6OCR7caiztRpMI0GHiss8TLq69K0Yledros/fWZu1/Sc33hTFyHot
	 J+pKOIUYoRA8lLOVQwI8tl6rGBy8HoVG2UaeTjaSes/xUXAgx8GS6oOnAxJB1PesvOnyd
	 jlBeE70BDs4sCF/6AlXMtvZhzvnh9qp8lQ5yOGPpxaINkacYVZkaz41JHTkRZsrHyrIZt
	 tqKXffJBLAaAuM5SzkWPcRG4vez/vn2duZF9Yag0WdqIr4QVj+Z9gm/ksL1Qj/RGheA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624864;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HaRvkLhK5hNtQUsyomKqlYKessjQUisHzs9RQN4jYBI=;
	b=JQmvmk4hWtzfG6fypP4XEebQ1znK5mw9eS8p6ROXKyqY7pcf9Fnfkslf20in62vWVHoJ
	 PcecTV2tUHxlXOOnb9hme5ihdGV0VH01ARmfbEuukW0hzlwxIdHT1f9VKBpmuRdQ8lu9j
	 lV7IrlXyCAU3a3/p5yvBAGahnZCqRZHx/SKzC/wFHDJnWOALpzI2ACzbCkPqg/hm0E71w
	 mdgF1vdm80zgTZAFYtCbssMvefhDeBUAx9dMyY2eeM8t4comXReVTEgnN1sSXFHqOTUkv
	 gfR73emorWlY3XITtj5TrwkLj5c2g4meUHoOgyQU5d+i/EF1flTxj7VdWZtDusOHdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GwU22Lf9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A6D606A690;
	Wed, 30 Dec 2026 10:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A6D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GwU22Lf9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ha
	RvkLhK5hNtQUsyomKqlYKessjQUisHzs9RQN4jYBI=; b=GwU22Lf9NptFTl9y64
	U4KI7KcGN5Ifz40tjAL/pOyvBgMHNyRqE6CbY21TWt634w8kIosQlIjYnd2V1+Bf
	PrFGWxxCLVzxVw9KScUolWF/A6ObIP639ubOp8YXy6/yBahuVdwYL0xsvekK3LN4
	HuhNwGeUoMPestnSgtUMf6hRc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P7lN1jRr81pASA--.40861S5;
	Wed, 30 Dec 2026 18:00:48 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: linux-raid@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 14/14] md/raid10: release the barrier while waiting for reshape metadata
Date: Wed, 30 Dec 2026 18:00:44 +0800
Message-Id: <20261230100044.814590-4-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230095643.801655-1-dayou5941@163.com>
References: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3P7lN1jRr81pASA--.40861S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4UWryDCr1DKry5GF4UArb_yoWrAF4Dp3
	yftFn8tryDK39Iqw48ta4jkFyF9aykJryaywnrXw4UAwnxtrWIyFy5WryDtrWDZFZ5Zr4Y
	qa1UZFWUCF109aUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jA8nrUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hCxYGs01lCxGQAA3u

From: Li Youhong <liyouhong@kylinos.cn>

raid10_write_request() updates mddev->reshape_position and waits for the
superblock, before a write is issued to the data that is moved by
reshape but not checkpointed yet. The barrier is held during the wait,
so the write IO holds the reference of conf->nr_pending.

reshape_request() does the same when it checkpoints the reshape
progress: it takes the barrier, updates mddev->reshape_position, and
waits for the superblock with the reference of conf->nr_pending held.

raid10d writes the superblock, but it can't do that while it waits in
freeze_array() for conf->nr_pending to drop. That is the case when it
handles a read error at the same time:

1) The write IO, or the reshape thread, is waiting for the superblock
   and holds the reference of conf->nr_pending;
2) raid10d is waiting in freeze_array(), and can't update the
   metadata.

Fix this problem by releasing the barrier while waiting for the
superblock, in both raid10_write_request() and reshape_request().

For a write IO, reshape can have made progress after the wait, and for
a clustered array, another node can have started resyncing the range of
the bio. So the write IO takes the barrier again, moves
conf->reshape_safe to the position that it asked for, and starts
again from the beginning of raid10_write_request().

This was reproduced with a raid10 array during a data offset reshape,
with read errors being handled all the time: a write IO, or the
reshape thread at its checkpoint, waited for the superblock while
raid10d waited in freeze_array(), and the array stopped responding.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 9380e60b8584..6a55f60c1843 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1363,6 +1363,7 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	int i, k;
 	sector_t sectors;
 	int max_sectors;
+	sector_t reshape_position;
 	bool atomic = bio->bi_opf & REQ_ATOMIC;
 
 retry:
@@ -1387,16 +1388,33 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	     : (bio->bi_iter.bi_sector + sectors > conf->reshape_safe &&
 		bio->bi_iter.bi_sector < conf->reshape_progress))) {
 		/* Need to update reshape_position in metadata */
-		mddev->reshape_position = conf->reshape_progress;
+		reshape_position = conf->reshape_progress;
+		mddev->reshape_position = reshape_position;
 		set_mask_bits(&mddev->sb_flags, 0,
 			      BIT(MD_SB_CHANGE_DEVS) | BIT(MD_SB_CHANGE_PENDING));
 		md_wakeup_thread(mddev->thread);
 		mddev_add_trace_msg(conf->mddev,
 			"raid10 wait reshape metadata");
+		allow_barrier(conf);
 		wait_event(mddev->sb_wait,
 			   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags));
+		wait_barrier(conf);
 
-		conf->reshape_safe = mddev->reshape_position;
+		/*
+		 * reshape_position is written now.  reshape_request() can
+		 * have advanced mddev->reshape_position while the barrier
+		 * was released, and that value is not necessarily written
+		 * yet, so only move reshape_safe to the position that this
+		 * write asked for.
+		 */
+		if (conf->reshape_progress != MaxSector &&
+		    (mddev->reshape_backwards
+		     ? reshape_position < conf->reshape_safe
+		     : reshape_position > conf->reshape_safe))
+			conf->reshape_safe = reshape_position;
+
+		allow_barrier(conf);
+		goto retry;
 	}
 
 	/* first select target devices under rcu_lock and
@@ -4738,8 +4756,10 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
 		conf->reshape_checkpoint = jiffies;
 		set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
 		md_wakeup_thread(mddev->thread);
+		allow_barrier(conf);
 		wait_event(mddev->sb_wait, mddev->sb_flags == 0 ||
 			   test_bit(MD_RECOVERY_INTR, &mddev->recovery));
+		wait_barrier(conf);
 		if (test_bit(MD_RECOVERY_INTR, &mddev->recovery)) {
 			allow_barrier(conf);
 			return sectors_done;

