Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194695;
	b=HlTVsizmDGbYQJ9x2jFV5gbbUnskH1RNYHaAl8Kh5FqsF8xlIZxYIQdKgoevd/KhoUtM
	 jzT3llsSNVDmNV/Ye63/uG59HTH2Z6EAEOvrxq+IMyWoYNotLwkx1pQZkmHjwaMlQyGyf
	 eO15rTH7PfMsAWsrlsuDaHMZKNkpI5AJ70Z+ZpF3iYm/WJtU0605JIBtflTipfn3EkCs1
	 yvgbDxhafe8uo+M/8VohoYB20hjgflsuQqR70+qmcUxfbyWd0QlA53ELtxReRmmM8vk3p
	 WBzqwskGsrBBahOVMp/ZXZYnb3etiR5bVbQvz3wf05k2IWmjOMHeyVpYSooNfu4Bblg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=U6jxT66O+pHNX4WQ4wa8pwLspOFU7/iKUmsSI2gSlD4=;
	b=bIFxefcR5wld7E5aogilTX55LquwJhEVOTYk0QsT/FxXRocpxj7enAbdvbpIGCobSaiU
	 6D6IApPyC3ab5hw1TIEBSk7JjKGmmWuaQiwOXzdrTY1+DD2LKPWse8EThyZsQ1h6Ytsb2
	 vxY8Iv9bR4Pbpez69UsKUwAgQg1TsGCUB6B8oJyVnEk1LWNeQJWBWcd34Lj9FVLyfAkY4
	 5NpbZhmk+9/BDyf9eLXKq2iNEunPqcoUVJLaQ/UEqVcJ+IzTLlM9lheqysdBoM+Dye+sT
	 EzbBChghF5KjvEGsfthBWKf+EKKXz2p7Vw0pME9IJCbzGEn3WnNTS0Q5M9Jz8DLDWmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nROPehBQ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F422606A31F;
	Fri, 25 Dec 2026 10:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F422606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nROPehBQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=U6
	jxT66O+pHNX4WQ4wa8pwLspOFU7/iKUmsSI2gSlD4=; b=nROPehBQqXAtvmsNsz
	SqxmygE6/KLPurIKmqcFvkrRaGqpYwrgnScihhsQLVtJO9OCnFNnbN5X81dNREmC
	iWO5ZMy0ZnuYRpDDtn7CcsyF6U0PMpJ9Fx3N+1chg1v/4IfnqmYfvVO5QGE1UZxW
	0+S/80qC17+cNKtoBGn9slpdI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD376PvRS5rZ4elNw--.61969S2;
	Fri, 25 Dec 2026 18:31:11 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 11/14] md/raid10: check mapped disks when waiting for blocked rdev
Date: Fri, 25 Dec 2026 18:30:53 +0800
Message-Id: <20261225103056.825906-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgD376PvRS5rZ4elNw--.61969S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw18Zr4DGw47JFy7tw4DCFg_yoW5Ww17pr
	s8KF1FyFyDCF42v3Z8AFWUWF1Fk3yxGrW7Ar18t3y29398Jr97JF4rJFW3Wry8AFy3Zrs5
	XF15CrZxCFWDZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrF4iUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+g-yoWsuRe86DwAA38

From: Li Youhong <liyouhong@kylinos.cn>

raid10_write_request() maps a bio with raid10_find_phys(), which stores
each copy in r10_bio->devs[i] and records the member disk in
r10_bio->devs[i].devnum. The write is then submitted to
conf->mirrors[devnum]. wait_blocked_dev() is supposed to wait for those
same disks, but it looks at conf->mirrors[i] instead:

	for (i = 0; i < conf->copies; i++) {
		rdev = conf->mirrors[i].rdev;
		dev_sector = r10_bio->devs[i].addr;

copies is near_copies * far_copies and can be smaller than raid_disks.
Take a 4-disk raid10 with near=2 as an example: copies is 2, and a bio
can be mapped to disks 2 and 3. wait_blocked_dev() then checks disks 0
and 1. A blocked disk that is not a target of this bio can stall the
write, a blocked target disk can be missed, and the bad-block check
uses the wrong device with the sector of another copy.

Discard takes a different path. raid10_handle_discard() zeros
r10_bio->devs[] and sets r10_bio->sectors to 0, then issues the discard
to every member disk. wait_blocked_dev() still only walks the first
copies disks, so a blocked disk numbered copies or higher is not
waited for.

The write path used to check conf->mirrors[devnum]. That mapping was
lost when the blocked-rdev wait was factored into wait_blocked_dev().

Fix this problem by checking the mapped disks of a write request, and
by checking every member disk of a discard request.

Fixes: f2e7e269a752 ("md/raid10: pull the code that wait for blocked dev into one function")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8f813139ffa7..b4050382bf4c 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -1275,10 +1275,18 @@ static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 
 retry_wait:
 	blocked_rdev = NULL;
-	for (i = 0; i < conf->copies; i++) {
+	/*
+	 * Write requests already have the layout in r10_bio->devs[], and
+	 * copies can be less than raid_disks, so the target disk is
+	 * r10_bio->devs[i].devnum. Discard requests have no layout here
+	 * and are issued to every member disk.
+	 */
+	for (i = 0; i < (r10_bio->sectors ? conf->copies :
+			 conf->geo.raid_disks); i++) {
 		struct md_rdev *rdev, *rrdev;
+		int d = r10_bio->sectors ? r10_bio->devs[i].devnum : i;
 
-		rdev = conf->mirrors[i].rdev;
+		rdev = conf->mirrors[d].rdev;
 		if (rdev) {
 			sector_t dev_sector = r10_bio->devs[i].addr;
 
@@ -1303,7 +1311,7 @@ static bool wait_blocked_dev(struct mddev *mddev, struct r10bio *r10_bio)
 			}
 		}
 
-		rrdev = conf->mirrors[i].replacement;
+		rrdev = conf->mirrors[d].replacement;
 		if (rrdev && rdev_blocked(rrdev)) {
 			atomic_inc(&rrdev->nr_pending);
 			blocked_rdev = rrdev;

