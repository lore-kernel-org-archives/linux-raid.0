Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255928;
	b=CgqZql3SXkCGy8J8drKMjUsayq0ekqcl/R4kvgHWSWlaVhGvlwrZE6hybKBw7npft2+d
	 VboNv82e3Dz628bhM9s7bGeEY4kvzJFouNuoK0G9Z/Tj8lZsnXyupaoEcUub8j7pvY4Ot
	 PI6HS3ShbH1NQaLRBvV6VCww+4pFDVxcEVy5t12TkMTxygacN0ltj83OcwDg99Kd95rpl
	 nphaoMsX4ZzYPISyKsWKwxTDTeB/L/6WihNCwS5wDDIspP8gdn3Ygcq5ZvJ7Wwx2eYOGw
	 nb6y9JIeWj7SCTX3tli6cJ4/Lx+Y3Cd4W053Wl/TgDw0jxwokZHnHoI+jc2yq+ajPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255928;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=c34pafIkPxOhquUL1WCyXWGfzzBC42y5liTBtepMJhg=;
	b=bVBooYbIW5yX1t/vZBXyzRxfvyBM0Nhz1pQLLHwpUTZFC9y4I7eddRRqkY5VMBiLMO0l
	 LWkvfI7tA6scKgyEFALR9RRGtkzrU/I2WdNSU8OXWWvLkuywBeKqzF64larSbMbPlokx3
	 w8GcQeyS+02Z7Y6JKWRFuHsIpcrB+M/YPWkUOcalQM0VdHzSkZXCjJC1BPzxO/FnzXdrZ
	 5xk8aqOmQL3htpiXkkoUz9Pcd26J3aAroaQGWU10MrRfYlt+04URPbp5jVS9xV1yEv7LE
	 g95hz2UpyrseGOUddQahr90JOwosmeXZZ0rLN/Yc/dbJjFqJL3XaY95dgaHEh1HBvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y7fWtQnj;
	arc=none smtp.remote-ip=91.218.175.139
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1060C606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 13:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1060C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y7fWtQnj
X-Envelope-To: linux-raid@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K4P6CYixe7Hqwp5WoSpgI6TPSGs48soO/wlkBled6xU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797255925; v=1; x=1797860725;
 b=Y7fWtQnjKZUL24f1sc6R3V0TIWxkyMdry9fK9x5tPLH/NhpDwfr+C7zDb7XfbrWKLAESEzB/
 DfTFb+iwiPjyjfWXTNLSSB64Dt8/jCHX2SqPf4EmV8Ry0Ya0PTFycpZ7lc21Hflv8B1YNZH38PC
 nSvwOu1qt1fgnCY+W8faVFwo=
X-Envelope-To: linux-raid@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id de2fbdb743f6be20;
	Mon, 14 Dec 2026 13:45:24 +0000
X-Mizu-Trace-ID: de2fbdb743f6be20
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 08:45:19 -0500
Subject: [PATCH] md/raid5: share the stripe_head slab caches between arrays
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-raid5-stripe-slab-v1-1-90726e6aa2f1@linux.dev>
X-B4-Tracking: v=1; b=H4sIAO7yH2sC/x3MMQqAMAxA0auUzAZssSJeRRxqjRoQlaSIULy7x
 fEN/2dQEiaF3mQQuln5PApsZSBu4VgJeS4GV7vWOtvgQiGhBJ49ahK+CHUPE3rX2dj41lOsocS
 X0MLPPx7G9/0A7520nGgAAAA=
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

grow_stripes() creates a slab cache for the stripe_heads of every
array, sized for its number of devices, and shrink_stripes() destroys
it when the array is stopped. A reshape creates a cache for the new
size and destroys the old one while the array is quiesced.

kmem_cache_destroy() waits for in-flight kfree_rcu() calls and RCU
sheaves with rcu_barrier(), so stopping or reshaping an array waits for
RCU callbacks only to tear down a cache of a size that the next array
creates again.

