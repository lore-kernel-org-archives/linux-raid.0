Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624639;
	b=J88vjegpSQMe+aPyaUOLmxli2/uVm2gy/j70As+OxfScoxIygXMnqVDq6M2Bxk42EYVr
	 NRb45Ux2GuSF7RSLOC5RePaS4deEAqOkXDN8d4JAgmP7LFGBfXI9h2kIeNsEumajvvPTY
	 Qolu9+wayPdoa4CNMjxAMsb4ocX4Gw5nL4eZZ+H1zi7zJhGAs1bPxW0FG3vdgzL5XEJqM
	 40H0FjfuhckwONF8tEXr1K9DLj4j+7kB4olTqoKB1dTVfXRTOtQ8zn0fxFLlaxgcNn7xv
	 wkSme9eIklWAbLWRFvZBDMZLA3fl3iOwmk/IegHTMbyqY8Iu/WFjR4U5/FJaJdaQfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624639;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=b/ljEQgqgah2y1+groE8uK6228dAX+3uQIQJvGClhUU=;
	b=KeV0hZ95RGyK32fALBxfabH2dgFwvBMvFYYhETL+hllbEDONdN7u2Su7knFmol3nrzer
	 3maPlHS/yQ+qFIaDH9bPnTzCNd8dKmuhUA5DXpSmZh0DuLaj6ppmVSCosz8Up4RfBB6Zk
	 +z2Rj97HMsYXX8n7qjU5PKvMt277QWMAunIGdAlEZ1GLTPa677b+EpRAgvuSk4mWNHT+/
	 oL6pcnrv+Q8vi9UcO7CsMwdTvG4Jrwc9hbM9Wz4e/bt4Lbrs6+B5v1uXSzQ9s9Dsfd5Q4
	 EoUVapzDsoqR40fNEfyyTKxyAgVN1l49NQbOJabeYBl5rt/MsZBk7VN4zzd791ur5Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BgK8m36r;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18920606A335;
	Wed, 30 Dec 2026 09:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18920606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BgK8m36r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=b/
	ljEQgqgah2y1+groE8uK6228dAX+3uQIQJvGClhUU=; b=BgK8m36r8/Tvfwsw6Q
	8alzCuV47bue1U8P0eeeVc9qkvowqJ6D0dH0kfTyVGJp4+IOlW6+1/hLWEkWI5qV
	ikNvKwyJ1tCc4+tQoEcBpLOKju1iWgZmcD3oSImORs5akRwDuqV/MX8hr0Mrzbu5
	HjXIcBAqqwJq5zA7hQzdNHaR8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S6;
	Wed, 30 Dec 2026 17:56:52 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v5 4/14] md/raid10: reject discard when reshape is frozen
Date: Wed, 30 Dec 2026 17:56:33 +0800
Message-Id: <20261230095643.801655-5-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1Dtw15Xr45XF17Ar4rAFb_yoW5XF47pa
	95tFn0gr48A34Yq3yDt34UtFWYk34UJ345AFZIgayUA3ZxJFWfAFyY9r47KFWDZ3s5Xay7
	X3Z5JFW7CFWjgaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcnYrUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+gR2JWs01WSayAAA3R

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
index 62ba8442727a..ce768771e1bf 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1583,7 +1583,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	unsigned int end_disk_index;
 	unsigned int remainder;
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
+	    conf->reshape_progress != MaxSector)
 		return -EAGAIN;
 
 	wait_barrier(conf);
@@ -1592,7 +1593,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	 * Check reshape again to avoid reshape happens after checking
 	 * MD_RECOVERY_RESHAPE and before wait_barrier
 	 */
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) ||
+	    conf->reshape_progress != MaxSector)
 		goto out;
 
 	if (geo->near_copies)

