Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490750;
	b=Zy6QdSxNiaaQzeltHbYnWa2+J1uaO9Edm4CpO+Ofcu7rSATv8quw0j3H79PLvoiYwHOZ
	 9XEFcVgYipY9oKKrMprkOB9eomJAjCU5A8gkNtHD11WXAKTs83pO5aKOJaxkwFnTpwSFO
	 E173dmBbglBfwJzIaVIqrVMx+eHqvs66DM/bE+sO9WfpZojIslHGzfzVUX2ibmJfRfFvA
	 WRUJA7SHlAi5uEaXLsCXogGl7BK008nhbqKIrcyHxznexc5LweVbpX+BCC7xqAFZnN/ir
	 4DDMgJ4+E+10tG0cYdBh5ooHq9bypFY+LTI8rFkAxfJrq/D9dYwX3fzUUcS4kx7lbQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490750;
	h=DMARC-Filter:DKIM-Signature:Subject:Mime-Version:X-Mailer:To:Cc:From:
	 Date:X-Original-From:In-Reply-To:References:Content-Type:Message-Id:
	 Content-Transfer-Encoding:X-Lms-Return-Path;
	bh=UM9THTZuCQsXYMyiopIGADQ4U+CZAIq3u95RpCZYA2E=;
	b=oV5XkeuIflFiaV1Im875nXhNmv7V0DbaIrPMcj0KtIEctj2FXbHaRnwBrc7rE/uBamwD
	 bU1u4DC/+WBMeErwVo08BSTVGmb89ePJSnKb5wqDeCr1I5o2F18EoCfDgF/yUCO9jh14z
	 zg1nPfhbn1RQQNY67vY00+XIQypP2BDCKH4T8JulntJX4Roj3GWBWE/hh8PrhnE90LcJ/
	 cYp2iHQ0yAboEBZBB0wBXbepUGQAloCCBgRXjc7XPMAYG0G6/6wRiL5pEHd/KL1XMBbR0
	 Bvi7dknc17KKNKsU30QRdkkpIEIDzA82jCrkC+/sUg7z3kkF1GTmrpLCCL6RO476jTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="N6PiN5/4";
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225DB606A32C
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 06:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225DB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=N6PiN5/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797490745; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=UM9THTZuCQsXYMyiopIGADQ4U+CZAIq3u95RpCZYA2E=;
 b=N6PiN5/4Ow6kBoP17/s7jlIF6jVcPjcSFC2ziaVM+bQ/5nJnBHMhP40WFVvYnQLTJ0oytA
 uKk0iHAZ6j8cI+iy0tvcBtf70joeSKL1j4NCMdHRI+fiLiiPa0jfNWmU7+BT9hub/q572z
 L2tgu46tAUCdJFXtjwKTQKUydlI0CfcWu9GGWR2GmAED9U+My2XSD6Telodq3joonKvNk/
 m+TRVP0WpTsyzUI/Qp9FStAveuLsNoMH465omIiZRuhG9J1MtCHjJ2ot/qt/r/7+3H2fZV
 4Z0aoNxJ8Y52h2MD+Xam9MvHy/70mPcwyhYu4WZH5BKUK1dMRDC4d+TyDYKfNg==
Subject: [PATCH v2 1/3] block: fall back to IRQ queue when poll tag allocation would sleep
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Jens Axboe" <axboe@kernel.dk>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, <linux-raid@vger.kernel.org>, 
	<linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Thu, 17 Dec 2026 06:58:37 +0000
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
In-Reply-To: <20261217065839.3994629-1-changfengnan@bytedance.com>
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261217065839.3994629-2-changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b238837+08351c+vger.kernel.org+changfengnan@bytedance.com>

