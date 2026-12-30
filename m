Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624634;
	b=W+8oZZuNt133Jmg1diFERck/64ziT1Xal1U7bJRfB6oXLURDc7IENG84+7s9E/ULKnO4
	 s+C9AUqkae4c64DdD7Wbfp1C0tAe0aCXM9P5A3hhHRb9U0CYP94Li2F0mreQf8j2DYlK+
	 B/bw36UeDSoz6XBDhz847ghjW6gJoiCYQANP6NtgRMVf6fi7QP5oaO5qoNLgYP39NPhhO
	 DfyYGYlQD40nEIrKQOxAmq/hKfZqi/KKZ27LpKJZdIlHiec0ukuap5mMnL/oCJe/5c1nC
	 /t5UPlOLlLsEc4qVqzGbcphliAzN+LzS98OW2XXt9YCEMcFfuDoCUvEl59EPjWywnBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=d0ehtZQmXSajaYjhr6dIFBGfDsEvEabyuEvKjRIJKbA=;
	b=W4GVzAlzgpGFUTHhn9w4Zkp/Ffg3GqR4CGs2QG0Cl74WiAtJgknXVH74SO5T3qt4ZuAI
	 A7RnrevUzFUd6kM7HqPm4idujB6ebHt62zMStDmse/FmHILngo1o6OS5mg6h1YJUbuw7s
	 0v7Htr13NYO0dU7I+iRHtd+eHQJyecekh4x4kanRHFJhCdVNoT1hzCln9zcfp6A/0TvCK
	 uhSattis0r0e5TMGV5pN+ABXgrlXf0KtDEG1sCZ3ghV5KMaJE1VP9Tx75n1tRmKSzVIYl
	 1N14rYVvXaCSr8jj3B2uh9nfb4mBbSZG734xBhS2haPaQjcJyc8/DPrV5TefYJ1zx9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nDnMUta5;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1B3606A682;
	Wed, 30 Dec 2026 09:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1B3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nDnMUta5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=d0
	ehtZQmXSajaYjhr6dIFBGfDsEvEabyuEvKjRIJKbA=; b=nDnMUta57qQXE9946q
	Ffi08R4S7nlJZCHJW2g22muRDiDku9rd5TCos3SMJqXz3HTHZDQLBZIBuBUJhhnw
	+8uh0DvZwnCDC68iX6iCpAIMTpNqr/FvYErye8kydGUOA02Q6O5vAOyK0ShZRSqV
	Hr4B216Gotpp75mead2KhXB1k=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S5;
	Wed, 30 Dec 2026 17:56:51 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 3/14] md/raid10: checkpoint reshape before write when reshape is frozen
Date: Wed, 30 Dec 2026 17:56:32 +0800
Message-Id: <20261230095643.801655-4-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Wr1kXFW8KrWxWFWfKrg_yoW8tr4Dpa
	9FkF95ZrWDAws0qa1Dta4xKry5C3yDJry3tw1DW34UArn5tFyIyF4YqFWqkFWDZr95Xr4Y
	qa1DAFWUCF1j9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlNtsUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gN1JGs01WOingAA3Z

From: Li Youhong <liyouhong@kylinos.cn>

During a reshape, a write between reshape_safe and reshape_progress
lands on the new layout. raid10_write_request() first updates
mddev->reshape_position and waits for the superblock write, so that a
crash cannot restart reshape from the old position and overwrite the
write with the old data.

This checkpoint is skipped unless MD_RECOVERY_RESHAPE is set:

	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
	    ...)

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress and conf->reshape_safe are still valid, and
normal writes can continue. A write to the already moved region can
then go to new_data_offset without updating reshape_position. After a
crash, reshape restarts from the old reshape_position and copies the
old data over that write.

Fix this problem by checking conf->reshape_progress instead of
MD_RECOVERY_RESHAPE. Also skip the checkpoint when reshape_safe equals
reshape_progress: reshape_position is already up to date in this case.
Otherwise a bio that crosses reshape_progress would keep writing the
superblock repeatedly.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..62ba8442727a 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1344,7 +1344,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	sectors = r10_bio->sectors;
 	regular_request_wait(mddev, conf, bio, sectors);
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
+	if (conf->reshape_progress != MaxSector &&
+	    conf->reshape_safe != conf->reshape_progress &&
 	    (mddev->reshape_backwards
 	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
 		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)