Keep one cache per number of devices, create it the first time an
array asks for that size, share it between all arrays and destroy it
when the module is unloaded. The per-array cache names go away; the
caches are mergeable, so slabinfo usually shows them merged into
another cache already.

On a 32-vCPU VM, stopping a raid5 array of 512 MiB null_blk disks with
mdadm --stop, booting each kernel three times alternately, median of
the per-boot medians of 15 stops, range of the per-boot medians in
parentheses:

  disks  before (ms)          after (ms)           change
      3  68.60 (65.15-69.41)  57.43 (55.47-57.78)    -16%
      4  71.50 (69.32-71.73)  60.62 (59.77-61.53)    -15%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/md/raid5.c | 89 +++++++++++++++++++++++++++++++++++++++---------------
 drivers/md/raid5.h |  2 --
 2 files changed, 64 insertions(+), 27 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a7..3d40bc912ce16 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -2417,24 +2417,69 @@ static int grow_one_stripe(struct r5conf *conf, gfp_t gfp)
 	return 1;
 }
 
+/*
+ * Slab caches for struct stripe_head, one per number of devices, shared
+ * by all arrays and kept until the module is unloaded, so that stopping
+ * or reshaping an array does not wait for kmem_cache_destroy().
+ */
+struct raid5_stripe_cache {
+	struct list_head list;
+	int devs;
+	struct kmem_cache *cache;
+};
+
+static LIST_HEAD(raid5_stripe_caches);
+static DEFINE_MUTEX(raid5_stripe_caches_lock);
+
+static struct kmem_cache *raid5_get_stripe_cache(int devs)
+{
+	struct raid5_stripe_cache *sc;
+	struct kmem_cache *cache = NULL;
+	char name[32];
+
+	mutex_lock(&raid5_stripe_caches_lock);
+	list_for_each_entry(sc, &raid5_stripe_caches, list) {
+		if (sc->devs == devs) {
+			cache = sc->cache;
+			goto out;
+		}
+	}
+
+	sc = kmalloc_obj(*sc);
+	if (!sc)
+		goto out;
+	snprintf(name, sizeof(name), "raid5_stripe-%d", devs);
+	sc->cache = kmem_cache_create(name,
+				      struct_size_t(struct stripe_head, dev, devs),
+				      0, 0, NULL);
+	if (!sc->cache) {
+		kfree(sc);
+		goto out;
+	}
+	sc->devs = devs;
+	list_add(&sc->list, &raid5_stripe_caches);
+	cache = sc->cache;
+out:
+	mutex_unlock(&raid5_stripe_caches_lock);
+	return cache;
+}
+
+static void raid5_destroy_stripe_caches(void)
+{
+	struct raid5_stripe_cache *sc, *tmp;
+
+	list_for_each_entry_safe(sc, tmp, &raid5_stripe_caches, list) {
+		kmem_cache_destroy(sc->cache);
+		kfree(sc);
+	}
+}
+
 static int grow_stripes(struct r5conf *conf, int num)
 {
 	struct kmem_cache *sc;
-	size_t namelen = sizeof(conf->cache_name[0]);
 	int devs = max(conf->raid_disks, conf->previous_raid_disks);
 
-	if (mddev_is_dm(conf->mddev))
-		snprintf(conf->cache_name[0], namelen,
-			"raid%d-%p", conf->level, conf->mddev);
-	else
-		snprintf(conf->cache_name[0], namelen,
-			"raid%d-%s", conf->level, mdname(conf->mddev));
-	snprintf(conf->cache_name[1], namelen, "%.27s-alt", conf->cache_name[0]);
-
-	conf->active_name = 0;
-	sc = kmem_cache_create(conf->cache_name[conf->active_name],
-			       struct_size_t(struct stripe_head, dev, devs),
-			       0, 0, NULL);
+	sc = raid5_get_stripe_cache(devs);
 	if (!sc)
 		return 1;
 	conf->slab_cache = sc;
@@ -2524,14 +2569,13 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 	 * New slots in each stripe get 'page' set to a new page.
 	 *
 	 * This happens in stages:
-	 * 1/ create a new kmem_cache and allocate the required number of
-	 *    stripe_heads.
+	 * 1/ get the kmem_cache for the new size and allocate the required
+	 *    number of stripe_heads.
 	 * 2/ gather all the old stripe_heads and transfer the pages across
 	 *    to the new stripe_heads.  This will have the side effect of
 	 *    freezing the array as once all stripe_heads have been collected,
 	 *    no IO will be possible.  Old stripe heads are freed once their
-	 *    pages have been transferred over, and the old kmem_cache is
-	 *    freed when all stripes are done.
+	 *    pages have been transferred over.
 	 * 3/ reallocate conf->disks to be suitable bigger.  If this fails,
 	 *    we simple return a failure status - no need to clean anything up.
 	 * 4/ allocate new pages for the new slots in the new stripe_heads.
@@ -2554,9 +2598,7 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 	md_allow_write(conf->mddev);
 
 	/* Step 1 */
-	sc = kmem_cache_create(conf->cache_name[1-conf->active_name],
-			       struct_size_t(struct stripe_head, dev, newsize),
-			       0, 0, NULL);
+	sc = raid5_get_stripe_cache(newsize);
 	if (!sc)
 		return -ENOMEM;
 
@@ -2577,7 +2619,6 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 			list_del(&nsh->lru);
 			free_stripe(sc, nsh);
 		}
