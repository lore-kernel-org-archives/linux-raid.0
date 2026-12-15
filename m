Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328078;
	b=WyxMsUrWlyWWcz2S6Do53n5RaD76S7nqVxQeYEkmDS0R8eyEampHWsNypFP0lvq4+PMP
	 ErGc879Oj1aIgFZYpxQVoz2iqIleHwZF8lvZXjO+qQ4mgysXqr59NTDMKS6KjcFPm0SbJ
	 9P5TK1XkO+Gbmtr4x+3s6AGE4b1/YzVQFNTPKe8Zv+xbrbGn04VBj0B7pbofNK8FTCPju
	 CSHFOz5ad/EOAHVKpbpAtHNPu37y9KGyRkcY+I8FPYNVN2k5uaDWBt4+wzpViLvVJf96u
	 +iydom27mdugLgWvUgm/R7Pvh1ltwaKuCETkf8P3NUVAhF298KHfw3b68i5hHUtYvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328078;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C5oL1n5EBgtS1vUycNbigH8WV6Ghu9a7m0twwbFV7gQ=;
	b=tv4w/+XL3Gb7xt8Gera4RmLBaFbMA2FF65ik1Jll1A0o8B17RxPL/3+Y9K7uxQyAoGhM
	 GcPOw4cKLPNaKsggKOKGSYdkkfTguIQIJo4AijShsXuA0ZZza/JZ0QP1EuYXrW7XIcAvZ
	 6CU92TAKRThNVlEJY/t73u79bFd59oysBw953XG0dwuNxfIvuGhdhay1IW0AF0vHlLjJL
	 GnRrlxCCo2LUkbpKf74s5sCKAKmnNwcHnM+bfkIp6skHFAkd2bS7CRxFwxcDGJz+9HXlY
	 pGVASvUHznWmiLzL6nMIodrFbYMQxjwL5jIAr6UAc91Uoa+YftYBFDWn3Gum75WLQXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uQOZezOZ;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D0960A5BC7;
	Tue, 15 Dec 2026 09:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D0960A5BC7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uQOZezOZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328068; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=C5oL1n5EBgtS1vUycNbigH8WV6Ghu9a7m0twwbFV7gQ=;
	b=uQOZezOZKAW3W7TACKfQ+tFx5CaHiNicCgB9n6wSXks9LHOfdwo8fv04lVJNQRGz7+/X7TA6AQVDersrXQvCJ4E5w6j9yzo+T7rl01PAwcTiPOrBU/RIfixD3EWYp0ny7WP+ptWSWuJTMWGadVdI0qCI/vDRnulIYsJAia9mF8U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNOo_1797328066;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNOo_1797328066 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 17:47:47 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y 15/17] md/raid5: Fix UAF on IO across the reshape position
Date: Tue, 15 Dec 2026 17:47:35 +0800
Message-Id: <20261215094737.97638-16-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-12-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-15-yunye.zhao@linux.alibaba.com>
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

From: Benjamin Marzinski <bmarzins@redhat.com>

[ Upstream commit 418b3e64e4459feb3f75979de9ec89e085745343 ]

If make_stripe_request() returns STRIPE_WAIT_RESHAPE,
raid5_make_request() will free the cloned bio. But raid5_make_request()
can call make_stripe_request() multiple times, writing to the various
stripes. If that bio got added to the toread or towrite lists of a
stripe disk in an earlier call to make_stripe_request(), then it's not
safe to just free the bio if a later part of it is found to cross the
reshape position. Doing so can lead to a UAF error, when bio_endio()
is called on the bio for the earlier stripes.

Instead, raid5_make_request() needs to wait until all parts of the bio
have called bio_endio(). To do this, bios that cross the reshape
position while the reshape can't make progress are flagged as needing to
wait for all parts to complete. When raid5_make_request() has a bio that
failed make_stripe_request() with STRIPE_WAIT_RESHAPE, it sets
bi->bi_private to a completion struct and waits for completion after
ending the bio.  When the bio_endio() is called for the last time on a
clone bio with bi->bi_private set, it wakes up the waiter. This
guarantees that raid5_make_request() doesn't return until the cloned bio
needing a retry for io across the reshape boundary is safely cleaned up.

There is a simple reproducer available at [1]. Compile the kernel with
KASAN for more useful reporting when the error is triggered (this is not
necessary to see the bug).

