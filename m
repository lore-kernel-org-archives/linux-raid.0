Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892875;
	b=ivAVw83PVG0sYdyRJhvBIeJh71Un4BsaP7YiSNRwBdVWRuidvkt7Bqje+NRTLk02S2As
	 BSeEY+cZb2bOnGuslJXy0b5L67U5ARUfuHJx3EY8vLv62G7pEam3cw48LfuMax+3eNfH6
	 q7Nq890xmeuivp3lPF46jNtuzBlzY+4V80tS1eXUEj5lcjBT59CbK4bQO3qJRP/wurGV2
	 CsGT3e6gr5NTmBTF9DqR2r3hgsbOGDlF/DrSN2V86Fo7KXwPOKKWzGYC4kdYIwst8OtKp
	 aOAKTmu3Md6yAHtEOeXR/27Yj69YkKvA+Pn72ddezl4dLPubDXArgsRksGr4gKSL4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uk495mOOaOz96BQdcPXRPp16o/uRgYDeh9NTA1mY0Dc=;
	b=PzT/pjcQd/EkplDA0L3c7Y+koOR4EgN2EXyC1YBoLCIHTz667rKxrG2oZeIb3mNs9OJ7
	 l8yBnDZnrNllApijKr8ljpRb4NjWJW0g3Ez4ycwZ4qbY/LTJWPMFJj0rYaUuZklB5ihnb
	 ORMWlQ/kHxOIJH5l5xxM3/MZgqvQ570oQ1JgOzzJO6IAeKeiVctJX5IXVKwgRbQYC+taX
	 cgh/gNWClNpV8X9xTZ4UTOtbjVbNdXwsa4ATZg+AbN48dZsv9TX2JQllkT2/X00D0okuA
	 qigg4SHOwzS2HdDtfSDQzhGKkrEfEtEKeTYUxLpalPr7JcfO1bhVdyKYnwZNezh9LWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvixxEtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC82606A6A4;
	Thu, 10 Dec 2026 08:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvixxEtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E121F00A13;
	Thu, 10 Dec 2026 08:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892875;
	bh=uk495mOOaOz96BQdcPXRPp16o/uRgYDeh9NTA1mY0Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JvixxEttxuZzm1LlKuaCYj1AZcCXO320gH5baLXGj2/orYGx04MnhipdrcWvLsreJ
	 OHf0qf18ygYHhwV8tzITTPoAbV8HXqNiA/GLaObRJQqeznneUeEJJ8eV11SLB6eRVs
	 kuK4FEZF6vD/k5NA0eF6TTu4T3Im6q8O8CEQ+JtoeUpqb1B15bBPSFUoOMgo2d1bYK
	 o3K2tpLDwrKkapevGleEWaFZ7ZeMDm+f9qf29DPWIMwFAyYltOWV2f0Qbpeyvve6Ou
	 J2jUWJuDLOz3DpfOVd+gcLeCVmXIe1KKep5h3KTStxLwQrNNYssR9KCiXpWNOSLpg6
	 mdC0vcx+VAvEQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: add md_account_bio_range() helper
Date: Thu, 10 Dec 2026 16:53:47 +0800
Message-ID: <20261210085356.413116-17-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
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

From: Yu Kuai <yukuai@fygo.io>

md_account_bio() always accounts the bio's current sector range. Some
callers need to account a different range while retaining the original bio
iterator for completion.

Pass an explicit offset and length to md_clone_bio(), factor
md_account_bio_range(), and keep md_account_bio() as a wrapper for the full
bio range.

No functional change.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 5b19b0c4cd5d..e1d645d969ed 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9621,11 +9621,16 @@ void md_mark_discard_unsupported(struct bio *bio)
 {
 	bio->bi_end_io = md_end_clone_discard_unsupported;
 }
 EXPORT_SYMBOL_GPL(md_mark_discard_unsupported);
 
-static void md_clone_bio(struct mddev *mddev, struct bio **bio)
+/*
+ * @offset and @sectors are the array range to account; they may differ
+ * from the cloned bio's iterator range.
+ */
+static void md_clone_bio(struct mddev *mddev, struct bio **bio,
+			 sector_t offset, unsigned long sectors)
 {
 	struct block_device *bdev = (*bio)->bi_bdev;
 	struct md_io_clone *md_io_clone;
 	struct bio *clone =
 		bio_alloc_clone(bdev, *bio, GFP_NOIO, &mddev->io_clone_set);
@@ -9637,27 +9642,34 @@ static void md_clone_bio(struct mddev *mddev, struct bio **bio)
 	if (blk_queue_io_stat(bdev->bd_disk->queue))
 		md_io_clone->start_time = bio_start_io_acct(*bio);
 	else
 		md_io_clone->start_time = 0;
 
-	if (bio_data_dir(*bio) == WRITE && bio_sectors(*bio) &&
+	if (bio_data_dir(*bio) == WRITE && sectors &&
 	    md_bitmap_enabled(mddev, false)) {
-		md_io_clone->offset = (*bio)->bi_iter.bi_sector;
-		md_io_clone->sectors = bio_sectors(*bio);
+		md_io_clone->offset = offset;
+		md_io_clone->sectors = sectors;
 		md_io_clone->rw = op_stat_group(bio_op(*bio));
 		md_bitmap_start(mddev, md_io_clone);
 	}
 
 	clone->bi_end_io = md_end_clone_io;
 	clone->bi_private = NULL;
 	*bio = clone;
 }
 
-void md_account_bio(struct mddev *mddev, struct bio **bio)
+static void md_account_bio_range(struct mddev *mddev, struct bio **bio,
+				 sector_t offset, unsigned long sectors)
 {
 	percpu_ref_get(&mddev->active_io);
-	md_clone_bio(mddev, bio);
+	md_clone_bio(mddev, bio, offset, sectors);
+}
+
+void md_account_bio(struct mddev *mddev, struct bio **bio)
+{
+	md_account_bio_range(mddev, bio, (*bio)->bi_iter.bi_sector,
+			     bio_sectors(*bio));
 }
 EXPORT_SYMBOL_GPL(md_account_bio);
 
 /* md_allow_write(mddev)
  * Calling this ensures that the array is marked 'active' so that writes
-- 
2.51.0
