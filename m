Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481641;
	b=Aq84MKYXZmSiBgKVGgf6O8JnTd06hmb2wzMfKom9kEgRnnCNd6CD3lo/xQe7vhW7CWCD
	 TcKwz9sl4M5mqELIDpW1HReaXi+AQhDEUoCVosDvYydQl69+hfA8kWVLANK1n6SQ/j6aA
	 PLuKBdToNakexlnxUH48ch8rwmWgml67N4nXDiKDYYXHxb8VImiEFOpgEU9bDVJN9p1l1
	 uI5WwhMqbFlBjhydE2IguS6FfbafgTypZeOn00qoFsObHRt21iTqO3DCxoOX09X1WQwRQ
	 fMEgGNvcf/L7ozT13VLomwofGJQBbbSBE3mTFSoI2S5dEZofWECeuUwEHDQfV1sSPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481641;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Type:Cc:
	 X-Lms-Return-Path:X-Original-From:From:Message-Id:Mime-Version:
	 Content-Transfer-Encoding:To:Date:X-Mailer;
	bh=AM8Qd3JsaX5sWrfp8gNm9EjGRZHDIN4tNI3h3y5cE4E=;
	b=SzyFPGeNmNglsGT4sqPf4dNiF/TILR6Mhd9UOicoDIjFUwbbqT7t5w4FwLXIsp2RHwGz
	 d7Y1BlaQ8WvRrXpOXKKrXZ2snuPjczMqWxHvZV5ts7dlOSW8x3YcNyXfFw8acE2gHm0aV
	 q8ZBCss1ND9JdpujtYyqGhy50cvB99wmjva6NHFXnEyeRq9BsfBPP+isnM/ccFWwxvY4+
	 OPNDmM7uob/qTa0tjaGs7V/QjXDbTLYWEAGaeo3oc4brHJvJP7YS4poZbf7u0FXakZxjI
	 Jx8OPkF6L+GQ6rYgj1eSLfPV1TU7kss0+clduOghm6MpTfwp20ThHV9ggvVa1l5P/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOEzOJHl;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6495F606A321
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 04:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6495F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOEzOJHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797481634; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AM8Qd3JsaX5sWrfp8gNm9EjGRZHDIN4tNI3h3y5cE4E=;
 b=AOEzOJHlOYlnp9OyaX8bLjEaqXdImvVf37WInFEyK0kFFSDaM/RT5o4TiR+EXRuaXzBFUp
 jobfPKqTiJGhg9ls8h1a5JrSqtH3Hmkz3AP4ptMr/iBUFL70IFyuPKnU9PNLO3Qr0kgvok
 UqYgeELnQHJjiEYHJEDuMk3yM96oypX3bJpY6wtcOvMb3nRslmJMkJcsxFVGRIMbmdU19K
 udrIoAt75kUu81OSUDlIi6hB6E9ueIwDGqer9xTB/OU4O56S1cOxTnw1GyaVXIljOuSaDq
 gSoaSaoc8ihVK9WRHhMWxwmzWTkmgSPB1xBp4uQu9ugLB9DSkfd2Lyxu9EpERA==
Subject: [PATCH] md: fix kobject refcount race in md_attr_store
Content-Type: text/plain; charset=UTF-8
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Lms-Return-Path: <lba+26b2364a0+ba5572+vger.kernel.org+jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Message-Id: <20261217042658.95297-1-jiacheng.98@bytedance.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: <linux-raid@vger.kernel.org>
Date: Thu, 17 Dec 2026 12:26:58 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)

md_attr_store() calls sysfs_break_active_protection() for
array_state=clear before taking an mddev reference. In legacy async
deletion mode, a concurrent final mddev_put() can queue
mddev_delayed_delete() and drop the md kobject's last reference before
the writer reaches sysfs_break_active_protection(). Its unconditional
kobject_get() then increments a zero refcount and triggers a kernel BUG.

Take the mddev reference before breaking sysfs active protection.
mddev_get() checks MD_DELETED under all_mddevs_lock, and the active
reference prevents the last mddev_put() from queuing delayed kobject
deletion. A writer that races with deletion now returns -EBUSY without
touching the kobject.

Keep sysfs_unbreak_active_protection() before mddev_put(). This
preserves the ordering needed by the array_state=clear self-deletion
path and the deadlock fix in 2aa72276fab9.

The fix leaves legacy_async_del_gendisk behavior unchanged, so old
mdadm versions retain their existing assemble flow.

Fixes: 9e59d609763f ("md: call del_gendisk in control path")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
 drivers/md/md.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a80283032e317e037a749eca23ce170e..26f17dd24bdf669741131790923572871a6f940e 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -6163,17 +6163,16 @@ md_attr_store(struct kobject *kobj, struct attribute *attr,
 	if (!capable(CAP_SYS_ADMIN))
 		return -EACCES;
 
-	if (entry->store == array_state_store && cmd_match(page, "clear"))
-		kn = sysfs_break_active_protection(kobj, attr);
-
 	spin_lock(&all_mddevs_lock);
 	if (!mddev_get(mddev)) {
 		spin_unlock(&all_mddevs_lock);
-		if (kn)
-			sysfs_unbreak_active_protection(kn);
 		return -EBUSY;
 	}
 	spin_unlock(&all_mddevs_lock);
+
+	if (entry->store == array_state_store && cmd_match(page, "clear"))
+		kn = sysfs_break_active_protection(kobj, attr);
+
 	rv = entry->store(mddev, page, length);
 
 	/*
