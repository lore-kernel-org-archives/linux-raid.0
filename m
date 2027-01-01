Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768750;
	b=qNXSXO3fhA3P3ALbSg/S34GLi1G1J9BWzuw4xKflOkeam06CO9AfWYNYzPK8rgCj2ajj
	 RoLbYqT3fADg47raYwH3xJUjkbaKBPCNa0/4sj+UR+dt5+6HPCz/TiCeH8foAyZSZv3YZ
	 rp14TUTfrELuUMWCPenKeqjq1/cQK3N9QcjOudzUmz4SITm4rSyRIZ7En4J4wcpzcoo5J
	 Kp/ydijYZ3styw4ilMjFyyy6+j6OEJnU0wBo1hP9jeG9pSVYT0qAlLpAx1tXVDBbe3cpN
	 4w0eN9ewf6FRqcvNlxjTsXMAR+ImZYaIv4blUbd/y4CQ8FLPgV4Q219lMPo6kT2muGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768750;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l4dtsXKm4/lC6Gc579050NCW6qK6umzEGdI2C0FlcMw=;
	b=giU9dPyxpuVFHxCm0C6XlN4Wrrss8VU54YKPwmLYk0QS2OzuL0bsikixUr2Xx9mFDDcJ
	 WEWy/eUzPK7CbFJjU18oul5u38tva/Fw7IEmCloi0JGZLdCARi+WdHc0f30a05ZUocDa7
	 J11VWF7bx71/LWY08ldADjPrCc4HHDZjJgcOQIZMvfnFQdyEyNZdE+A9PleRAULkAxP5T
	 cGi6cN+4hDOb6bqQJc3Uy5+L8QxKLJuSdNOHFqzno0pHhmFnHDRnznt+hI4UKptDOQqI4
	 bKM0aOT85Z3+XNlheY4fSwHGWr30t8CYwxytT8EpM2n9S3iphIP3iVWW2s/y+3QEk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kRjupwRL;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98155606A685
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 01:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98155606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kRjupwRL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=l4
	dtsXKm4/lC6Gc579050NCW6qK6umzEGdI2C0FlcMw=; b=kRjupwRLvvLoKoOnpk
	JvxhxtzLoduD3YG1JxNDgYdZJVsJfj/uiGEncZFwhoO5PdPDK+kjshBL9kD+g1/h
	MebpUe82B10PhTEUO9zF7oWgCRF1BSnV6qIi7EH9Zgh+89i7xEbuOHI7wpxDR3w7
	eGM7Zmr3B6FCYEblaoPdFErwc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S8;
	Fri, 01 Jan 2027 09:58:52 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v6 6/12] md: add sync_page_io_at()
Date: Fri,  1 Jan 2027 09:58:31 +0800
Message-Id: <20270101015837.38477-7-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1UJr4DWFW5uFy3KFyrXrb_yoWrCr43pa
	45JFyfA3y5Zr4fXw17XFn7uasYqasa9rWUtry3C34fZw1xKryvyF4UtFy09FyDGF98Cr47
	t3yjqFW3u3Z3W3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07URlk3UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3hzBcGs3CFwcigAA3t

From: Li Youhong <liyouhong@kylinos.cn>

sync_page_io() chooses between rdev->data_offset and rdev->new_data_offset
by comparing the sector it is given with mddev->reshape_position, which is
an array sector. A caller that passes a sector that is not an array
sector can't use that choice and needs to give the data offset itself.

Add sync_page_io_at() for such callers. It takes the data offset as an
argument and uses it as given. Both functions submit the IO through the
same helper, __sync_page_io(), and sync_page_io() keeps its behavior.

This patch doesn't change any behavior. The next patch uses the new
helper to fix raid10, and the raid5-ppl fix in this series uses it as
well, so they depend on it.

Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
 drivers/md/md.c | 54 ++++++++++++++++++++++++++++++++++++++++---------
 drivers/md/md.h |  3 +++
 2 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 93d1e08f069d..31f953248482 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1188,8 +1188,9 @@ int md_super_wait(struct mddev *mddev)
 	return 0;
 }
 
-int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
-		 struct page *page, blk_opf_t opf, bool metadata_op)
+static int __sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
+			  struct page *page, blk_opf_t opf, bool metadata_op,
+			  sector_t data_offset)
 {
 	struct bio bio;
 	struct bio_vec bvec;
@@ -1199,19 +1200,54 @@ int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
 	else
 		bio_init(&bio, rdev->bdev, &bvec, 1, opf);
 
+	bio.bi_iter.bi_sector = sector + data_offset;
+	__bio_add_page(&bio, page, size, 0);
+
+	submit_bio_wait(&bio);
+
+	return !bio.bi_status;
+}
+
+/**
+ * sync_page_io_at - synchronously submit a page of IO to a device with
+ *		     the given data offset.
+ * @rdev:		device to write/read
+ * @sector:		sector to write/read (in 512-byte sectors), relative
+ *			to @data_offset
+ * @size:		size of the page, bytes
+ * @page:		page to write/read
+ * @opf:		operation flags (e.g. REQ_OP_READ)
+ * @data_offset:	data offset of @sector in @rdev
+ *
+ * Same as sync_page_io(), except that the data offset is provided by the
+ * caller. This must be used if @sector is not an array sector, because
+ * sync_page_io() chooses the data offset by comparing @sector with
+ * mddev->reshape_position, which is an array sector.
+ */
+int sync_page_io_at(struct md_rdev *rdev, sector_t sector, int size,
+		    struct page *page, blk_opf_t opf, sector_t data_offset)
+{
+	return __sync_page_io(rdev, sector, size, page, opf, false,
+			      data_offset);
+}
+EXPORT_SYMBOL_GPL(sync_page_io_at);
+
+int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
+		 struct page *page, blk_opf_t opf, bool metadata_op)
+{
+	sector_t data_offset;
+
 	if (metadata_op)
-		bio.bi_iter.bi_sector = sector + rdev->sb_start;
+		data_offset = rdev->sb_start;
 	else if (rdev->mddev->reshape_position != MaxSector &&
 		 (rdev->mddev->reshape_backwards ==
 		  (sector >= rdev->mddev->reshape_position)))
-		bio.bi_iter.bi_sector = sector + rdev->new_data_offset;
+		data_offset = rdev->new_data_offset;
 	else
-		bio.bi_iter.bi_sector = sector + rdev->data_offset;
-	__bio_add_page(&bio, page, size, 0);
+		data_offset = rdev->data_offset;
 
-	submit_bio_wait(&bio);
-
-	return !bio.bi_status;
+	return __sync_page_io(rdev, sector, size, page, opf, metadata_op,
+			      data_offset);
 }
 EXPORT_SYMBOL_GPL(sync_page_io);
 
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..a42d1ae60031 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -937,6 +937,9 @@ void md_write_metadata(struct mddev *mddev, struct md_rdev *rdev,
 extern int md_super_wait(struct mddev *mddev);
 extern int sync_page_io(struct md_rdev *rdev, sector_t sector, int size,
 		struct page *page, blk_opf_t opf, bool metadata_op);
+extern int sync_page_io_at(struct md_rdev *rdev, sector_t sector, int size,
+			   struct page *page, blk_opf_t opf,
+			   sector_t data_offset);
 extern void md_do_sync(struct md_thread *thread);
 extern void md_new_event(void);
 extern void md_allow_write(struct mddev *mddev);

