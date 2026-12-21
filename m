Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850424;
	b=2dVyzeZGrZ/gxHH88uBIpjPcm6zuvFPOhIwOLNrHhKVCBHiQMWNCVvoklmrzmbX7xX9p
	 Hnhs91njOfNgi4ZrfOIZmZ+guTOJLY+7SOqDkn+MC0v69LmZRRPWKVYJs0z5/sdXP+n16
	 LpFF9Mle+HaHshD1woGqKWWsMPX5TeaIvUbL+RrDRXt4XWCKn50GwwK5R6mashF9Rdcga
	 QIbOw8Svyws+5VwhkdzGvUU4nJiO9aV/MCNbMc4UoPoTEAt3Mz1If0hT/RxcdJtVMV8wb
	 o+4gRruoJaUgEbqrrE3AqZBUzewN9ChP+xjstRSD5O0HyPm/XSUaMxiey56uOLsaJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AzLGRCZusIdkk8Tb0Mx7bAzywNGZ73ngbvm4xciYBXI=;
	b=3Gvuu4md9v47+AvkZoigJQqTq1oRC9LQKLKe6lpQpNcNnbsa43Qqh2kHpM3ZwcNsv10g
	 RPAeSXLqp6wfycEYE7QKgF4qyQVSSc9QqFfY+S5rKjQCxiX4SZ79FYO9umF5k8xdg6Qsh
	 as7DPa3tCreHXR6P7TMFtu/jlBLpmkVI9SQRgAvGOxtq/gYR/xr4um9PmcHwpOHjJ2lgi
	 BSIJJigo8FiA6z1D2jOaxRPDOp6GdKslmcy0eEMaMQkrZc1jjprkwrNPl85uPdYol/D4m
	 3VisXJC1Y8jl9olPVjilOBWu2leFu9DinuNPH3OWO3HNjg7bErAG5gsdm2RvdbPP2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fnY3Yys7;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA65606A31A;
	Mon, 21 Dec 2026 10:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fnY3Yys7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Az
	LGRCZusIdkk8Tb0Mx7bAzywNGZ73ngbvm4xciYBXI=; b=fnY3Yys7Q1NRIWfl2q
	BxsPlfUZP872JE8iSwG+JkczTRGKQ/nBPtWhECRXjcOUPkVJknRQoGXZE5jF17BA
	qtpK1arx6ZnDwCJOgUi+N1MaAK5FJDuQx5qtRlTJRt/r7lI5ZvvamWVY9M2Yqj3f
	3ejRsubp+V2t/1QYfwF8JPsgw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3f8kSBSlr6aJqQg--.55861S2;
	Mon, 21 Dec 2026 18:53:22 +0800 (CST)
From: Xiangpeng Wang <oscarw051207@163.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Gality369@gmail.com,
	oos086914@gmail.com
Subject: [PATCH] md/raid5: preserve R5_WriteError when breaking up a stripe batch
Date: Mon, 21 Dec 2026 18:52:49 +0800
Message-ID: <20261221105249.251990-1-oscarw051207@163.com>
X-Mailer: git-send-email 2.47.3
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
X-CM-TRANSID:_____wD3f8kSBSlr6aJqQg--.55861S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr45Cr4fuFy8Kr45ur48Zwb_yoW5GrW8pF
	WYgasxtr4DKF17K39rXFyUZF1fC3yIgry5Aan5K34jva40gFW2yr4Iy345Crs8Jr1fX3yr
	XrsFqryUZFn2qrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbWrAUUUUU=
X-CM-SenderInfo: prvft2jzqvijiqx6il2tof0z/xtbCzgNudWspBSO3VwAA3S

From: Xiangpeng Wang <oos086914@gmail.com>

During batched full-stripe writes, break_stripe_batch_list() can clear
R5_WriteError on a failed member stripe, causing silent data
corruption.

[Root cause]

When a batched write fails, raid5_end_write_request() sets
R5_WriteError on the affected stripe and STRIPE_BATCH_ERR on the batch
head. Later, when handle_stripe() sees STRIPE_BATCH_ERR, it calls
break_stripe_batch_list() to split the batch for individual error
handling:

    sh->dev[i].flags = READ_ONCE(head_sh->dev[i].flags) &
            (~((1 << R5_WriteError) | (1 << R5_Overlap))); 

This direct assignment overwrites each member stripe's device flags
with the head's flags (with R5_WriteError cleared). As a result, any
R5_WriteError set on a member stripe is lost.

Without R5_WriteError, md fails to record the bad blocks and completes
the upper-layer writes without error, leaving stale data on the
affected disk.


[Fix]

Use set_mask_bits() to preserve each member stripe's R5_WriteError. Exclude
R5_Overlap from the copied mask because break_stripe_batch_list() already 
clears it and wakes any waiters beforehand.


Fixes: 72ac733015bb ("raid5: handle io error of batch list")
Signed-off-by: Xiangpeng Wang <oos086914@gmail.com>
---
I reproduced this issue on linux next-20261215, 25e3826fd0e2.
The reproducer can be accessed at:
https://drive.google.com/drive/folders/1cr1FZ9uTfYsHeFGWQR7700x1fR8cuVi4 
---
 drivers/md/raid5.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a77403adf40a1898edf5c8603ae2a..77475f34a2a909a05398c902623a25fb4636bef3 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4986,8 +4986,10 @@ static void break_stripe_batch_list(struct stripe_head *head_sh,
 		for (i = 0; i < sh->disks; i++) {
 			if (test_and_clear_bit(R5_Overlap, &sh->dev[i].flags))
 				wake_up_bit(&sh->dev[i].flags, R5_Overlap);
-			sh->dev[i].flags = READ_ONCE(head_sh->dev[i].flags) &
-				(~((1 << R5_WriteError) | (1 << R5_Overlap)));
+			set_mask_bits(&sh->dev[i].flags,
+				      ~(BIT(R5_WriteError) | BIT(R5_Overlap)),
+				      READ_ONCE(head_sh->dev[i].flags) &
+				      ~(BIT(R5_WriteError) | BIT(R5_Overlap)));
 		}
 		sh->batch_head = NULL;
 		spin_unlock_irq(&sh->stripe_lock);

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-fix-raid5-batch-write-error-f9de310967a4

Best regards,
-- 
Xiangpeng Wang <oos086914@gmail.com>

