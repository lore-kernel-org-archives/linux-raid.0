Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892844;
	b=qk39Iri3BYjdJsj3Ttllc6dJ4KZf6hSZzRCBuPL7iRw2T2pD98wR1Bv/1mouZxzOi/BE
	 ZlvGUvX8iWn/a+PqVRk4BYgbe1NLdJEuq1o4iLUmlXoNEgzmsqYLh1+qMaAWAJQ+y9S8B
	 Bj3xY4RtmUijvgzWffZm+tI9Zu6GQjw0jyLxOgdBhiwuy3txuI+SvvOTJYrNBCF+O3QGi
	 JnYg/AXxH3mKGSdj0GfHyq/9nQE2iCpdQNwV2aiJATXaredlqmnKUT7HtYrDRCWmeE/Vq
	 cy++RSN1ahESxeQwuHY9a0R9mKhGU4DNrUFDzEzOclAbj0bxsFYYvZyHMC8RXkq5mqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rkqIaoSBPcVvF6WI293pNzHeQFiNghQhBVWC07T1SWk=;
	b=P0mcGa1wol16c1pmYJ3wlClqN3hUOj43CrOybEUbpJ6HytEEHbAJM96z9yF7Ujzgh7XR
	 G6uLy3zFxWdVZHco0SmklQ/T1QgAMVP7aKPMwzEsMHAl/WPCdjCyQylo+SAL8tNAQSz0g
	 yaM2PaZLi5yK1+vgmOQZsi+53PAD94Ws7L/O6ws+qqeJgnW9pr4KXGWI2N9kuLcQStQfu
	 /RxImutyCG+GjBLL26l3uFaG3ldJMzFDQbW+6zs4eho8kyjcd+WLvtpRgRPTE+BC3WraW
	 G2q8s7h43wqVcJoOkYa53eTFuGke3ZR9pa1J15hmFHS2S0TC+U205BN+wQXHdA55xHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQkmjGBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985D0606A330;
	Thu, 10 Dec 2026 08:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQkmjGBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB761F00A04;
	Thu, 10 Dec 2026 08:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892844;
	bh=rkqIaoSBPcVvF6WI293pNzHeQFiNghQhBVWC07T1SWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NQkmjGBNZtHemY4b2syio0pyx42FLpu9BRA1iSZVxOZWfSGS+nnKcn4Ow076TGkyo
	 5tN8MDsmqDw1JWpkrQowrsU7dRAm4rhr002GOQqbp6wjfN/dl2rNg48rcQKzVX0adt
	 4lj0GMayahnH7+COMQX60/wAuOyF7OqP7ql5ISTI/Lfe2JlKlzZCyxKrI5ZX1RGXG7
	 r95vRXWOOYnlJ7/upwMBL8E4reYyu1LfN6VBeGnJBdOGbK5rommuHUgZiJADJSXvqK
	 mxnNV53kZvC+3N4DnvMMOPyTdzxYvRGjXDuN22xCrdW2doLus5hywpHdC9UENvlPs8
	 z6JIvYVkY9Eew==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: use resync for llbitmap data synchronization
Date: Thu, 10 Dec 2026 16:53:33 +0800
Message-ID: <20261210085356.413116-3-yukuai@kernel.org>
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

llbitmap requests RAID456 data synchronization through lazy recovery.
md_sync_position() provides a recovery target by clearing In_sync on a
healthy member. A normal write to a newly created array can therefore
leave that member unavailable as an in-sync source until recovery ends,
although no device has failed.

The bitmap already distinguishes ranges needing synchronization from
clean and unwritten ranges. Request normal bitmap-guided resync instead,
so parity initialization does not take a healthy member out of sync.
Keep the reconstruct-write requirement for regions whose parity has not
yet been initialized.

Remove MD_RECOVERY_LAZY_RECOVER, its target selection, and the RAID5
special case now that llbitmap no longer requests artificial recovery.
Actual member replacement still clears CleanUnwritten before bitmap
skip decisions, while proactive parity initialization uses resync and
retains those bits.

Fixes: 5ab829f1971d ("md/md-llbitmap: introduce new lockless bitmap")
Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 22 +++++--------------
 drivers/md/md.c          | 47 +---------------------------------------
 drivers/md/md.h          |  2 --
 drivers/md/raid5.c       | 21 +++++-------------
 4 files changed, 12 insertions(+), 80 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 212f266d4f60..95514d621885 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -79,11 +79,11 @@
  *
  * 2.2) write new data to raid456:
  * Unwritten --StartWrite--> NeedSync
  *
  * Because the initial recover for raid456 is skipped, the xor data is not built
- * yet, the bit must be set to NeedSync first and after lazy initial recover is
+ * yet, the bit must be set to NeedSync first and after bitmap-guided resync is
  * finished, the bit will finally set to Dirty(see 5.1 and 5.4);
  *
  * 2.3) cover write
  * Clean --StartWrite--> Dirty
  *
@@ -105,14 +105,13 @@
  * By default, the old bitmap framework will recover all data, and llbitmap
  * implements this by a new helper, see llbitmap_skip_sync_blocks:
  *
  * skip recover for bits other than dirty or clean;
  *
