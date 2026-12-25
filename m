Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194035;
	b=bVXqSvnqxvHKkmIpWfR5htZBVqR+a1XsnlnmP0rHn9DJ5fle7f7atrgyNa7s/pGqj6Wx
	 YqdiPe0Uv2xS1FkQbxWYlQgANC4xkHLLf3A/5jnB0THBnvvifX83nsAEm800yM+vsJgak
	 m1p+/rSxzZhGiX6/Lj5O1Bpx6v4AXLnQgBOVb82ENm2snGUmR/5BWw/r6iM9yanMeSsZx
	 E3XRcsead8OrPBdVWOSHlmkL/D3TkmSsEYWHxifRY5RNJy3kaQGsjfw4blx9YJ/i/030Q
	 Tht9p1n/mIPn0QXLiPsCPYsxoceZsL358Kog8vKul/jGKvwd2tqYxeLpYdhdyoFTzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194035;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Pg9X+MYWjhCtU4ZJ2NoT94jHjUK+H+pDkuKV6A8xDYs=;
	b=urCkphgr1hj4l7ZBXhOqXDet8wUB5izBygFsQE9/t8Ea8PaiR2rw/VV1biO0rva1bfDo
	 o3TAsUdWgrWgLrDhN3xTc/Dj5CGZbDffNGWB+LC3Zr35No8AjzcFl97zy9lzQgMdtljxC
	 d2EjXEYzW6j3EMaGPAZyEfcxbrlchIBhbelzrRTmZOio4tXpd5sQ4/o5oRmrZLEp24EGy
	 dgltbS1FtfwE3NpxBlWHGjf83VrtrucNTfm8HbeC1LHsHOgzeZXqZB7CqouVX41nisjM8
	 59mvjeEe+RrKLIO5hxQ/oY4jEXQIXuUYg+zYwjejRcfZsq/k9WVdbovbTYqPm92lhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXDDbIA9;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C63606A683;
	Fri, 25 Dec 2026 10:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aXDDbIA9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pg
	9X+MYWjhCtU4ZJ2NoT94jHjUK+H+pDkuKV6A8xDYs=; b=aXDDbIA98wlZHeMPp4
	o4z+z9U6PYxWB8aUL2o2Fc3Qiw5LNcNTcMXQeejJDIVaz2cleLkluq6IeaTNnv5/
	YcpJfHAdjDVsvf0bb0u7Ds4Z1RsJTYJlmVWhkj+DM97wZ8PvUNcZhZOqwbgPDTKB
	bVibyFtDI4f2FO0FCpadL5pYU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S5;
	Fri, 25 Dec 2026 18:20:09 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/14] md/raid10: checkpoint reshape before write when reshape is frozen
Date: Fri, 25 Dec 2026 18:19:49 +0800
Message-Id: <20261225102000.793218-4-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225102000.793218-1-dayou5941@163.com>
References: <20261225102000.793218-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Wr1kXFW8KrWxWFWfKrg_yoW8tr4Dpa
	9FkFn5ZrWDAws0qa1Uta4Igry5C3yDJry3tw1DW34UArn5tFyIyF4jqFWqkFWDZrn5Xr4Y
	qa1DAFWUCF1Y9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlCJQUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RlN+2suQ1kwmQAA3E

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
index 066c43154497..b73716973d7b 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1342,7 +1342,8 @@ static bool raid10_write_request(struct mddev *mddev, struct bio *bio,
 	sectors = r10_bio->sectors;
 	regular_request_wait(mddev, conf, bio, sectors);
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
+	if (conf->reshape_progress != MaxSector &&
+	    conf->reshape_safe != conf->reshape_progress &&
 	    (mddev->reshape_backwards
 	     ? (bio->bi_iter.bi_sector < conf->reshape_safe &&
 		bio->bi_iter.bi_sector + sectors > conf->reshape_progress)

