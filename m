Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328072;
	b=dHaLtOcZjz4/30w6kmW9KgeajVOg90af8hpNYTtVyGzaaFEkG65p+6PfVzcykDNhehsc
	 jK2MS3yHi+NplPXv5puD1eYy6BRE5j0MHFNf90Rim67XZppdUejWl/jtRJlosRLeAZljd
	 8MhY01E0rNFPzbTwkAAeA1iDWD/DNNQ9uleLck6aJQIHeqKGWVhQCGwJ/OvtPCtYxQ49A
	 rbIcQ6KVxl5ix+PQIUL9OCWrBCPPG/g+R7aIp7wbgEiyWtjgnGk+cVn4EpGroC88K7kFE
	 S433q2Zo2NNUJToybKyVT2mL3eIvSO1IvP74EJj1o8kje5YPoN9lJ28aMQU38Z0F6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328072;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RwEnl2AK185YeyIOr4zYhcto58aak7YkxDTh0ISFrAw=;
	b=4vm7y3vB7gOzyy2m1ggnSfIcfheJZ+xGmAExEdRBaLZVhqjK1KgJE8fbkDr3BndkCw4y
	 W4BIaPLKD2A31hA/gMh+7/y4EbxxJcCIu5HQagrXon893U9nvMGgcksXlAE+X3soNoiF7
	 34lIE1+i3RUjzWXvoH0U7g1CE7o6MW22mFhZZSzmsisco9tvyeqG0gEDh+GMJcY3HZRoC
	 i3g7nKznGB+U5dWSBhdTzWCXoQfc7j1dxO3iiLCxzPQNtHUK3G6+vaqCA2e+3welkEiem
	 s184/nWO5sz76jfM88BEhCzX6DbmWyYWQ9Ltt6Yrh81RQE/3obcMGZv86L+3S/Ag+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wv7EpL1g;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE521606A33F;
	Tue, 15 Dec 2026 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE521606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wv7EpL1g
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797328069; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=RwEnl2AK185YeyIOr4zYhcto58aak7YkxDTh0ISFrAw=;
	b=wv7EpL1gw676AjXCDiDQWPyuL/EHgpx5dzusbz0ruBh2Zf4kg2ikZVMujiSjRGeJrOnal8WHArOLLoF/4jN9DykzZ35rGONem17mXmWVnS36cPfdKgaPE00/V6RPeM1N7X5U92p9fOXbncf4VTv9r5vWTEdfOMDuzLR2YoIWhw4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHPZNP5_1797328067;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHPZNP5_1797328067 cluster:ay36)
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
Subject: [PATCH 6.6.y 16/17] dm-raid: only requeue bios when dm is suspending
Date: Tue, 15 Dec 2026 17:47:36 +0800
Message-Id: <20261215094737.97638-17-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <20261215094737.97638-16-yunye.zhao@linux.alibaba.com>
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
 <20261215094737.97638-16-yunye.zhao@linux.alibaba.com>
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

[ Upstream commit 97cb8be0fd4c50d310988e0822f7e91d1711e6f8 ]

returning DM_MAPIO_REQUEUE from the target map() function only requeues
the bio during noflush suspends. During regular operations or during
flushing suspends, it fails the bio. Failing the bio during flushing
suspends is the correct behavior here. We cannot handle the bio, and we
cannot suspends while it is outstanding. But during normal operations,
we should not push the bio back to dm. Instead, wait for the reshape
to be resumed.

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>

