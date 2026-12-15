Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336134;
	b=i9YZLsgC8L5s9M35AHjoe/pyqDQWRTTcR966RWq6tQPAWu9sPg4Z2rBccRRrTMV6DV6w
	 MYUucph8nnD+FjCmfU4LsNckpAdMPXb/ZvHHj+x/my7i3soAnrqyg39Bwrd3dJP8agFIg
	 bnOxzMWQWE384UH/WyMqah6629+UCocUTHOnalUp4WpTYALHmaWvwgYRobt9Rzxn0ZyYP
	 a5V7GqScV7SKC97wHwH89GPicQx2VmeG2613J+ylo9/JdxMWsSveZ/GNnEx3h5Q5gp1AW
	 s1BM5pOXj0irfI0Dny5i4/BwA9Ue5K17htke4DGwoRyeR273ttawSXxJKraxYN5LLSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=gAYyMT9xUAifBX7/RyK4E7cNKvZrmD7DeSptlB3tHsI=;
	b=iQjtO4dYrKfFv+rBh1czMeJPbD5y7olTX8VLLSrqaWW8qAFB9lhsqrLghoPUlP0wo+ym
	 QuOMra9ZEER3mPy4tftRsX0kUdrqvk120ef7RaGNZkE8D34oJzRztKrmzkIXjBdeFVYX3
	 QmJk3qZFN4SZqaUKLNiRkNc5CF/EaeunY81bY5d2TceqAD+w1YgCzdVy+GtfC9PczhIEC
	 47PZy9yOjPxpPH95+cwbvAZJ5Vaq1IKZUaS2tg5dosFNcdqLTOnWSof4cyjVWeIIud433
	 7E+cl+zaXb0Txq7kVf2QjK2S1wnCJafnKN4/rUvAao2+kFT+D3RMItbJ6bicnilyg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JoCTnfa5;
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B1B606A31D
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 12:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JoCTnfa5
X-Envelope-To: linux-raid@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VEj45ZkENYDodzQBElJZtYFsNXJWKFLfn/KrW0JJyjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797336131; v=1; x=1797940931;
 b=JoCTnfa56oD8hicX5NZrqbzE9QhUlxg+3BeKxyrRK4a6rrD+UN4trLMMUfartH82P3a3aJ5W
 pg7OyaOQ8DxjQAOJgh3fCjKIvwPUVdnIFC9Lg+O7L7NGGq3fxEIrn+xGhHYPt5Bq0NMTw0CMbl/
 OcpTdqoY8W9fV6TT4eYQ15C0=
X-Envelope-To: linux-raid@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78f6c6397bc5e1db;
	Tue, 15 Dec 2026 12:02:11 +0000
X-Mizu-Trace-ID: 78f6c6397bc5e1db
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 07:02:03 -0500
Subject: [PATCH v2] md: keep active_io in atomic mode until the array runs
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
Message-Id: <20261215-feat-md-active-io-atomic-v2-1-3ed057cb7af3@linux.dev>
X-B4-Tracking: v=1; b=H4sIADosIWsC/42NQQ7CIBBFr9LM2jGFkiquvIfpAmFqJ7HFAJKah
 ruLPYHL93/++xtECkwRLs0GgTJH9ksFeWjATmZ5ELKrDLKVvZBC4Ugm4ezQ2MS5th5N8jNbVPo
 krJNGy3MHdf4KNPK6q29D5Ylj8uGzP2XxS/+QZoEC9ag71Tq6q7a/Pnl5r0dHGYZSyhd5T+NFw
 AAAAA==
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

md suspends the array around SET_ARRAY_INFO, ADD_NEW_DISK and the other
configuration ioctls, and around writes to sysfs attributes such as
new_dev, also before the array runs. mdadm goes through one of them for
each member disk when it creates or assembles an array.

mddev_suspend() kills mddev->active_io, and taking a percpu_ref out of
percpu mode waits for an RCU grace period. Without a personality there
is no I/O to drain, yet every one of these ioctls waits for a grace
period, so bringing up an array costs one grace period per member disk.

Initialize active_io in atomic mode and switch it to percpu mode once
md_run() has set the personality. Killing an atomic percpu_ref needs no
grace period, and md_handle_request() keeps taking and dropping the
same references.

On a 32-vCPU VM, running mdadm --create and --assemble on a raid5 of
eight null_blk disks and booting each kernel three times alternately,
median of the per-boot medians of 15 runs, range of the per-boot medians
in parentheses:

  operation         before (ms)             after (ms)            change
  mdadm --create    124.70 (124.63-126.54)  86.88 (86.84-87.50)     -30%
  mdadm --assemble  122.24 (121.55-123.51)  85.47 (85.47-85.65)     -30%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Do not switch active_io back to atomic mode in __md_stop(), whose
  RCU callback could run after the mddev was freed (Sashiko review)

v1: https://lore.kernel.org/r/20261214-feat-md-active-io-atomic-v1-1-9f9340deb406@linux.dev
---
 drivers/md/md.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a8028..4e76c56f8e7a9 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -761,7 +761,8 @@ int mddev_init(struct mddev *mddev)
 		mddev->bitmap_id = ID_BITMAP;
 
 	if (percpu_ref_init(&mddev->active_io, active_io_release,
-			    PERCPU_REF_ALLOW_REINIT, GFP_KERNEL))
+			    PERCPU_REF_ALLOW_REINIT | PERCPU_REF_INIT_ATOMIC,
+			    GFP_KERNEL))
 		return -ENOMEM;
 
 	if (percpu_ref_init(&mddev->writes_pending, no_op,
@@ -6869,6 +6870,7 @@ int md_run(struct mddev *mddev)
 	spin_lock(&mddev->lock);
 	mddev->pers = pers;
 	spin_unlock(&mddev->lock);
+	percpu_ref_switch_to_percpu(&mddev->active_io);
 	rdev_for_each(rdev, mddev)
 		if (rdev->raid_disk >= 0)
 			sysfs_link_rdev(mddev, rdev); /* failure here is OK */

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-md-active-io-atomic-4971cd2a9283

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

