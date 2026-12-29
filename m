Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511107;
	b=riNc4OexF0jboyg7kRtcMkTiNPc1+jwMJqG7WJqYp+q/a0q4j5aKqsjemulHJNnx/80V
	 o+m9nNffM0XeqS0CLezpKZrgcBUqwPBLLSujHOmyzH0Ebm8Xz5k1/DEkYOP8xubU/XmUd
	 h7qPBYNkqjx08ly7zN/Xtpu9dwoHjunjCJAFWuAtZrJ1VFWYSCE/Py3fiv0Fl3ALlipWJ
	 mWNbIn48R47i9ZVKF/UcLYFHc/xQwZFkkQ0tXkotEKan58o3FmDb7h2YNG+P3Z+BuY9sh
	 Cy/ReP9R5tWYFVXtJpp7aCcjC3K8CJYARARNmui+em5Rr/AThOWdHVuvsvqbEqDCc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511107;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vhJcz7DC1uqf2b162O8vWU6Ffkhc5/0lZWg15694zVY=;
	b=wMbs454M6l6Onv1/WV0tnemZTWZ5Pjq7B5ppLbuF53ySKGjoDjgmabsCUxUtMT8kXtNn
	 xrqGcjWS2wb4QJ3cD81c+5pcsAxBgk7RxTw20NJcAFuQRHWDaYD3P6UsdRwYi3eA2NmO0
	 bpLGbyvUw81Q3BqxWS/l9udrTPzLnrjp7jYr04TrjjqQtAgL4vJQ+jcLeKChuih8EQ8kc
	 U6kAQ0CGwUCLOhttlsPjjy8BRdrUv+6RAhkyVj5EQKr2hVK1EXOR1DQgB8k/dTktwF4m5
	 Bmd+BjuUN2yUQlZGfNE5Lu5MuPkRXX3zJvHed0KdworiUEK7a0kYWfRPLP8BTAdAc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SJq9CQ+t;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D13606A31F;
	Tue, 29 Dec 2026 02:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SJq9CQ+t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vh
	Jcz7DC1uqf2b162O8vWU6Ffkhc5/0lZWg15694zVY=; b=SJq9CQ+tNE8Q5Nq70i
	F4qJYH4pG+dbxJO+ANJ1FhMeGiBes/p+O/dy4XtkFJuD2ufxN6LEhlQEmq0KYMGD
	PcruNg5ZoovxYWE+MHFYkovJ0chEOGfU26tCZxb6d3omBdct6i1oS8tKhEQ4Z43J
	uwXndTvy6WXCjSj3UqfNWHvdg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_+vhGTNrS0zQTA--.44264S5;
	Tue, 29 Dec 2026 10:24:36 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 14/14] md/raid10: release the barrier while waiting for reshape metadata
Date: Tue, 29 Dec 2026 10:24:32 +0800
Message-Id: <20261229022432.3438712-4-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229021733.3418651-1-dayou5941@163.com>
References: <20261229021733.3418651-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3_+vhGTNrS0zQTA--.44264S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4UWryDCr1DKry5GF4UArb_yoW5CryDp3
	yxtFn8tryqkrZ0gr4vka4jkFyru34jgrWayrWvga1UZwn3tFWxCFy5Wry5JrWqvFZ3Aw45
	Xa1Yyay7u3Wv9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jdXo7UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gQn1WszGeQOYgAA3h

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
the bio. So the write IO takes the barrier again, updates
conf->reshape_safe, and starts again from the beginning of
raid10_write_request().

This was reproduced with a raid10 array during a data offset reshape,
with read errors being handled all the time: a write IO, or the
reshape thread at its checkpoint, waited for the superblock while
raid10d waited in freeze_array(), and the array stopped responding.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Fixes: 2953079c692d ("md: separate flags for superblock changes")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 1787641c706f..934de180c198 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1378,10 +1378,14 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 		md_wakeup_thread(mddev->thread);
 		mddev_add_trace_msg(conf->mddev,
 			"raid10 wait reshape metadata");
+		allow_barrier(conf);
 		wait_event(mddev->sb_wait,
 			   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags));
-
+		wait_barrier(conf);
 		conf->reshape_safe = mddev->reshape_position;
+
+		allow_barrier(conf);
+		goto retry;
 	}
 
 	/* first select target devices under rcu_lock and
@@ -4724,8 +4728,10 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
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

