Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510709;
	b=VY4aGq/Ap7b0wI5J5lwH/qjsQAOgdgmiVf7cfZC8TMejZlOlWinBbvrlFPF6dqyt6eLB
	 q9+OWZfjQkyU1azeLviOOzhjPYK2pYhMeAhkJpnTPaCC492LXWxc7jGbzOrh4ngx85jVV
	 I37/zdQPcDBtMW0PzQ7d2/qxidGXcoiey7NtSRb0isGMuIIG9TlcadjP6dmJnU25jcFkp
	 qpffu9QoKBd2vyUL0qWK1GIzXR4L1BqI+Y9eINKmW/Vm44KwkTrFfdoYjivicaej2IKBf
	 p7fZ7OnxS3tM2doRlT5zbkT0VtF8DUK6XKT0QiiEEsrJNOwyfKOlTQ7Pbhh+rSC0FfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510709;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2ykN0bRlcc5PMkFTmB5qCFIq2kvFZpCXwBDTWZLs11c=;
	b=f05y+2/7jqdVPlaVpJQ3PSCR96MhfXyCYnsgMVvfy8vBf3VC+sLleKcN6CytcBpoymkl
	 y9+Doh1Qi/5z2UzI19rsCBgcOwIu7q3+tcWJvcI567GwYGlHDABSZtXXZzXWj3FX/tAtF
	 ot0vSAVXSA7cjGLIka5FIMuYh26tKyt/8t6dYvb+6dF4spFRkFjjvdG8ufwBwr5FGTnk8
	 sZ1pHyyZtZM28Jjb1MSXdtl8VH9flBmKIk6WU67nf7lKC/+P5YtUeJae+XqqaJ6mQPY/M
	 zRxxVcrPVCUF5Vr7jTZFZ+mXpj7NqRyl/TgfpRe6mKSYV0qW1YMwIhPZPDAg8nfRXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vl828Rih;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA47606A31F;
	Tue, 29 Dec 2026 02:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vl828Rih
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2y
	kN0bRlcc5PMkFTmB5qCFIq2kvFZpCXwBDTWZLs11c=; b=Vl828RihYaPZklDkfQ
	2r7V/7O+WJ034Wp8CzI5sY4izduMd66C0cdHRqyRFKpFqY05in80mmjT6Q29ymFN
	W/gWc+K9HA2VyqymztFeXFxsAsDdEbXF2c5oHW0Y5353Pcmd7uHfSQa7o5XpdsER
	WnqQ23AuiQPxLZgfaMtAT79rM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+5AGDNr8r1mRA--.34977S9;
	Tue, 29 Dec 2026 10:17:49 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 7/14] md/raid10: fix wrong data offset for read error with reshape
Date: Tue, 29 Dec 2026 10:17:26 +0800
Message-Id: <20261229021733.3418651-8-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3F+5AGDNr8r1mRA--.34977S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4ruF1Uury3ury8Gr4rZrb_yoW7Xry8p3
	98tasayr98Ja43Xw1DAa4kCF1F934F9FWrt3srK3y29wn5Kr95ta4UGFWvgFykJF95ZF4U
	X3yYqrZxuFnrtaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jc0eQUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3g3Ab2szGE3mtQAA3i

From: Li Youhong <liyouhong@kylinos.cn>

sync_page_io() chooses the data offset by comparing the sector with
mddev->reshape_position:

	else if (rdev->mddev->reshape_position != MaxSector &&
		 (rdev->mddev->reshape_backwards ==
		  (sector >= rdev->mddev->reshape_position)))
		bio.bi_iter.bi_sector = sector + rdev->new_data_offset;

mddev->reshape_position is an array sector. However, raid10 passes
device sector to sync_page_io() from fix_read_error(),
fix_recovery_read_error(), r10_sync_page_io() and
handle_reshape_read_error(), and device sector doesn't equal to array
sector if copies is less than raid_disks.

Take a 4 disks raid10 n2 array as an example, device sector is roughly
half of array sector. For a block that array sector is in the range
[reshape_position, 2 * reshape_position), data is not moved yet and
should be read from data_offset. However, the device sector is less
than reshape_position, hence new_data_offset is used instead. Then the
stale data can be written to all copies by fix_read_error() or
reshape.

Fix this problem by using sync_page_io_at(), which was added by the
previous patch, for raid10, so that the data offset is always consistent
with choose_data_offset().

Note that handle_reshape_read_error() reads the data from the old
layout before it is moved, and the temporary r10bio in it doesn't have
R10BIO_Previous set, so rdev->data_offset is used directly.

