Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415491;
	b=q0P38wBFeLlzG6bZb5KY8Rriy4m+TnzvAUaILzw/Nbcm2aV007Y/r2n/4MrJ8d5h9XTP
	 +YCdJ4EC7mzep0gL1C9afAYqmyqkQZShaMjmh/CqtSSIjd+nyEOupni51UwWaHpdkbN+a
	 30BvpSmiVd6vkQZx8JKehzZCfmfXDzlhOysOBVk2Ag/ZA6cXlZgXFlgFjusi4crW+SlMX
	 2cWSPkJsNCPRGhk4lBW7orWZXrd0oI/n3+U9FieMqwAax0UBFr/iRxeMmshq5PzjZCUML
	 k9iQU8o5cEp7doNexAO6gqm78nNytqBF3a0ijIqVwvtx/hUkCUJvK+rQkylYIU5TvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415491;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wqNee9QKvI6Pyf9KnnY0CBhXtg4/Vz/7/MFTjT0i9cU=;
	b=A90N6pRDoZwQvyj5cEGlJNACxHtb5VC5YCCR74OTx8fdKPAnwxGGXW4KsWzecNwilNdt
	 KWTsVC5F1uq7ofwg3hUtw7TWHC3U1rlana/31SBlTo+pG1k7HXu0KsoQDqt70Fp1gvFOp
	 +PofRGjyGbNcGEpqpJifltB5RDKBYp5WSprR7rZiwyPNDPbcCQe5LWgTwl+vkDIBdD7tx
	 U6QkKgxb3UWI9RyuYBqu7dMC8uzoXGEKrzIumTuqWUaOHaGr2sKStzVfmNk+JV9VK/ID4
	 ptbhdh8/yvG11f4FycdTQjsT/WHH+5zL683/tKvaoEwt+e30ABzEa8vN5t2J3EnFxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ycpmXaK4;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109A5606A697;
	Wed, 16 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109A5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ycpmXaK4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797415487; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=wqNee9QKvI6Pyf9KnnY0CBhXtg4/Vz/7/MFTjT0i9cU=;
	b=ycpmXaK4pyoi/VLAcVO0BwiQcLQPw+PsTkw9zbeiZf5h12YUkRyk1AxG01z97njksrv2VqO94ddpT/NBT0fptNOrzSGJwaf6WD/umpaP2b8DhfmJdwf89hC9m8H05ysG7IcvBsjt7dzQak5ec3teIZ2s2IbMOfmX3wril3EoM4U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHXz2Lt_1797415486;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XHXz2Lt_1797415486 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:04:46 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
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
	Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.6.y v2 18/19] dm-raid: only requeue bios when dm is suspending
Date: Wed, 16 Dec 2026 18:04:33 +0800
Message-Id: <371cf578a976de42322458900d32d0c01093a682.1797408898.git.yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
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

[yunye: added mddev_is_dm() from 176df894d797 ("md: add a mddev_is_dm
 helper") and only MD_DM_SUSPENDING to enum mddev_flags; kept the 6.6
 raid_postsuspend() locking. 6.6 lacks 03e792eaf18e ("md: change the
 return value type of md_write_start to void"), so md_write_start() is
 still bool. Gate the dm requeue in md_handle_request() on
 MD_DM_SUSPENDING so that only the STRIPE_WAIT_RESHAPE wait is requeued to
 dm, matching the upstream behaviour of requeuing only reshape waits.]
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/dm-raid.c |  6 ++++++
 drivers/md/md.c      |  3 ++-
 drivers/md/md.h      | 10 ++++++++++
 drivers/md/raid5.c   |  7 +++++--
 4 files changed, 23 insertions(+), 3 deletions(-)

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
index 7a7a3fba2fa7..4bb114a9f115 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -400,7 +400,8 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 	}
 	if (!mddev->pers->make_request(mddev, bio)) {
 		percpu_ref_put(&mddev->active_io);
-		if (!mddev->gendisk && mddev->pers->prepare_suspend)
+		if (mddev_is_dm(mddev) && mddev->pers->prepare_suspend &&
+		    test_bit(MD_DM_SUSPENDING, &mddev->flags))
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

