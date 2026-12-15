Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324523;
	b=IIdcoVhurm5hhPqWkVriXkX+ZSWJTOSRIEe6PTT9MEfx6+qdnnxzDYt1zgzxS4kFDDhY
	 oHBeAKyacFvaXtl7nERmTJlV6dwmQrcCXMms+mDVb0FeCtFEULEtgRGpboJl8+35uwBgL
	 Jnm2hMVmBSGHqnrI+XOFf4pL7mDUo30U98bYN2hDYdSH4ApwnGOMosaUfqSs2llNPs5LQ
	 c4+ItbSEclyA2Y4cNeaPSRDw1pkj+TBWdfZctl+2ysq/HfsQLmQrESqz1TdROYvUtBABn
	 iFu9M5tTYIBN3jmTv2yKgngnqpcJ/RXDXKJkjpGzti/VT5MEVzAS8E0nH2WGZtBib+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324523;
	h=DMARC-Filter:DKIM-Signature:From:Date:To:X-Lms-Return-Path:
	 X-Original-From:X-Mailer:Content-Type:Message-Id:Mime-Version:Subject:
	 Content-Transfer-Encoding:Cc;
	bh=Ow6f912uUIw4HxY+aR+gjbT9cjJu9+6jB8rF+T6jlAU=;
	b=C13kQdO7CcJLuNu2XnZnbguR2zwiblGXCD8GzzO28hC7eUiNDCzTLEDMCzilt5hpCuYE
	 rGYWHeEmS4Snnyqc+BLFH0NYQM2GcH573o+46vIr2TZh7WoJcQqKD2aw/VVjIfn5d9wkn
	 QPYVkw8R/AMGsdb6w5NGSfTqL4yowdZ85D22VE2zYIc6xSH5mG4jWTCOiEL6GrxOsfbxB
	 a0GC2Hf009lkrU/wnXLsNvhES3PjvwUVb3tJGNdoFCC+v7wrgSUbT6GPiCujEJmvem6fC
	 ql9eTH0xOP8x/WLO3qJAJkADAcnD3+qFtzRD+fq10nSzrtackauJ7GuGe4ZbauyfAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=koWl57ld;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27005606A332
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 08:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27005606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=koWl57ld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797324517; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Ow6f912uUIw4HxY+aR+gjbT9cjJu9+6jB8rF+T6jlAU=;
 b=koWl57ldijggPU4KLCNfPCX+PX+Z2nOFM55MwA6IRb1vtZMpldivb+XRPZJ8ZJfCHKBEm8
 vOUbFw0Lsmylw23fEhgrFeYk2vEKNDFzW7OCtY+pZuAob1Aj2JLLTy5xWF3TwAI/uLV4fG
 NselJORO9gEESdL7aPvigTHyyHSItUM5EdXSYRsGM0IHfJvxOswDIA/pPetrs2H5IpC6Ok
 7f++jeTZ/fYFDYPF78V3q6iwaymNKIeaz/v9AeosOYrQ0Zfo1/27/PJ6tpXa/nHtrsObZ6
 At5A21nAVwPBD/WKcYY6YT+YWENpRqFnrP5UkU81FFBoW3rvkYFcn6+4QvOskQ==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Date: Tue, 15 Dec 2026 16:48:20 +0800
To: <linux-raid@vger.kernel.org>
X-Lms-Return-Path: <lba+26b20fee3+c8e7da+vger.kernel.org+jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261215084820.93010-1-jiacheng.98@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH v3] md: fix NULL pointer dereference in action_store()
Content-Transfer-Encoding: 7bit
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>

Writing "reshape" to /sys/block/mdX/md/sync_action while the array is
being stopped can dereference a NULL mddev->pers.

action_store() originally checked mddev->pers before taking reconfig_mutex
and, for reshape, suspended the array before taking the lock. If
do_md_stop() gets the lock first, __md_stop() clears mddev->pers before the
writer acquires the lock. With the default legacy_async_del_gendisk mode,
MD_DELETED is not set, so mddev_lock() succeeds and mddev_start_reshape()
dereferences the NULL pointer.

A concurrent level_store() can also replace the personality with raid0
while action_store() waits for reconfig_mutex. In that case, mddev->pers
remains non-NULL but sync_request is NULL, so action_store() must not
modify recovery state on the non-redundant array.

Re-check mddev->pers and ->sync_request after taking reconfig_mutex and
return -ENODEV for a stopped array or -EINVAL for an array without sync
support. Use the existing out path so a reshape operation resumes the
array before returning.

Fixes: 6791875e2e53 ("md: make reconfig_mutex optional for writes to md sysfs files.")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
Changes in v3:
- Move the mddev->pers and sync_request checks under reconfig_mutex.
- Return -ENODEV for a stopped array and -EINVAL without sync support.

 drivers/md/md.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 680b34a63cb3d..ab734e3a48ce3 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5272,9 +5272,6 @@ action_store(struct mddev *mddev, const char *page, size_t len)
 	int ret;
 	enum sync_action action;
 
-	if (!mddev->pers || !mddev->pers->sync_request)
-		return -EINVAL;
-
 	action = md_sync_action_by_name(page);
 	if (action == ACTION_RESHAPE) {
 		ret = mddev_suspend(mddev, true);
@@ -5292,6 +5289,16 @@ retry:
 		return ret;
 	}
 
+	/*
+	 * The array can be stopped or taken over while we are waiting for
+	 * reconfig_mutex. Re-check mddev->pers and ->sync_request after
+	 * taking the lock so the state is stable for the operation below.
+	 */
+	if (!mddev->pers || !mddev->pers->sync_request) {
+		ret = mddev->pers ? -EINVAL : -ENODEV;
+		goto out;
+	}
+
 	if (work_busy(&mddev->sync_work)) {
 		mddev_unlock(mddev);
 		goto retry;

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
