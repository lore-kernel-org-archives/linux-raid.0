Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418152;
	b=ttNW8xQau1FKkYR5EIVOj1PdLWMcT57ly2Z8IHKajeXFYhZPl9P/lTZ5cOIk3bQNfZTs
	 Tw0ZRHPM/ykqBveWE7nr73GeKFxb1uQbV+YoV0XLzBrrfBJ0FvkxVv7FFREfWgiIW1DfH
	 KGA36t8Hkxb4F2HdAH507gyWXbIFKljsWp6eJov8jrfCOVgly61R0kEf9RWUhwT9jYktK
	 Hbd+94X7zVPlan7aXj7Zhi8Oi29mRbkSYF122UsWmZkXYAgMw3U84z6UilSkWcmnlXDVp
	 EuQvlfIEKQkJKiiW75OLpHuie5Ws2zs+XK0DZYgfiJVm3WwXnVjJidtl20WIZOonUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
	b=o4TaRCJm6j4C8HOa1NXL5uiiCF8GwfAfeqyd8IZKw/kq2ss02v655sywJV1aBSHTGxjQ
	 RVcQMlKSJnKPoLPnXUCvkTySObvQiOx3rL6lORK58DdYC062r8dJv/JFkPy2Ocv80/zVU
	 gPs5MhJfkTIFxzMKLtWOqBdak3LmJkm+U7nzsg++Hlwn/fVxOoa/j4A97vW7YKyI16WTF
	 3wbFPtdkSLbH6ngrKXPK+WmyINV+bs2Y3Pqw7yWabJ0+r3RvBGzBdAH7npAJcFZZmkzeB
	 fl2Q497LZgQGuCqYhKI4Bs3zcM3t4HZY/W139W/pGVeYED1ZU2r2x2bbkdguWkQ9UYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SRedmjY6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7553606A324
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 10:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7553606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SRedmjY6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a8eed31158so95638f8f.1
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 02:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418150; x=1798022950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
        b=SRedmjY6R8KKWuLTlo10gfekmo8/gEICIc1zUIR3IgULvMRwrIzfHhZ3F3f9tJcFU9
         InMxn5paMr5TAJ9o4CCk8duehJXzehUFLImS7Be+0FmtYg/xb6pCG9Iw7P4wFg+79RfZ
         LvudU0yNyj06gMI3x5igMjN4Wp0Y6LY9OASrnXZs7hZEVahnk6WikA8fuitXWAvzbLzj
         v272n4na27F++HE3ARPvMq6pI+C9npKvtQIOGASqIG2vr3apbkcrBOihsOI/OmmgyfdE
         JXwL1mHQlATaA8D+AKRjhAFwikmR2AZfRmD/7V/DK5oIEXMjmj+MZL7WBv939ovw7bqH
         bjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418150; x=1798022950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GI2KOX/IHIQpfmo05OZtT4yLWPDWBD/8WZJu1uVdOdk=;
        b=XcuaLXbZ9kBIzE8rkAsRqpnbT/0eZ9SsINLdj0TEeGbTeiUOKA7e3ifCLu1nlwrg5a
         qmH9CZmVKbAis2mRZPg8HaWr1zcJMQIy4MBHJAX9Ci67jPjPzkV2qliC9xs6dswJCEZ8
         HFtlEM/9MNa/xBjtyHBuEYvTgWQUXa5jm0aGJ2DM8QN2fByXcl1spPCYznOBwv3Z/9ni
         JElXARP4zbNbthh0rY9u+9rtRU+AkrWROa0chIxLi/AXDh+rhIR/ESyg43tLJxKyBrsb
         SSzOZTy58NvqPN8mRQ44j0aJzSfR8tchN3PJ3Z33hwG0EjexWkCec5liZ0/yTC2FzsyR
         pXkA==
X-Forwarded-Encrypted: i=1; AL+hErEYua514mQ+5yY4HSJ+ui8lcO3ASxzgsa100zrAxxBEOJNAhKJcBWr5O/pGaaZkOjp52zfPGQhapOJC@vger.kernel.org
X-Gm-Message-State: AB4q+uFaEAYtJZwsdCywbY+E2AjmcFksplh58t498DM0qEDs4POT0qzz
	YSufBMINEV9a9qLM9wQ4wa7FMfjhJ+Y2Qa35cMs5cF/4Y+tVTrBfDz4GKgV04QEM5tAkgtpYFSm
	N0MoYrMY=
X-Gm-Gg: AZFdTZfOiMahsieh6vEM0FJz5rTTH6HRHtIgJBLuWVEul9YGLTek87pBwEbHxyYLN3S
	Ne2sF4/K5XaS6JajGhHa2uLYCICug8RaHASDZPhqt0yJ18dD+W/ufYHVSvWsujyZWDkS853RHZ1
	vQdWJ+ekk1nOInJM/XqyHF8x7JOoOJamxAn43cufh9yDQ9ewc27Y2GoVR6sK88oG6zMflrJTeoe
	lB+r1VDWza0ifWDw564Z4mT9uL5N1OJMIIwrcJECtyI/gl/gOupjud6lJ8POp8RxW4AdcJ0Kn1N
	C3PmvaLPCuBDYltLw3a6b5EtbqyaqaeC5R9IKG0TKSqpfKryztjLGgLOBF9bSruTVzkVk5m0Ipr
	IOPye04fk+KCZF29eKOS1GdxUsvip4c8erku6DAVH2SWQtisUCN90JRS8JaqdYJbuoVjLtfg3Mm
	qb6EblXFiWAFtDK57fDe/609wEfxn3grDgyDXL+AI8F/iXb1bDmNqXtYGbIwwKjowDMDKUeo3ed
	vNwAx9/mr0z5Z/zFCo5tFzlgtGVKNy1wkQnuqzNYwEp2wZonVj3GGfNkHrBMsxoe0XoX+XQURH9
	aVeWh+cvG73aS8Py+RoGPxBEsKrAwyPwGoPWff5SiKg4XbsSiBF14DSqQXKoFLkn4QQOPL13aWI
	rCjbLKgapB7uA3ValNrUY
