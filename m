Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892877;
	b=o1kgTEbL32aYEOR5V6Kfes8uvAOJVbTl2Na07PIHBwoUctqorFHxRIF+JbBbFCEKDlKI
	 jsLrDJOhxEAtVBBqs3cmxntLAl71WB9Y4kP3LVdCTGma7UeKQlQzQqSS10vN2qiL1NEdx
	 pjEsFLXHYxNw86/1sLdmE+3KF4/n9OoINEcbTisL2Za0MQbGUpcJmxK4eFiNeynFITSPj
	 mieRp4bMnQI/dRi4Y2zBravI7tuCm6iPXbog4l4Ey+mhUAgqQmfev2wbLCP+TgsZ0TSl8
	 nBW8d/Te7M0DYuO/EEPxQIY8kb/xxy3igdXFfvb3IUmhbsUCbASGe0781yLzvmH7WFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I6XAKnI4HHrYuEIVkSHV0WTLkXGTPSK7aodUqoiUs8Y=;
	b=MZKVHcXjdaaaxIC9/403RXoi7m3HhxmyXG1BY8rFk4KDBuebTMQMpHNaQuHlgddv5j+G
	 QFH4/StlBZEMl1mz+67khU1hWGQI3ozpxCU4hyMJskd8h4XC1B5CvqZkg+MrT4Lgp0Yo0
	 DpAusAbb0RiQjhBHc3ch9m6PJx+hAzJ7oJb9wRzaW7uZPm1KTrbOMPnu12tCAivujVe6L
	 ctSevkv8R0fe6O7cGmD12WfrgUceY4l85ZEZMdszxjV+bbUiJpJcWMiIWWHuYfW815sEW
	 oamyo26xJBTQ6JAtNHzTgplCTlZ5cb1RWcBHgBWB66sE9JtJf4Hy50JwuF5oJv+2U5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTuXd0s5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4487B60A3802;
	Thu, 10 Dec 2026 08:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTuXd0s5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8048C1F00A18;
	Thu, 10 Dec 2026 08:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892877;
	bh=I6XAKnI4HHrYuEIVkSHV0WTLkXGTPSK7aodUqoiUs8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iTuXd0s5cnQzYa2fxIx4NqlPMc+4aUyCyS4ZHac2dI3qjZPdPaeTMbVZL4KZ1kQ5N
	 n7bcUEv8OaSBnOBfzNLLXYifnuak+xXPOkCirnpaU87t4uJKqXhVTPQ83e9FuayVcx
	 kiOlRgWTX6SOKjRijqjX/+vv7/doInVibB/UEbH7zEplsTu6zwTN43MyTvQEUpFQBC
	 up/FNdPvuzsLFg+WZojMC+5wJclDf0yGOV6OmYrA4EV2s69McIMDR0ZpU99yVGdW4m
	 iO6HsSPr/Ux4T3KnvWETF+Pn1xdVDDurTG+7tbQJE79X00BkE96su91SnWcODMv47W
	 dTGwTlsEhG3rg==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: cache write zeroes support
Date: Thu, 10 Dec 2026 16:53:48 +0800
Message-ID: <20261210085356.413116-18-yukuai@kernel.org>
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

raid5_discard_limits() walks the active member set for every llbitmap
discard to determine whether write zeroes with unmap can be used. This is
configuration state, so checking it in the I/O path is unnecessary.

Add MD_HAS_WRITE_ZEROES as a transient mddev flag. Recompute member
capabilities when an array is loaded and after a personality successfully
adds or removes a member, the points where the active configuration
changes.

Use the cached flag in the RAID5 llbitmap discard path.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md.c    | 22 +++++++++++++++++++++-
 drivers/md/md.h    |  3 +++
 drivers/md/raid5.c | 15 ++-------------
 3 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index e1d645d969ed..fac64e1ee237 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -438,10 +438,24 @@ bool md_handle_request(struct mddev *mddev, struct bio *bio)
 	percpu_ref_put(&mddev->active_io);
 	return true;
 }
 EXPORT_SYMBOL(md_handle_request);
 