[1] https://gist.github.com/bmarzins/e48598824305cf2171289e47d7241fa5

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
Reviewed-by: Xiao Ni <xni@redhat.com>
Link: https://lore.kernel.org/r/20260408043548.1695157-1-bmarzins@redhat.com
Signed-off-by: Yu Kuai <yukuai@fnnas.com>

[yunye: kept the 6.6 'mddev->bitmap' check instead of md_bitmap_enabled().]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/md.c    | 31 ++++++++-----------------------
 drivers/md/md.h    |  1 -
 drivers/md/raid5.c |  7 ++++++-
 3 files changed, 14 insertions(+), 25 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 3b1b1205ff67..dd6ec4c32d17 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -8913,9 +8913,11 @@ static void md_bitmap_end(struct mddev *mddev, struct md_io_clone *md_io_clone)
 
 static void md_end_clone_io(struct bio *bio)
 {
-	struct md_io_clone *md_io_clone = bio->bi_private;
+	struct md_io_clone *md_io_clone = container_of(bio, struct md_io_clone,
+						       bio_clone);
 	struct bio *orig_bio = md_io_clone->orig_bio;
 	struct mddev *mddev = md_io_clone->mddev;
+	struct completion *reshape_completion = bio->bi_private;
 
 	if (bio_data_dir(orig_bio) == WRITE && mddev->bitmap)
 		md_bitmap_end(mddev, md_io_clone);
@@ -8927,7 +8929,10 @@ static void md_end_clone_io(struct bio *bio)
 		bio_end_io_acct(orig_bio, md_io_clone->start_time);
 
 	bio_put(bio);
-	bio_endio(orig_bio);
+	if (unlikely(reshape_completion))
+		complete(reshape_completion);
+	else
+		bio_endio(orig_bio);
 	percpu_ref_put(&mddev->active_io);
 }
 
@@ -8953,7 +8958,7 @@ static void md_clone_bio(struct mddev *mddev, struct bio **bio)
 	}
 
 	clone->bi_end_io = md_end_clone_io;
-	clone->bi_private = md_io_clone;
+	clone->bi_private = NULL;
 	*bio = clone;
 }
 
@@ -8964,26 +8969,6 @@ void md_account_bio(struct mddev *mddev, struct bio **bio)
 }
 EXPORT_SYMBOL_GPL(md_account_bio);
 
-void md_free_cloned_bio(struct bio *bio)
-{
-	struct md_io_clone *md_io_clone = bio->bi_private;
-	struct bio *orig_bio = md_io_clone->orig_bio;
-	struct mddev *mddev = md_io_clone->mddev;
-
-	if (bio_data_dir(orig_bio) == WRITE && mddev->bitmap)
-		md_bitmap_end(mddev, md_io_clone);
-
-	if (bio->bi_status && !orig_bio->bi_status)
-		orig_bio->bi_status = bio->bi_status;
-
-	if (md_io_clone->start_time)
-		bio_end_io_acct(orig_bio, md_io_clone->start_time);
-
-	bio_put(bio);
-	percpu_ref_put(&mddev->active_io);
-}
-EXPORT_SYMBOL_GPL(md_free_cloned_bio);
-
 /* md_allow_write(mddev)
  * Calling this ensures that the array is marked 'active' so that writes
  * may proceed without blocking.  It is important to call this before
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 231502e039f3..93770b40b21f 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -812,7 +812,6 @@ extern void md_finish_reshape(struct mddev *mddev);
 void md_submit_discard_bio(struct mddev *mddev, struct md_rdev *rdev,
 			struct bio *bio, sector_t start, sector_t size);
 void md_account_bio(struct mddev *mddev, struct bio **bio);
-void md_free_cloned_bio(struct bio *bio);
 
 extern bool __must_check md_flush_request(struct mddev *mddev, struct bio *bio);
 extern void md_super_write(struct mddev *mddev, struct md_rdev *rdev,
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index ff01c868be41..a0cf3b1fbfb5 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6305,7 +6305,12 @@ static bool raid5_make_request(struct mddev *mddev, struct bio * bi)
 	if (rw == WRITE)
 		md_write_end(mddev);
 	if (res == STRIPE_WAIT_RESHAPE) {
-		md_free_cloned_bio(bi);
+		DECLARE_COMPLETION_ONSTACK(done);
+		WRITE_ONCE(bi->bi_private, &done);
+
+		bio_endio(bi);
+
+		wait_for_completion(&done);
 		return false;
 	}
 
-- 
2.19.1.6.gb485710b

