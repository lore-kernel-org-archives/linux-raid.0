Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510683;
	b=KHLA++w68X4550QpkRXjjzqyX/6W0TEnlxSBG8EL6hiAsZn/JwI8hMlbL/PelI+z904b
	 0xQRtwksGLkvCDW8gbYuTNK4TbNgqXiE6CzLuDUwBf2tJ4mmxn+ISqhLaNuT4d9JWmDDO
	 VHmoi+nOOr12BQduKfSclpa9pdP7wtbdbGgz9abbKMHRYG1fbK4hSS6z5uYegy75vbSzH
	 F+RF6y7k/T1PRD2f5wJ4gfEaeh8vec8qQeaCPu8AlqBdcDIgYhlIAbAitFeukA9FnTOQy
	 ai1veWM9TqlfgGj/fuWL0+CjsO7XTGuGvQJfmMA6ZZHyQ2kJAKWUzW1mzKSzYZeMJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kbTfZ0ICdn1qrSwwonRx224NKTESYyAK5mkVBmNZmj4=;
	b=rHnuIJjGgRNzT6LP7DzNlpqf9zU0IFVX/0Bks6nhw95W0oVS3zIzaFlWb1WaH5wig11X
	 Ejh2peSY3u1/ehrkZ4Wok4iufvLREUhdrlYYQpfFxb7EOn+3oFKcdB0i0Do4qYtaKNTzZ
	 Pt1Cx7L7TiToDVzeR4Wj1qQVaDHqhbqgWCHykwr8BV4CmKyxB+0AsruKp993HiPilOHPN
	 vzro+F6/Dn3U+hQccoZY0DsvT7tdC2+n9o2Iiw56x+9+t0WysbiCoZ+XGebD3nYHI4Y+b
	 gblG8ILqQvygNTwtM3KFXeJzRJ9FZrHG0pyGE9eZ2JpuUaqljXwrJ9ruteVlYF8Zyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bYjE8cm7;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F8C606A335;
	Tue, 29 Dec 2026 02:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bYjE8cm7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=kb
	TfZ0ICdn1qrSwwonRx224NKTESYyAK5mkVBmNZmj4=; b=bYjE8cm7TVawC4MeZc
	MuNbTXoH1p3rPXiBAXF9n1NJlxQsxgFTI2RESfe4ZOnN/mU0D1qGjiVmGvajQm4d
	xhHQQ1YGLjugB4jNUWgiwlyV0zHorHeFvU4wHDNOi01TQBzAcdfQCSLOvuG8KBQK
	IoPjkncYginv68qwc3UpQ8sqA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S6;
	Tue, 29 Dec 2026 10:17:45 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 4/14] md/raid10: reject discard when reshape is frozen
Date: Tue, 29 Dec 2026 10:17:23 +0800
Message-Id: <20261229021733.3418651-5-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1Dtw15Xr45XF17Ar4rAFb_yoW5XF47pa
	95tFn0gr48Aw1Yq3yDtayUtFWYk34UJ343AFWagay5A3ZxKFWfAFyY9w47KFWDZ3sYq3y7
	X3Z5JFW7AFWjgaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcnYrUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gm-bmszGEnmWgAA3z

From: Li Youhong <liyouhong@kylinos.cn>

raid10_handle_discard() maps a discard with the new geometry, and the
r10_bio does not go through raid10_find_phys(), so R10BIO_Previous is
not set. Discard is therefore rejected while a reshape is running, and
the bio is handled by raid10_write_request() instead:

	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
		return -EAGAIN;

	wait_barrier(conf);

	/* Check reshape again to avoid reshape happens after checking
	 * MD_RECOVERY_RESHAPE and before wait_barrier
	 */
	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
		goto out;

MD_RECOVERY_RESHAPE means a reshape is running by the sync thread, and
it's cleared once the sync thread is stopped, for example by writing
'frozen' to sync_action. The reshape is not finished in this case,
conf->reshape_progress is still valid and normal IO can continue. A
discard can then be mapped with the new geometry and submitted to the
wrong data offset, and the data of the old or the new location can be
discarded by mistake.

Fix this problem by checking conf->reshape_progress instead of
MD_RECOVERY_RESHAPE, so that discard is still rejected while the
reshape is incomplete.

Also keep the MD_RECOVERY_RESHAPE check. end_reshape() sets
conf->reshape_progress to MaxSector before raid10_finish_reshape()
updates mddev->chunk_sectors, and the flag is cleared later by
md_reap_sync_thread(). Discard uses geo->chunk_shift together with
mddev->chunk_sectors, so it must stay rejected in that window.

Fixes: d30588b2731f ("md/raid10: improve raid10 discard request")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 62ba8442727a..b90cf7fe50f5 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	unsigned int end_disk_index;
 	unsigned int remainder;
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (conf->reshape_progress != MaxSector ||
+	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
 		return -EAGAIN;
 
 	wait_barrier(conf);
@@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	 * Check reshape again to avoid reshape happens after checking
 	 * MD_RECOVERY_RESHAPE and before wait_barrier
 	 */
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (conf->reshape_progress != MaxSector ||
+	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
 		goto out;
 
 	if (geo->near_copies)