[yunye: added the mddev_is_dm() helper from upstream 176df894d797 ("md: add
 a mddev_is_dm helper") and used it in md_handle_request() (replacing the
 open-coded !mddev->gendisk from patch 12); appended only MD_DM_SUSPENDING
 to enum mddev_flags (6.6 lacks MD_HAS_SUPERBLOCK/MD_FAILLAST_DEV/
 MD_SERIALIZE_POLICY); kept the 6.6 raid_postsuspend() locking.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/dm-raid.c |  6 ++++++
 drivers/md/md.c      |  2 +-
 drivers/md/md.h      | 10 ++++++++++
 drivers/md/raid5.c   |  7 +++++--
 4 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index f202d56b37af..f1528b4fda49 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -3817,6 +3817,7 @@ static void raid_presuspend(struct dm_target *ti)
 	 * resume, raid_postsuspend() is too late.
 	 */
 	set_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
+	set_bit(MD_DM_SUSPENDING, &mddev->flags);
 
 	if (!reshape_interrupted(mddev))
 		return;
@@ -3833,13 +3834,16 @@ static void raid_presuspend(struct dm_target *ti)
 static void raid_presuspend_undo(struct dm_target *ti)
 {
 	struct raid_set *rs = ti->private;
+	struct mddev *mddev = &rs->md;
 
+	clear_bit(MD_DM_SUSPENDING, &mddev->flags);
 	clear_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
 }
 
 static void raid_postsuspend(struct dm_target *ti)
 {
 	struct raid_set *rs = ti->private;
+	struct mddev *mddev = &rs->md;
 
 	if (!test_and_set_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags)) {
 		/*
@@ -3851,6 +3855,8 @@ static void raid_postsuspend(struct dm_target *ti)
 		mddev_suspend(&rs->md);
 		mddev_unlock(&rs->md);
 	}
+	clear_bit(MD_DM_SUSPENDING, &mddev->flags);
+
 }
 
 static void attempt_restore_of_faulty_devices(struct raid_set *rs)
diff --git a/drivers/md/md.c b/drivers/md/md.c
index dd6ec4c32d17..98c3dcc3d71f 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -400,7 +400,7 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 	}
 	if (!mddev->pers->make_request(mddev, bio)) {
 		percpu_ref_put(&mddev->active_io);
-		if (!mddev->gendisk && mddev->pers->prepare_suspend)
+		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend)
 			return false;
 		goto check_suspended;
 	}
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 93770b40b21f..a05d128b8acf 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -256,6 +256,7 @@ struct md_cluster_info;
  *		   array is ready yet.
  * @MD_BROKEN: This is used to stop writes and mark array as failed.
  * @MD_DELETED: This device is being deleted
+ * @MD_DM_SUSPENDING: This DM raid device is suspending.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
  */
@@ -273,6 +274,7 @@ enum mddev_flags {
 	MD_NOT_READY,
 	MD_BROKEN,
 	MD_DELETED,
+	MD_DM_SUSPENDING,
 };
 
 enum mddev_sb_flags {
@@ -583,6 +585,14 @@ static inline bool md_is_rdwr(struct mddev *mddev)
 	return (mddev->ro == MD_RDWR);
 }
 
+/*
+ * MD devices can be used undeneath by DM, in which case ->gendisk is NULL.
+ */
+static inline bool mddev_is_dm(struct mddev *mddev)
+{
+	return !mddev->gendisk;
+}
+
 static inline bool is_md_suspended(struct mddev *mddev)
 {
 	return percpu_ref_is_dying(&mddev->active_io);
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index a0cf3b1fbfb5..1bf829fd5709 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6142,8 +6142,11 @@ static enum stripe_result make_stripe_request(struct mddev *mddev,
 	raid5_release_stripe(sh);
 out:
 	if (ret == STRIPE_SCHEDULE_AND_RETRY && reshape_interrupted(mddev)) {
-		bi->bi_status = BLK_STS_RESOURCE;
-		ret = STRIPE_WAIT_RESHAPE;
+		if (!mddev_is_dm(mddev) ||
+		    test_bit(MD_DM_SUSPENDING, &mddev->flags)) {
+			bi->bi_status = BLK_STS_RESOURCE;
+			ret = STRIPE_WAIT_RESHAPE;
+		}
 		pr_err_ratelimited("dm-raid456: io across reshape position while reshape can't make progress");
 	}
 	return ret;
-- 
2.19.1.6.gb485710b

