Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194695;
	b=pA3DlwhpmNSujdh9iZhUf5S42d91XWZSUKnT37Y3Iu5vHU1XXaJ/wWP9EAzO0zzBfbB+
	 kGHQsgaW48uRHpQ/UBaKi6z9uptA1E/tyTph2AyD3xxaA2biZ1VpXR3YwefaQFlZ0n+zP
	 nzpxfqa1IGmBOmgzkoUn3E9cCJ1ks+5CtyBsXGb0xrXqsDbcqGA4Oi+6II4HTVkaWTajJ
	 4nZ9EoBVNlzzTRus9qmjjuNiU0zL2LAZZ+dprvI1f/JKrV+VbfchF1qhtuBMvubHPGWoH
	 MmwzxZFnCiC7NVNDqcvHja6XTvEsZIcuLS24dm8YWBiiZibJHi2nn2HgcLF+NAH0nwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SZtKS5WryLJJtPHug0gyvMWGodb27uwllwa7/UNWh+w=;
	b=WHtt8b/NuRkhgePjEOAha7OLqojSmGrtWmZ5UiDVQSHFq5GQ5AVe8OCYphBVRyHpQkzm
	 f1t56Qnt/bGM04OE6UG7mb4C84BMavQJgvHHqeVZE6wpVD2tgnqHzQKq9RV4avNHigWmf
	 Ge2RFgzWwaYaLnD5CRMawGuLgtSk54TndG4sb148tmH4Ts49mDlKK+N8EalAmYKLUC5Cy
	 Grurx76ZjwgmdrIulD6X4/Es5XBY9fMwhr/Q9sYpcqmTOwW/+VJb7eI4uGM+KSb/nymCz
	 A3VxX35f+EUlrK7WZUiY4g20V1J8XkWeUXabk3jwIrR72P+ikL2o+z9UTKh4S/SFuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fGPG8UfF;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E5B606A320;
	Fri, 25 Dec 2026 10:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fGPG8UfF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=SZ
	tKS5WryLJJtPHug0gyvMWGodb27uwllwa7/UNWh+w=; b=fGPG8UfFtPhHeGSqXF
	78L2PRqUcIjoCDM6ujlJu81EjOZY3pzI7StAr60FeJrCqpdEy+oCBud2nFINeAIr
	2HVoDByjtJ5dIcibAzdNFMpbt5EFq4rEUXPIzhB95kPPTkv6/5cjb6+TiwEc4g3z
	NwZc3KSu+xupPjJijqXsllUkc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD376PvRS5rZ4elNw--.61969S5;
	Fri, 25 Dec 2026 18:31:14 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 14/14] md/raid10: release the barrier while waiting for reshape metadata
Date: Fri, 25 Dec 2026 18:30:56 +0800
Message-Id: <20261225103056.825906-4-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225103056.825906-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
 <20261225103056.825906-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgD376PvRS5rZ4elNw--.61969S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7tryDAFWxCrWxuFyDKr1rZwb_yoW8Kr47p3
	y7tFyYyrn8G39Iqan2ya48CF1rZ3y8KrWakr47Ka4DZwnIqFWxGFW5JrWjk34qvrZ3JF15
	XF4Yk3y7u3W09FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jduc_UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hLzomsuRfJRuAAA3G

From: Li Youhong <liyouhong@kylinos.cn>

raid10_write_request() updates mddev->reshape_position and waits for the
superblock, before a write is issued to the data that is moved by
reshape but not checkpointed yet. The barrier is held during the wait,
so the write IO holds the reference of conf->nr_pending.

raid10d writes the superblock, but it can't do that while it waits in
freeze_array() for conf->nr_pending to drop. That is the case when it
handles a read error at the same time:

1) Write IO is waiting for the superblock, holding the reference of
   conf->nr_pending;
2) raid10d is waiting in freeze_array(), and can't update the
   metadata.

Fix this problem by releasing the barrier while waiting for the
superblock. After the wait, reshape can have made progress, and for a
clustered array, another node can have started resyncing the range of
the bio. So the write IO takes the barrier again, updates
conf->reshape_safe, and starts again from the beginning of
raid10_write_request().

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 4b5c2bda11b6..d3e715c5302b 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1384,10 +1384,25 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 		md_wakeup_thread(mddev->thread);
 		mddev_add_trace_msg(conf->mddev,
 			"raid10 wait reshape metadata");
+		/*
+		 * Release the barrier while waiting for the superblock.
+		 * raid10d writes the superblock, and it can't do that while
+		 * it waits in freeze_array() for conf->nr_pending to drop,
+		 * for example when it handles a read error.
+		 */
+		allow_barrier(conf);
 		wait_event(mddev->sb_wait,
 			   !test_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags));
-
+		wait_barrier(conf);
 		conf->reshape_safe = mddev->reshape_position;
+
+		/*
+		 * Reshape can make progress while the barrier is released,
+		 * and for a clustered array, another node can start
+		 * resyncing the range of the bio. Start again.
+		 */
+		allow_barrier(conf);
+		goto retry;
 	}
 
 	/* first select target devices under rcu_lock and

