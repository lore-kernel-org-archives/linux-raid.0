Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194035;
	b=hunu1NtSNwfFWNozh3m0lz2ZKEWL69gyxqgJElnm/4+86kpfw/w4162Iw9NYZsps7wss
	 Ij/17cIF79pC/i0xJpUF5QGk5D/REFuFcFUXqzcBgXoHQ9She3nKpW5UMSrBibK2Vk5eW
	 7r9H7FTvOTcTmviTeknB9Nd4IgE+ha7jmCFc0CVvdVaXwegMMCoBP0xIKAy7LLMMCzDAo
	 VqOeH6APOx5gOol90ZjkjyZXVDmElZYdO7wgRMGJSrwiOHH5rc2V4GrXG46/b0qCthsxh
	 ml0n1pdRxS9uNDTsoIh9f/ITCRXQlV2ZM+nRgWJsjnxQlozlaoD02YQNNpFmrjOOP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194035;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=mz87UpobbuGQaUvRnJcfFQjZudd0SXWHD+T/oE1rXlY=;
	b=bDj0lXuFbaFpiUquPUnmqiU6kL2u3T35UyWuKDHx0EgUynMZ2cklU9R3k0FdSt+IOGtO
	 MaHACHifrHiN39CBoxXs7Z4rCDGD6MfWNEPvCRbSVAxj/H5QVd+9fzn6z5j6fgrv9sG6x
	 Ro7X1BzDQatBnTPwRpE1QwZH6Bo9vzbBd3VdfcTMJvcNnYgZwt8bqnjwYuBjIoVJNllLk
	 Cax0aZIS7RbwmUjLxRaqxC0cru+nU026EN8O0lxtOh7putGAMkT1iIaGd0ktxiTENkz60
	 EHXPM9HIKVfPfud2ZSLyR6n/MgY9/ZKFqrJkWZgXeIPhGn/G2b6D9pzamHc26RtHdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ouTUL7lo;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364BF606A337;
	Fri, 25 Dec 2026 10:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364BF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ouTUL7lo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mz
	87UpobbuGQaUvRnJcfFQjZudd0SXWHD+T/oE1rXlY=; b=ouTUL7lotUL6FGlAhG
	jxO0eOlRuwKHqrc0jeM8kKUjcIgilCABPH+Y0+5weqNgbz7gmkhWg+Cq/XFPANMA
	4CiB5AU1i2EN/AAjVWsHkIkno6C2rLH91c1b2sQm4NbofnXEUFMsIr+c1HkFFwzA
	oWZ6BRnU6OHZBpbxeM54jmtew=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3fwNSQy5rdYG_Qw--.51177S6;
	Fri, 25 Dec 2026 18:20:10 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/14] md/raid10: reject discard when reshape is frozen
Date: Fri, 25 Dec 2026 18:19:50 +0800
Message-Id: <20261225102000.793218-5-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3fwNSQy5rdYG_Qw--.51177S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1Dtw15Xr45XF17Ar4rAFb_yoW5XF47pa
	95tFn0gr48Aw1Yv3yDta1jqFWYk34UJ343AFWSgay5A3ZxtFWfAFyY9w47KFWDZ3sYq3y7
	X3Z5JFZrCFWYga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcnYrUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+hpN+2suQ1oaGAAA3I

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
index b73716973d7b..ff65f3bc8f5b 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1581,7 +1581,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	unsigned int end_disk_index;
 	unsigned int remainder;
 
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (conf->reshape_progress != MaxSector ||
+	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
 		return -EAGAIN;
 
 	wait_barrier(conf);
@@ -1590,7 +1591,8 @@ static int raid10_handle_discard(struct mddev *mddev, struct bio *bio)
 	 * Check reshape again to avoid reshape happens after checking
 	 * MD_RECOVERY_RESHAPE and before wait_barrier
 	 */
-	if (test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
+	if (conf->reshape_progress != MaxSector ||
+	    test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery))
 		goto out;
 
 	if (geo->near_copies)