- * 5.4) lazy initial recover for raid5:
- * By default, the old bitmap framework will only allow new recover when there
- * are spares(new disk), a new recovery flag MD_RECOVERY_LAZY_RECOVER is added
- * to perform raid456 lazy recover for set bits(from 2.2).
+ * 5.4) lazy parity initialization for raid5:
+ * Bitmap-guided resync initializes the set bits from 2.2 without temporarily
+ * taking a healthy member out of sync.
  *
  * 6. special handling for degraded array:
  *
  * - Dirty bits will never be cleared, daemon will just do nothing, so that if
  *   a disk is readded, Clean bits can be skipped with recovery;
@@ -1001,11 +1000,10 @@ static enum llbitmap_state llbitmap_state_machine(struct llbitmap *llbitmap,
 {
 	struct mddev *mddev = llbitmap->mddev;
 	enum llbitmap_state state = BitNone;
 	bool level_456 = raid_is_456(llbitmap->mddev);
 	bool need_resync = false;
-	bool need_recovery = false;
 
 	if (test_bit(BITMAP_WRITE_ERROR, &llbitmap->flags))
 		return BitNone;
 
 	if (action == BitmapActionInit) {
@@ -1065,18 +1063,11 @@ static enum llbitmap_state llbitmap_state_machine(struct llbitmap *llbitmap,
 				  jiffies + mddev->bitmap_info.daemon_sleep * HZ);
 
 		start++;
 	}
 
-	if (need_resync && level_456)
-		need_recovery = true;
-
-	if (need_recovery) {
-		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
-		set_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery);
-		md_wakeup_thread(mddev->thread);
-	} else if (need_resync) {
+	if (need_resync) {
 		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
 		set_bit(MD_RECOVERY_SYNC, &mddev->recovery);
 		md_wakeup_thread(mddev->thread);
 	}
 
@@ -1750,12 +1741,11 @@ static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 	struct llbitmap *llbitmap = mddev->bitmap;
 	unsigned long p = offset >> llbitmap->chunkshift;
 	int blocks = llbitmap->chunksize - (offset & (llbitmap->chunksize - 1));
 	enum llbitmap_state c;
 
-	if (offset == 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery) &&
-	    !test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery))
+	if (offset == 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery))
 		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
 				       BitmapActionClearUnwritten);
 
 	if (p >= llbitmap->chunks)
 		return 0;
diff --git a/drivers/md/md.c b/drivers/md/md.c
index a5230cd5b762..7a64251b26b4 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -9688,43 +9688,10 @@ static sector_t md_sync_max_sectors(struct mddev *mddev,
 	default:
 		return 0;
 	}
 }
 
-/*
- * If lazy recovery is requested and all rdevs are in sync, select the rdev with
- * the higest index to perfore recovery to build initial xor data, this is the
- * same as old bitmap.
- */
-static bool mddev_select_lazy_recover_rdev(struct mddev *mddev)
-{
-	struct md_rdev *recover_rdev = NULL;
-	struct md_rdev *rdev;
-	bool ret = false;
-
-	rcu_read_lock();
-	rdev_for_each_rcu(rdev, mddev) {
-		if (rdev->raid_disk < 0)
-			continue;
-
-		if (test_bit(Faulty, &rdev->flags) ||
-		    !test_bit(In_sync, &rdev->flags))
-			break;
-
-		if (!recover_rdev || recover_rdev->raid_disk < rdev->raid_disk)
-			recover_rdev = rdev;
-	}
-
-	if (recover_rdev) {
-		clear_bit(In_sync, &recover_rdev->flags);
-		ret = true;
-	}
-
-	rcu_read_unlock();
-	return ret;
-}
-
 static sector_t md_sync_position(struct mddev *mddev, enum sync_action action)
 {
 	sector_t start = 0;
 	struct md_rdev *rdev;
 
@@ -9752,18 +9719,10 @@ static sector_t md_sync_position(struct mddev *mddev, enum sync_action action)
 		rdev_for_each_rcu(rdev, mddev)
 			if (rdev_needs_recovery(rdev, start))
 				start = rdev->recovery_offset;
 		rcu_read_unlock();
 
-		/*
-		 * If there are no spares, and raid456 lazy initial recover is
-		 * requested.
-		 */
-		if (test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery) &&
-		    start == MaxSector && mddev_select_lazy_recover_rdev(mddev))
-			start = 0;
-
 		/* If there is a bitmap, we need to make sure all
 		 * writes that started before we added a spare
 		 * complete before we start doing a recovery.
 		 * Otherwise the write might complete and (via
 		 * bitmap_endwrite) set a bit in the bitmap after the
@@ -10330,30 +10289,28 @@ static bool md_choose_sync_action(struct mddev *mddev, int *spares)
 		    mddev->pers->check_reshape(mddev) != 0)
 			return false;
 
 		set_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
 		clear_bit(MD_RECOVERY_RECOVER, &mddev->recovery);
-		clear_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery);
 		return true;
 	}
 
 	/* Check if resync is in progress. */
 	if (mddev->resync_offset < MaxSector) {
 		remove_spares(mddev, NULL);
 		set_bit(MD_RECOVERY_SYNC, &mddev->recovery);
 		clear_bit(MD_RECOVERY_RECOVER, &mddev->recovery);
-		clear_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery);
 		return true;
 	}
 
 	/*
 	 * Remove any failed drives, then add spares if possible. Spares are
 	 * also removed and re-added, to allow the personality to fail the
 	 * re-add.
 	 */
 	*spares = remove_and_add_spares(mddev, NULL);