A bio submitted with REQ_POLLED but without REQ_NOWAIT can sleep in
blk_mq_get_tag() when all tags on the HCTX_TYPE_POLL hardware queue are
in use. For example, since commit 47f28b493daf ("iomap: don't make
REQ_POLLED imply REQ_NOWAIT"), fs/iomap/direct-io.c sets REQ_POLLED
without REQ_NOWAIT on general direct I/O writes because filesystem
writes are not idempotent (only __iomap_dio_read_simple() sets
REQ_NOWAIT). When the submitter is also the sole poller of those
in-flight polled requests (such as io_uring IOPOLL over XFS/iomap or
filesystems on dm-stripe), sleeping for a poll-queue tag self-deadlocks
until the block layer request timeout fires.

Reproducer (without MD):
  # modprobe null_blk queue_mode=2 poll_queues=1 \
      hw_queue_depth=64 memory_backed=1
  # mkfs.xfs /dev/nullb0 && mount /dev/nullb0 /mnt
  fio --ioengine=io_uring --hipri=1 --direct=1 --filename=/mnt/file \
      --rw=randwrite --bs=16k --iodepth=128 --size=64M --number_ios=256
Without this patch, fio stalls until the block-layer request timeout
fires (30s).

Avoid sleeping on a poll-queue tag inside blk_mq_get_new_requests()
after rq_qos_throttle(): extract the request allocation setup into
__blk_mq_get_new_requests(), try the poll-queue allocation with
BLK_MQ_REQ_NOWAIT first, and if no poll tag is immediately available,
clear REQ_POLLED and retry on an IRQ hardware queue with plug = NULL
(so nr_tags stays 1 and we do not cache IRQ requests in plug->cached_rqs
that subsequent REQ_POLLED bios in the same batch cannot reuse).

An alternative is to flush the plug and poll HCTX_TYPE_POLL inside
blk_mq_get_tag() instead of sleeping. That would keep overflow I/O
polled and also cover BLK_MQ_F_TAG_HCTX_SHARED tagsets, but it would
invoke driver ->poll() (including paths that take sleeping locks such as
lock_sock() in nvme_tcp_poll()) and unrelated bio_endio() callbacks from
arbitrary submit_bio() contexts while callers may hold filesystem locks,
and would either spin or pay jiffy-scale timeout latency when hardware
completions are not yet ready. Falling back to an IRQ queue avoids
completion reentrancy in the submission path and dispatches without
jiffy-scale stalls when IRQ tags are available.

Known limitations:
- On BLK_MQ_F_TAG_HCTX_SHARED tagsets (e.g. SCSI HBAs with host_tagset
  and mq_poll), poll and IRQ queues share one tag bitmap. We keep
  shared-tagset polling enabled here; if all shared tags are occupied by
  requests that nobody else will poll, the IRQ fallback still waits on
  the same bitmap.
- When an I/O scheduler is attached, elevator limit_depth() may cap
  shallow_depth and trigger IRQ fallback while tags are still free.
- This addresses tag-allocation deadlocks only and does not alter
  rq_qos_throttle() (wbt skips REQ_SYNC|REQ_IDLE O_DIRECT writes;
  iolatency/iocost throttling still precedes tag allocation).

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-mq.c | 50 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 14 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c2..2f293af966344 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3036,24 +3036,17 @@ static bool blk_mq_attempt_bio_merge(struct request_queue *q,
 	return false;
 }
 
-static struct request *blk_mq_get_new_requests(struct request_queue *q,
-					       struct blk_plug *plug,
-					       struct bio *bio)
+static struct request *__blk_mq_get_new_requests(struct request_queue *q,
+						 struct blk_plug *plug,
+						 blk_opf_t opf,
+						 blk_mq_req_flags_t flags)
 {
 	struct blk_mq_alloc_data data = {
 		.q		= q,
-		.flags		= 0,
-		.shallow_depth	= 0,
-		.cmd_flags	= bio->bi_opf,
-		.rq_flags	= 0,
+		.flags		= flags,
+		.cmd_flags	= opf,
 		.nr_tags	= 1,
-		.cached_rqs	= NULL,
-		.ctx		= NULL,
-		.hctx		= NULL
 	};
-	struct request *rq;
-
-	rq_qos_throttle(q, bio);
 
 	if (plug) {
 		data.nr_tags = plug->nr_ios;
@@ -3061,7 +3054,36 @@ static struct request *blk_mq_get_new_requests(struct request_queue *q,
 		data.cached_rqs = &plug->cached_rqs;
 	}
 
-	rq = __blk_mq_alloc_requests(&data);
+	return __blk_mq_alloc_requests(&data);
+}
+
+static struct request *blk_mq_get_new_requests(struct request_queue *q,
+					       struct blk_plug *plug,
+					       struct bio *bio)
+{
+	struct request *rq;
+
+	rq_qos_throttle(q, bio);
+
+	if ((bio->bi_opf & (REQ_POLLED | REQ_NOWAIT)) == REQ_POLLED) {
+		rq = __blk_mq_get_new_requests(q, plug, bio->bi_opf,
+					       BLK_MQ_REQ_NOWAIT);
+		if (likely(rq))
+			return rq;
+
+		/*
+		 * Never sleep waiting for a poll-queue tag: the submitter may
+		 * also be the sole poller (e.g. io_uring IOPOLL over iomap or
+		 * stacked bio-based drivers such as dm). Fall back to an
+		 * IRQ-driven queue without plug batching so we do not cache
+		 * IRQ requests in plug->cached_rqs that subsequent REQ_POLLED
+		 * bios in the batch cannot reuse.
+		 */
+		bio_clear_polled(bio);
+		plug = NULL;
+	}
+
+	rq = __blk_mq_get_new_requests(q, plug, bio->bi_opf, 0);
 	if (unlikely(!rq))
 		rq_qos_cleanup(q, bio);
 	return rq;
-- 
2.39.5