Note that this issue only exists if new_data_offset doesn't match
data_offset.

Fixes: 1fdd6fc92f33 ("md: teach sync_page_io about new_data_offset.")
Cc: stable@vger.kernel.org
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/raid10.c | 58 ++++++++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 492136f2e0f6..1410d77d79c5 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2470,19 +2470,21 @@ static void fix_recovery_read_error(struct r10bio *r10_bio)
 
 		rdev = conf->mirrors[dr].rdev;
 		addr = r10_bio->devs[0].addr + sect;
-		ok = sync_page_io(rdev,
-				  addr,
-				  s << 9,
-				  pages[idx],
-				  REQ_OP_READ, false);
+		ok = sync_page_io_at(rdev,
+				     addr,
+				     s << 9,
+				     pages[idx],
+				     REQ_OP_READ,
+				     choose_data_offset(r10_bio, rdev));
 		if (ok) {
 			rdev = conf->mirrors[dw].rdev;
 			addr = r10_bio->devs[1].addr + sect;
-			ok = sync_page_io(rdev,
-					  addr,
-					  s << 9,
-					  pages[idx],
-					  REQ_OP_WRITE, false);
+			ok = sync_page_io_at(rdev,
+					     addr,
+					     s << 9,
+					     pages[idx],
+					     REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev));
 			if (!ok) {
 				rdev_record_write_error(rdev);
 			}
@@ -2556,12 +2558,14 @@ static void recovery_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 }
 
 static int r10_sync_page_io(struct md_rdev *rdev, sector_t sector,
-			    int sectors, struct page *page, enum req_op op)
+			    int sectors, struct page *page, enum req_op op,
+			    sector_t data_offset)
 {
 	if (rdev_has_badblock(rdev, sector, sectors) &&
 	    (op == REQ_OP_READ || test_bit(WriteErrorSeen, &rdev->flags)))
 		return -1;
-	if (sync_page_io(rdev, sector, sectors << 9, page, op, false))
+	if (sync_page_io_at(rdev, sector, sectors << 9, page, op,
+			    data_offset))
 		/* success */
 		return 1;
 	if (op == REQ_OP_WRITE) {
@@ -2621,12 +2625,13 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 					      r10_bio->devs[sl].addr + sect,
 					      s) == 0) {
 				atomic_inc(&rdev->nr_pending);
-				success = sync_page_io(rdev,
-						       r10_bio->devs[sl].addr +
-						       sect,
-						       s<<9,
-						       conf->tmppage,
-						       REQ_OP_READ, false);
+				success = sync_page_io_at(rdev,
+							  r10_bio->devs[sl].addr +
+							  sect,
+							  s<<9,
+							  conf->tmppage,
+							  REQ_OP_READ,
+							  choose_data_offset(r10_bio, rdev));
 				rdev_dec_pending(rdev, mddev);
 				if (success)
 					break;
@@ -2672,7 +2677,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			if (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_WRITE)
+					     s, conf->tmppage, REQ_OP_WRITE,
+					     choose_data_offset(r10_bio, rdev))
 			    == 0) {
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: read correction write failed (%d sectors at %llu on %pg)\n",
@@ -2704,7 +2710,8 @@ static void fix_read_error(struct r10conf *conf, struct mddev *mddev, struct r10
 			switch (r10_sync_page_io(rdev,
 					     r10_bio->devs[sl].addr +
 					     sect,
-					     s, conf->tmppage, REQ_OP_READ)) {
+					     s, conf->tmppage, REQ_OP_READ,
+					     choose_data_offset(r10_bio, rdev))) {
 			case 0:
 				/* Well, this device is dead */
 				pr_notice("md/raid10:%s: unable to read back corrected sectors (%d sectors at %llu on %pg)\n",
@@ -4955,11 +4962,12 @@ static int handle_reshape_read_error(struct mddev *mddev,
 
 			addr = r10b->devs[slot].addr + idx * PAGE_SIZE;
 			atomic_inc(&rdev->nr_pending);
-			success = sync_page_io(rdev,
-					       addr,
-					       s << 9,
-					       pages[idx],
-					       REQ_OP_READ, false);
+			success = sync_page_io_at(rdev,
+						  addr,
+						  s << 9,
+						  pages[idx],
+						  REQ_OP_READ,
+						  rdev->data_offset);
 			rdev_dec_pending(rdev, mddev);
 			if (success)
 				break;

