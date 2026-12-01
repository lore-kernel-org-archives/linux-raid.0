Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091475;
	b=bi/c38bZBU4O1FJWRaxIk696Tki7iouCmqTwoIEYVl6/KeycnJAvV2v8ZcNfXNbShZOW
	 ufCWtAxzzLE8oEcC7wcVscinBJHvG7L6+SiM1/U0wst0H9FaVwd7n8l2pWChl3kG3KWG4
	 PDmIXP4rJ+BS3UQpG6KaHvBtBGMrt/pZemMlkC3XeY8XeCMFu2ilajy6JFM4MbNy+AgOO
	 uTb+U1BoU+9QQgHDe28GAV13xyFD7PZ5gSZVtrlcp8CnTyvc/7TnSUU+K4lTK1tv8UHRE
	 /4/zcnvPuZjsvdObjXSOVHvpaEN5GF6PbBNMki5t5BlbhOyptui/AUlpz0bnfBSA+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091475;
	h=DMARC-Filter:DKIM-Signature:To:From:X-Original-From:X-Mailer:
	 X-Lms-Return-Path:Content-Type:Cc:Subject:Date:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:References:In-Reply-To;
	bh=9p30k5Io55IKojWcoWckC8WHgTEq9189/kRpFR4Sbm0=;
	b=NcjcOKqQhnfj8Rxg36q89KT+QpcoFkf+U/YQ2Wdzl7KMllPCCZKTryCmSX4JqEmMTPZ7
	 DyhP/w+mGEVuOBviD86JhAfRb0y+Xe/ksjGPrYUHqTHBgTxhi5arPRhFczTO5igk3KxwL
	 jMUo0paaz0IrnTahWgbZBMF66OT9pDwBtB83vde2ZkW2ktObjJpUKbh7DLKOIMlcKKAOa
	 VSTEBHRckCVeQ+72w6VnIjmKZ0kqJ+k0UtkPj4duShX/3AA+72VP4nbmOY4klFXATzUCp
	 F5TOVr2HM7CIqsX/QmF6SxGLHUOf8T5dbBgTqfc6xtIe1+YgkcPnLoYL2WSup8VyIYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LLByKDX9;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43986606A31A
	for <linux-raid@vger.kernel.org>; Tue,  1 Dec 2026 02:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43986606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LLByKDX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796091469; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=9p30k5Io55IKojWcoWckC8WHgTEq9189/kRpFR4Sbm0=;
 b=LLByKDX9I7Ssil/v2c/wiN0hty2dn/HVSwLLk/fMA5WcTpqRdOTV2wwu+fPtjEEkXJGxmc
 wN+5Ngs8xJruz8wsi/Fb5p+JVcE/AebvixOMmgLUDPkmQVa9ktmbCQylohAslZHspEBWHs
 VORpvxOSXXmmNv+25Y0Pjd1FqyV2/jv3vYbJIGSJSlY3LYVb4+uzPTCuvurpjdvHjbuM83
 8ivBOyLh7nx7Nm+APpVqc9ZHKAuE38Qe2/hEJm63ADb+sabiPhZp0dRhRAYyxdIph8BDFl
 0cn2TW48/RTwJhRlYYGikUj2isbzCTAMU92NcH8nhAWv32awmj+eNO/jO9WwgA==
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Lms-Return-Path: <lba+26b0e2e4b+1b85fa+vger.kernel.org+changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-raid@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH 2/2] md: use a per-cpu cache for I/O clones
Date: Tue,  1 Dec 2026 02:17:17 +0000
Message-Id: <20261201021717.135003-3-changfengnan@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
References: <20261201021717.135003-1-changfengnan@bytedance.com>
In-Reply-To: <20261201021717.135003-1-changfengnan@bytedance.com>

Every MD read and write allocates an md_io_clone from io_clone_set.
Let the bioset recycle them through the per-cpu bio cache instead of
the slab, as fs_bio_set and the DM poll path already do.

The cache keeps at most ALLOC_CACHE_MAX freed clones per CPU and
bioset_exit() drains it when the array is stopped.

On top of RAID0 I/O polling (4 KiB random direct io_uring, 1 CPU,
2-NVMe RAID0, median of 3 runs), before -> after:

randread  QD64  IRQ:      595,129 ->   610,085 IOPS (+2.5%)
randread  QD64  IOPOLL:   817,689 ->   825,083 IOPS (+0.9%)
randread  QD128 IRQ:      820,833 ->   828,321 IOPS (+0.9%)
randread  QD128 IOPOLL: 1,194,841 -> 1,195,359 IOPS (+0.0%)
randwrite QD64  IRQ:      550,646 ->   561,470 IOPS (+2.0%)
randwrite QD64  IOPOLL:   850,655 ->   869,556 IOPS (+2.2%)
randwrite QD128 IRQ:      747,493 ->   756,321 IOPS (+1.2%)
randwrite QD128 IOPOLL: 1,202,030 -> 1,225,247 IOPS (+1.9%)

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 drivers/md/md.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 6951a75a3a865..6114d4f9d7301 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -788,7 +788,8 @@ int mddev_init(struct mddev *mddev)
 		goto exit_bio_set;
 
 	err = bioset_init(&mddev->io_clone_set, BIO_POOL_SIZE,
-			  offsetof(struct md_io_clone, bio_clone), 0);
+			  offsetof(struct md_io_clone, bio_clone),
+			  BIOSET_PERCPU_CACHE);
 	if (err)
 		goto exit_sync_set;
 
-- 
2.39.5