+void md_update_rdev_capabilities(struct mddev *mddev)
+{
+	struct md_rdev *rdev;
+	bool write_zeroes = true;
+
+	lockdep_assert_held(&mddev->reconfig_mutex);
+
+	rdev_for_each_active(rdev, mddev)
+		write_zeroes &= bdev_write_zeroes_unmap_sectors(rdev->bdev) > 0;
+
+	assign_bit(MD_HAS_WRITE_ZEROES, &mddev->flags, write_zeroes);
+}
+EXPORT_SYMBOL_GPL(md_update_rdev_capabilities);
+
 static void md_submit_bio(struct bio *bio)
 {
 	const int rw = bio_data_dir(bio);
 	struct mddev *mddev = bio->bi_bdev->bd_disk->private_data;
 
@@ -3060,10 +3074,11 @@ static int add_bound_rdev(struct md_rdev *rdev)
 		err = mddev->pers->hot_add_disk(mddev, rdev);
 		if (err) {
 			md_kick_rdev_from_array(rdev);
 			return err;
 		}
+		md_update_rdev_capabilities(mddev);
 	}
 	sysfs_notify_dirent_safe(rdev->sysfs_state);
 
 	set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
 	if (mddev->degraded)
@@ -3409,12 +3424,14 @@ slot_store(struct md_rdev *rdev, const char *buf, size_t len)
 		clear_bit(Bitmap_sync, &rdev->flags);
 		err = rdev->mddev->pers->hot_add_disk(rdev->mddev, rdev);
 		if (err) {
 			rdev->raid_disk = -1;
 			return err;
-		} else
+		} else {
+			md_update_rdev_capabilities(rdev->mddev);
 			sysfs_notify_dirent_safe(rdev->sysfs_state);
+		}
 		/* failure here is OK */;
 		sysfs_link_rdev(rdev->mddev, rdev);
 		/* don't wakeup anyone, leave that to userspace. */
 	} else {
 		if (slot >= rdev->mddev->raid_disks &&
@@ -6939,10 +6956,11 @@ int md_run(struct mddev *mddev)
 		mddev->sysfs_completed = sysfs_get_dirent_safe(mddev->kobj.sd, "sync_completed");
 		mddev->sysfs_degraded = sysfs_get_dirent_safe(mddev->kobj.sd, "degraded");
 	} else if (mddev->ro == MD_AUTO_READ)
 		mddev->ro = MD_RDWR;
 
+	md_update_rdev_capabilities(mddev);
 	atomic_set(&mddev->max_corr_read_errors,
 		   MD_DEFAULT_MAX_CORRECTED_READ_ERRORS);
 	mddev->safemode = 0;
 	if (mddev_is_clustered(mddev))
 		mddev->safemode_delay = 0;
@@ -10263,10 +10281,11 @@ static int remove_spares(struct mddev *mddev, struct md_rdev *this)
 		if ((this == NULL || rdev == this) && rdev_removeable(rdev) &&
 		    !mddev->pers->hot_remove_disk(mddev, rdev)) {
 			sysfs_unlink_rdev(mddev, rdev);
 			rdev->saved_raid_disk = rdev->raid_disk;
 			rdev->raid_disk = -1;
+			md_update_rdev_capabilities(mddev);
 			removed++;
 		}
 	}
 
 	if (removed && mddev->kobj.sd)