-	if (*spares || test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery)) {
+	if (*spares) {
 		clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
 		clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
 		clear_bit(MD_RECOVERY_REQUESTED, &mddev->recovery);
 
 		/* Start new recovery. */
@@ -10619,11 +10576,10 @@ void md_check_recovery(struct mddev *mddev)
 				set_bit(MD_RECOVERY_RUNNING, &mddev->recovery);
 				queue_work(md_misc_wq, &mddev->sync_work);
 			}
 
 			clear_bit(MD_RECOVERY_RECOVER, &mddev->recovery);
-			clear_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery);
 			clear_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
 			clear_bit(MD_SB_CHANGE_PENDING, &mddev->sb_flags);
 
 			goto unlock;
 		}
@@ -10724,11 +10680,10 @@ void md_reap_sync_thread(struct mddev *mddev)
 	clear_bit(MD_RECOVERY_DONE, &mddev->recovery);
 	clear_bit(MD_RECOVERY_SYNC, &mddev->recovery);
 	clear_bit(MD_RECOVERY_RESHAPE, &mddev->recovery);
 	clear_bit(MD_RECOVERY_REQUESTED, &mddev->recovery);
 	clear_bit(MD_RECOVERY_CHECK, &mddev->recovery);
-	clear_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery);
 	/*
 	 * We call mddev->cluster_ops->update_size here because sync_size could
 	 * be changed by md_update_sb, and MD_RECOVERY_RESHAPE is cleared,
 	 * so it is time to update size across cluster.
 	 */
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292105..487f276e8e0c 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -669,12 +669,10 @@ enum recovery_flags {
 	MD_RECOVERY_RECOVER,
 	/* reshape */
 	MD_RECOVERY_RESHAPE,
 	/* remote node is running resync thread */
 	MD_RESYNCING_REMOTE,
-	/* raid456 lazy initial recover */
-	MD_RECOVERY_LAZY_RECOVER,
 };
 
 enum md_ro_state {
 	MD_RDWR,
 	MD_RDONLY,
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57e4b54..964b749bf9a9 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4251,13 +4251,13 @@ static int handle_stripe_dirtying(struct r5conf *conf,
 		pr_debug("force RCW rmw_level=%u, resync_offset=%llu sh->sector=%llu\n",
 			 conf->rmw_level, (unsigned long long)resync_offset,
 			 (unsigned long long)sh->sector);
 	} else if (mddev->bitmap_ops && mddev->bitmap_ops->blocks_synced &&
 		   !mddev->bitmap_ops->blocks_synced(mddev, sh->sector)) {
-		/* The initial recover is not done, must read everything */
+		/* Initial parity is not built, so read everything. */
 		rcw = 1; rmw = 2;
-		pr_debug("force RCW by lazy recovery, sh->sector=%llu\n",
+		pr_debug("force RCW by llbitmap data resync, sh->sector=%llu\n",
 			 sh->sector);
 	} else for (i = disks; i--; ) {
 		/* would I have to read this buffer for read_modify_write */
 		struct r5dev *dev = &sh->dev[i];
 		if (((dev->towrite && !delay_towrite(conf, dev, s)) ||
@@ -4823,24 +4823,13 @@ static void analyse_stripe(struct stripe_head *sh, struct stripe_head_state *s)
 				set_bit(R5_ReadError, &dev->flags);
 			}
 		} else if (test_bit(In_sync, &rdev->flags))
 			set_bit(R5_Insync, &dev->flags);
 		else if (sh->sector + RAID5_STRIPE_SECTORS(conf) <=
-			 READ_ONCE(rdev->recovery_offset)) {
-			/*
-			 * in sync if:
-			 *  - normal IO, or
-			 *  - resync IO that is not lazy recovery
-			 *
-			 * For lazy recovery, we have to mark the rdev without
-			 * In_sync as failed, to build initial xor data.
-			 */
-			if (!test_bit(STRIPE_SYNCING, &sh->state) ||
-			    !test_bit(MD_RECOVERY_LAZY_RECOVER,
-				      &conf->mddev->recovery))
-				set_bit(R5_Insync, &dev->flags);
-		} else if (test_bit(R5_UPTODATE, &dev->flags) &&
+			 READ_ONCE(rdev->recovery_offset))
+			set_bit(R5_Insync, &dev->flags);
+		else if (test_bit(R5_UPTODATE, &dev->flags) &&
 			 test_bit(R5_Expanded, &dev->flags))
 			/* If we've reshaped into here, we assume it is Insync.
 			 * We will shortly update recovery_offset to make
 			 * it official.
 			 */
-- 
2.51.0