X-Received: by 2002:a05:6000:2b84:b0:4eb:424c:e37b with SMTP id ffacd0b85a97d-4eb424ce49emr330105f8f.3.1797418150104;
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
Date: Wed, 16 Dec 2026 11:49:07 +0100
Message-ID: <20261216104908.609655-2-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216104908.609655-1-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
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

From: Jack Wang <jinpu.wang@cloud.ionos.com>

queue_attr_store() freezes the queue under q->limits_lock. For md this can
deadlock: a bio parked while the array is suspended still holds a
q_usage_counter reference, so the freeze waits for it, while the suspender
waits for reconfig_mutex held by md_start_sync(), which waits for
q->limits_lock.

Add optional ->suspend() and ->resume() block_device_operations. When
present, queue_attr_store() and the integrity flag_store() suspend the disk
before taking q->limits_lock and commit the limits without freezing the
queue. Other disks behave as before.

Fixes: c99f66e4084a ("block: fix queue freeze vs limits lock order in sysfs store methods")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Jack Wang <jinpu.wang@cloud.ionos.com>
---
 block/blk-integrity.c  | 10 ++++++++--
 block/blk-sysfs.c      | 19 +++++++++++++------
 block/blk.h            | 21 +++++++++++++++++++++
 include/linux/blkdev.h |  7 +++++++
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 964eebbee14d..b449e7c04eea 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -226,7 +226,8 @@ EXPORT_SYMBOL_GPL(blk_integrity_profile_name);
 static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 		unsigned char flag)
 {
-	struct request_queue *q = dev_to_disk(dev)->queue;
+	struct gendisk *disk = dev_to_disk(dev);
+	struct request_queue *q = disk->queue;
 	struct queue_limits lim;
 	unsigned long val;
 	int err;
@@ -235,6 +236,10 @@ static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 	if (err)
 		return err;
 
+	err = blk_disk_suspend(disk);
+	if (err)
+		return err;
+
 	/* note that the flags are inverted vs the values in the sysfs files */
 	lim = queue_limits_start_update(q);
 	if (val)
@@ -242,7 +247,8 @@ static ssize_t flag_store(struct device *dev, const char *page, size_t count,
 	else
 		lim.integrity.flags |= flag;
 
-	err = queue_limits_commit_update_frozen(q, &lim);
+	err = blk_disk_commit_limits(disk, &lim);
+	blk_disk_resume(disk);
 	if (err)
 		return err;
 	return count;
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..3cbe36d04699 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -887,20 +887,27 @@ queue_attr_store(struct kobject *kobj, struct attribute *attr,
 		return -EIO;
 
 	if (entry->store_limit) {
+		struct queue_limits lim;
 		ssize_t res;
 
-		struct queue_limits lim = queue_limits_start_update(q);
+		res = blk_disk_suspend(disk);
+		if (res)
+			return res;
+
+		lim = queue_limits_start_update(q);
 
 		res = entry->store_limit(disk, page, length, &lim);
 		if (res < 0) {
 			queue_limits_cancel_update(q);
-			return res;
+			goto out_resume;
 		}
 
-		res = queue_limits_commit_update_frozen(q, &lim);
-		if (res)
-			return res;
-		return length;
+		res = blk_disk_commit_limits(disk, &lim);
+		if (!res)
+			res = length;
+out_resume:
+		blk_disk_resume(disk);
+		return res;
 	}
 
 	return entry->store(disk, page, length);
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..6d3fe6b4abbc 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -663,6 +663,27 @@ void drop_partition(struct block_device *part);
 
 void bdev_set_nr_sectors(struct block_device *bdev, sector_t sectors);
 
+/* Suspend before queue_limits_start_update(), never under q->limits_lock. */
+static inline int blk_disk_suspend(struct gendisk *disk)
+{
+	return disk->fops->suspend ? disk->fops->suspend(disk) : 0;
+}
+
+static inline void blk_disk_resume(struct gendisk *disk)
+{
+	if (disk->fops->suspend)
+		disk->fops->resume(disk);
+}
+
+static inline int blk_disk_commit_limits(struct gendisk *disk,
+					 struct queue_limits *lim)
+	__releases(&disk->queue->limits_lock)
+{
+	if (disk->fops->suspend)
+		return queue_limits_commit_update(disk->queue, lim);
+	return queue_limits_commit_update_frozen(disk->queue, lim);
+}
+
 struct gendisk *__alloc_disk_node(struct request_queue *q, int node_id,
 		struct lock_class_key *lkclass);
 struct request_queue *blk_alloc_queue(struct queue_limits *lim, int node_id);
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..47533b4e7a2e 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1599,6 +1599,13 @@ struct block_device_operations {
 			enum blk_unique_id id_type);
 	int (*init_dma_buf_io_ctx)(struct block_device *,
 				   struct dma_buf_io_ctx *);
+	/*
+	 * Optional, for bio based drivers that cannot be frozen under
+	 * q->limits_lock: stop I/O around a sysfs limits update.  Called
+	 * before q->limits_lock is taken, with no queue frozen.
+	 */
+	int (*suspend)(struct gendisk *disk);
+	void (*resume)(struct gendisk *disk);
 	struct module *owner;
 	const struct pr_ops *pr_ops;
 
-- 
2.53.0