@@ -10299,10 +10318,11 @@ static int remove_and_add_spares(struct mddev *mddev,
 			continue;
 		if (!test_bit(Journal, &rdev->flags))
 			rdev->recovery_offset = 0;
 		if (mddev->pers->hot_add_disk(mddev, rdev) == 0) {
 			/* failure here is OK */
+			md_update_rdev_capabilities(mddev);
 			sysfs_link_rdev(mddev, rdev);
 			if (!test_bit(Journal, &rdev->flags))
 				spares++;
 			md_new_event();
 			set_bit(MD_SB_CHANGE_DEVS, &mddev->sb_flags);
diff --git a/drivers/md/md.h b/drivers/md/md.h
index db7d336786fe..503f10f448dd 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -346,10 +346,11 @@ struct md_cluster_operations;
  * @MD_DELETED: This device is being deleted
  * @MD_HAS_SUPERBLOCK: There is persistence sb in member disks.
  * @MD_FAILLAST_DEV: Allow last rdev to be removed.
  * @MD_SERIALIZE_POLICY: Enforce write IO is not reordered, just used by raid1.
  * @MD_DM_SUSPENDING: This DM raid device is suspending.
+ * @MD_HAS_WRITE_ZEROES: All active members support write zeroes with unmap.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
  */
 enum mddev_flags {
 	MD_ARRAY_FIRST_USE,
@@ -366,10 +367,11 @@ enum mddev_flags {
 	MD_DELETED,
 	MD_HAS_SUPERBLOCK,
 	MD_FAILLAST_DEV,
 	MD_SERIALIZE_POLICY,
 	MD_DM_SUSPENDING,
+	MD_HAS_WRITE_ZEROES,
 };
 
 enum mddev_sb_flags {
 	MD_SB_CHANGE_DEVS,		/* Some device status has changed */
 	MD_SB_CHANGE_CLEAN,	/* transition to or from 'clean' */
@@ -969,10 +971,11 @@ struct mddev *md_alloc(dev_t dev, char *name);
 void mddev_put(struct mddev *mddev);
 extern int md_run(struct mddev *mddev);
 extern int md_start(struct mddev *mddev);
 extern void md_stop(struct mddev *mddev);
 extern void md_stop_writes(struct mddev *mddev);
+void md_update_rdev_capabilities(struct mddev *mddev);
 extern int md_rdev_init(struct md_rdev *rdev);
 extern void md_rdev_clear(struct md_rdev *rdev);
 
 extern bool md_handle_request(struct mddev *mddev, struct bio *bio);
 extern int mddev_suspend(struct mddev *mddev, bool interruptible);
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 241c2c75df91..3a2222d66089 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -1132,28 +1132,16 @@ static void defer_issue_bios(struct r5conf *conf, sector_t sector,
 	spin_unlock(&conf->pending_bios_lock);
 
 	dispatch_bio_list(&tmp);
 }
 
-static bool raid5_all_disks_support_wzeroes_unmap(struct mddev *mddev)
-{
-	struct md_rdev *rdev;
-
-	rdev_for_each_active(rdev, mddev) {
-		if (!bdev_write_zeroes_unmap_sectors(rdev->bdev))
-			return false;
-	}
-
-	return true;
-}
-
 static bool raid5_discard_limits(struct mddev *mddev, struct bio *bi)
 {
 	struct r5conf *conf = mddev->private;
 
 	if (mddev->bitmap_id == ID_LLBITMAP)
-		return raid5_all_disks_support_wzeroes_unmap(mddev);
+		return test_bit(MD_HAS_WRITE_ZEROES, &mddev->flags);
 
 	if (!conf->raid5_discard_unsupported)
 		return true;
 
 	/*
@@ -8946,10 +8934,11 @@ static int raid5_start_reshape(struct mddev *mddev)
 					else
 						WRITE_ONCE(rdev->recovery_offset, 0);
 
 					/* Failure here is OK */
 					sysfs_link_rdev(mddev, rdev);
+					md_update_rdev_capabilities(mddev);
 				}
 			} else if (rdev->raid_disk >= conf->previous_raid_disks
 				   && !test_bit(Faulty, &rdev->flags)) {
 				/* This is a spare that was manually added */
 				set_bit(In_sync, &rdev->flags);
-- 
2.51.0
