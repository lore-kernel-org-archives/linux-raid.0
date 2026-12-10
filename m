Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892879;
	b=0IGBmK187ApxEih4hCeD9cxXh6ExeDrcJfRTucUpj1AlJf2Fa4CI/EX/qGOBKqOCM5oB
	 TZnVBOZ5ULax1MT0DbVshK31iwFrpajil5nTLE+KTZM7jbXjrVzzwkm8BXQzIVLZJi1EC
	 fJIm+Nb98G7ehYYfYc4nbssv63tDGLHRZvluDCsz5H/LbLqo9OkEMAK6fSbbgG4m4mNyy
	 C+7D4ASK/UiV0Pjy0Fgr0T9xzIo/61zroWW8mJrQN8HgrIVlFBhQCJHhW4s5AOASszLCO
	 K5RoMjgOGmGTMs0jdsIWOK8uN21H4/ogxlwLE+GZsyZfZTUOVebgST6gptvoFznQKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=38q08q7OJgc0JMKENwrQPzC4fAdnb47TFaDQ7iqcXRc=;
	b=5YqNUwu8WKy5no2JhAEW08MwzYzKCyjg/RBv9GhDCU8qYx/G686H5epWKvdr3hpFCJtu
	 U+b3fJyij7iWJVFFyhVe2P1A5bemq7czi02NweI0ZBoeUx6sk2xsPicSa3ohpQrSfqBSk
	 ecql7yZkbcJ5RFCVqsP9Se18mqjB8toCZN/i90ld25QWbZP/UbQfHlgDB/xflimafM7X9
	 /59wQyvSgp5S3kWOJAKSbYrOMr0bIPg5GJS8VN5urrmUnzjpcsbgwp/bfWG7yxXMDqhLV
	 UNw/8YzYR/8A5tCjvZ0SCrOkniArz3nddQVmUWnOsxxvWd1OQV+znk1T+PKaSIR42TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN8b8PuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F8F606A32D;
	Thu, 10 Dec 2026 08:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN8b8PuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02061F00A10;
	Thu, 10 Dec 2026 08:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892879;
	bh=38q08q7OJgc0JMKENwrQPzC4fAdnb47TFaDQ7iqcXRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SN8b8PuBlwl0BcP4kU8+2r+gmBERuYi+7F2F38xZ06GB1RV5AMnLts0h1RtqlF6nW
	 KynlXrhIK2tWczyebLMakZv/XKBYj0VtQVZBHn1LWpzCDYEZMaC8aZWQGdEugPHW7U
	 NbT6tAVQCOd2L6/4/aNBD7pCZIanDqkyfNb14Ir1UxM18JdTfHjQMqrzjCZC0HlBBh
	 ewusL0470Q0lABgmFapyi8MwPls/yPCYvNGsLh83a6bRceEG4XV10frX9mxQBy8lwp
	 nOynn5tw7KhvZ5RZCm6nPb4EPncFLHt9Id9KL9QbzBNu7SCDg2mVFQV3D2zSbzW3iJ
	 1H+Kw0yr9uWPQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: cache arrays without discard support
Date: Thu, 10 Dec 2026 16:53:49 +0800
Message-ID: <20261210085356.413116-19-yukuai@kernel.org>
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

The common discard path otherwise walks every active member even when no
member supports discard. In that case there is no member I/O to submit;
only bitmap accounting, including llbitmap state conversion, is needed.

Add MD_NO_DISCARD as a transient flag and update it with the other member
capabilities when an array is loaded or members are added or removed. The
core discard handler can use it to bypass per-member mapping and
submission.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md.c | 6 +++++-
 drivers/md/md.h | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index fac64e1ee237..6408ad9a80a4 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -442,17 +442,21 @@ EXPORT_SYMBOL(md_handle_request);
 
 void md_update_rdev_capabilities(struct mddev *mddev)
 {
 	struct md_rdev *rdev;
 	bool write_zeroes = true;
+	bool discard = false;
 
 	lockdep_assert_held(&mddev->reconfig_mutex);
 
-	rdev_for_each_active(rdev, mddev)
+	rdev_for_each_active(rdev, mddev) {
 		write_zeroes &= bdev_write_zeroes_unmap_sectors(rdev->bdev) > 0;
+		discard |= bdev_max_discard_sectors(rdev->bdev) > 0;
+	}
 
 	assign_bit(MD_HAS_WRITE_ZEROES, &mddev->flags, write_zeroes);
+	assign_bit(MD_NO_DISCARD, &mddev->flags, !discard);
 }
 EXPORT_SYMBOL_GPL(md_update_rdev_capabilities);
 
 static void md_submit_bio(struct bio *bio)
 {
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 503f10f448dd..3ef5434a8d65 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -347,10 +347,11 @@ struct md_cluster_operations;
  * @MD_HAS_SUPERBLOCK: There is persistence sb in member disks.
  * @MD_FAILLAST_DEV: Allow last rdev to be removed.
  * @MD_SERIALIZE_POLICY: Enforce write IO is not reordered, just used by raid1.
  * @MD_DM_SUSPENDING: This DM raid device is suspending.
  * @MD_HAS_WRITE_ZEROES: All active members support write zeroes with unmap.
+ * @MD_NO_DISCARD: No active member supports discard.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
  */
 enum mddev_flags {
 	MD_ARRAY_FIRST_USE,
@@ -368,10 +369,11 @@ enum mddev_flags {
 	MD_HAS_SUPERBLOCK,
 	MD_FAILLAST_DEV,
 	MD_SERIALIZE_POLICY,
 	MD_DM_SUSPENDING,
 	MD_HAS_WRITE_ZEROES,
+	MD_NO_DISCARD,
 };
 
 enum mddev_sb_flags {
 	MD_SB_CHANGE_DEVS,		/* Some device status has changed */
 	MD_SB_CHANGE_CLEAN,	/* transition to or from 'clean' */
-- 
2.51.0