-		kmem_cache_destroy(sc);
 		mutex_unlock(&conf->cache_size_mutex);
 		return -ENOMEM;
 	}
@@ -2616,7 +2657,6 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 			cnt = 0;
 		}
 	}
-	kmem_cache_destroy(conf->slab_cache);
 
 	/* Step 3.
 	 * At this point, we are holding all the stripes so the array
@@ -2648,7 +2688,6 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 		err = -ENOMEM;
 
 	conf->slab_cache = sc;
-	conf->active_name = 1-conf->active_name;
 
 	/* Step 4, return new stripes to service */
 	while(!list_empty(&newstripes)) {
@@ -2720,7 +2759,7 @@ static void shrink_stripes(struct r5conf *conf)
 	 * grow_one_stripe() parks new stripes on released_stripes when
 	 * mddev->thread is already set. Takeover leaves the previous
 	 * personality's thread there, so raid5d never moves them to
-	 * inactive_list. Drain them before the cache is destroyed.
+	 * inactive_list. Drain them so that they are freed below.
 	 * slab_cache is assigned only after device_lock and the hash
 	 * lists exist; earlier abort paths have nothing to drain.
 	 */
@@ -2748,7 +2787,6 @@ static void shrink_stripes(struct r5conf *conf)
 	       drop_one_stripe(conf))
 		;
 
-	kmem_cache_destroy(conf->slab_cache);
 	conf->slab_cache = NULL;
 }
 
@@ -9415,6 +9453,7 @@ static void __exit raid5_exit(void)
 	unregister_md_submodule(&raid4_personality.head);
 	cpuhp_remove_multi_state(CPUHP_MD_RAID5_PREPARE);
 	destroy_workqueue(raid5_wq);
+	raid5_destroy_stripe_caches();
 }
 
 module_init(raid5_init);
diff --git a/drivers/md/raid5.h b/drivers/md/raid5.h
index 94b3e2c947ba9..76f255e0bcf08 100644
--- a/drivers/md/raid5.h
+++ b/drivers/md/raid5.h
@@ -628,8 +628,6 @@ struct r5conf {
 	/* unfortunately we need two cache names as we temporarily have
 	 * two caches.
 	 */
-	int			active_name;
-	char			cache_name[2][48];
 	struct kmem_cache	*slab_cache; /* for allocating stripes */
 	struct mutex		cache_size_mutex; /* Protect changes to cache size */
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-raid5-stripe-slab-5281c4565ec0

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

