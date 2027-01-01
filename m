Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768770;
	b=yX/3wW1WbXfhGRVHYr26TULcJK3n8Iz4jOfxBKc5QH+a1fNX+epPR0Jf6e8DEyM/F2Rg
	 FkBZM7se2LdSGs/pvPizFdhL3KJ8ga1O3AYVPpo7isqR1KRJ+70J3KPzvhRmNqwT1fBP/
	 uuPF8lyPXoc1m/M+/94+ZYf/d9yMnvmP3GJdW1O0tWZsiQ3WinBgaZD9STbJ7fnE1wWEo
	 64ra3nz5Y3aOgYH0TKGcI29jjjANrMOdaE8ylvHkMoqxKDpAAI8dy+1xnFziWbFgH2720
	 m2X/64w3d46fU1sYyg6QVZEtnccVHLsrzCE6zkcErB/SC2Jo36osIEyg8vZ7/CoiZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768770;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pqe/pyZ7QqlWinCGNa+SHQLe2cI8MlJ5/uWUYkq/Ctg=;
	b=ktrniW+7pTtw8F+1Mik+vlyJE8L5AvoNaTZxIQGa8HI+JpquX8u9g7K4VzCduTylMjrA
	 SUNTiXQhQWDdHlP8fE+iLP572zr+Xpw1UpoJz7Fa70sv+joghz/8hSFtzDhv9BSUSneT0
	 x4+4ZdpVjqINgS3Mh8HGZoeEq6L52vUUnjInLDumaBcVHrWta14tN3fF+QT+Eym7l9bRW
	 GVgup6juIC6hDF0ezf1ipIblKsYsgX9MA6aCwqZbow+mrgnik4rUxja45uxdaMyg5DI5O
	 xFi/m7Md1TFxBKSBMukykhPq9pm8NXagpb6mlGdukVxwiX5VI1PIo6hQ0JKUGQXKDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="hRzGhZN/";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C3A606A683;
	Fri,  1 Jan 2027 01:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C3A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hRzGhZN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pq
	e/pyZ7QqlWinCGNa+SHQLe2cI8MlJ5/uWUYkq/Ctg=; b=hRzGhZN/icj+55dqRF
	FpBbL7d4tc42OpmXztdbHgiHNXr28AYn65gibTBPen5BGihAwKbs2wC1Bx3TWQkc
	CNES767FV/VOuC6dTyqEzZpPJ/CBhIGtHsjkeVBot5l6l9T9Vlj5xRYcRKSIDt1J
	aG/z57wU38Vvc6MGTMkaGRHV4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S6;
	Fri, 01 Jan 2027 09:58:50 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v6 4/12] md/raid10: reject discard when reshape is frozen
Date: Fri,  1 Jan 2027 09:58:29 +0800
Message-Id: <20270101015837.38477-5-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101015837.38477-1-dayou5941@163.com>
References: <20270101015837.38477-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1Dtw15Xr45XF17Ar4rAFb_yoW5XFW3pa
	95tFn0gr48Aw1Yq3yDta4UtFWYk34UJ343AFZIgayUA3Z3tFWfAFyY9rW7KFWDZ3s5Xay7
	Xwn5JFW7AFyYgaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2RRiUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+hrAb2s3CFoDtgAA30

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
index 62ba8442727a..32e553b470c3 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	unsigned int end_disk_index;
 	unsigned int remainder;
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
+	    READ_ONCE(conf->reshape_progress) != MaxSector)
 		return -EAGAIN;
 
 	wait_barrier(conf);
@@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	 * Check reshape again to avoid reshape happens after checking
 	 * MD_RECOVERY_RESHAPE and before wait_barrier
 	 */
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
+	    READ_ONCE(conf->reshape_progress) != MaxSector)
 		goto out;
 
 	if (geo->near_copies)

