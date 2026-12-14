Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249669;
	b=1tVvq/rqPE4tZBBqWaSQFU6gvPE+BQ1WDKBAbx3DNdxEKwvQKzr984KgnzqoKm/frcV/
	 5MNb3yoz7ybfVMhWrbNlZcsBMFQ7fTRlm+VrKR6dTJCKKVk7w8zkoOf8HAfCY+q9j0uHJ
	 ulPsHMgE/+lQ6ujQK8V+QiGze2Ox7VyrCqqa7D12sjr3JbfpP5cQMIlOnLUB1FWyoS7z1
	 WVDmifGrV6NU52nBDfR3gs44lFbAHp2brFzROMjDINtQTgFUwCg9wMIhU7+DVvdUOG9lL
	 oNfbkadQGIeDRnwi54/mt1Q3mOQm4+qVhcNbN5YzZ/Bqv0kNezX649RO1qUFlQofsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249669;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=QioPZ7W2q7RGQShny+GBWA+2Rs4D7VfLYqc1Vs8X0II=;
	b=LnXzIk97Nsm1s/jnUi43Iy+kmTu1A9FsUNGHxBmwWy+CaCJQSeoMO/JbgeqPJhuSy22A
	 zO41zZUsUsjGPRb5nFVlVhDSgAfp8+EVDttCvasAq9JTixtRuTjcGqgrLTFcauYwtF8js
	 UIXoTsHuALaCMpooTVfs8oo4QBi8qVYWbXioLpOOjqTliLMFKi9yWAkLQxA2EJSkjRxwS
	 o+fM+ALoZztFkhr9b4vGA9N1dv7gEo5zHymwsNvuB5Q4sbeXY68HPjSgw+PFtd8ZMyyVH
	 xsWdH2Enc7wUz0dRnVot+18dARhzz3FOufoIc4hgcFIZaHbu5ltPUvLpnGQ7CIdcw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kMokALll;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6756606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 12:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6756606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kMokALll
X-Envelope-To: linux-raid@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/J2s5CRIG9rYuvP9X+kjas8LvUWwpaemj11pfobw6Dg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797249667; v=1; x=1797854467;
 b=kMokALll9Y/mjx89ZU5O6a46t7bi4Q7zASrU9WyIl3MWA5+kJh6bYRc1L9VlZm4L2jSjK2/h
 kL7bWa5t1nDicQjGzAvCRRruhI7T41DCEJQ4BoYIcR+fV2hImHPTpMkjz01sPNZTcHRWZgx6D25
 UwgVWeHvbu53hcWNgz6ATLUo=
X-Envelope-To: linux-raid@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8c618b7a6dae4722;
	Mon, 14 Dec 2026 12:01:06 +0000
X-Mizu-Trace-ID: 8c618b7a6dae4722
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 07:01:01 -0500
Subject: [PATCH] md: keep active_io in atomic mode until the array runs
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
Message-Id: <20261214-feat-md-active-io-atomic-v1-1-9f9340deb406@linux.dev>
X-B4-Tracking: v=1; b=H4sIAHzaH2sC/x2MSQqAMAwAvyI5G7BR3L4iHkIbNQettEUE8e8Wj
 8Mw80CUoBJhLB4IcmlUf2QwZQF242MVVJcZqKLWkGlwEU64O2Sb9MrWIye/q8Vm6Ix1xAP1NeT
 8DLLo/a+n+X0/9obH/WoAAAA=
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

Initialize active_io in atomic mode, switch it to percpu mode once
md_run() has set the personality, and switch it back in __md_stop().
Killing an atomic percpu_ref needs no grace period, and
md_handle_request() keeps taking and dropping the same references.

On a 32-vCPU VM, running mdadm --create and --assemble on a raid5 of
eight null_blk disks and booting each kernel three times alternately,
median of the per-boot medians of 15 runs, range of the per-boot medians
in parentheses:

  operation         before (ms)             after (ms)            change
  mdadm --create    124.70 (124.63-126.54)  86.88 (86.84-87.50)     -30%
  mdadm --assemble  122.24 (121.55-123.51)  85.47 (85.47-85.65)     -30%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/md/md.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a8028..6a5fa40208ffb 100644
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
@@ -7119,6 +7121,7 @@ static void __md_stop(struct mddev *mddev)
 	spin_lock(&mddev->lock);
 	mddev->pers = NULL;
 	spin_unlock(&mddev->lock);
+	percpu_ref_switch_to_atomic(&mddev->active_io, NULL);
 	if (mddev->private)
 		pers->free(mddev, mddev->private);
 	mddev->private = NULL;

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-md-active-io-atomic-4971cd2a9283

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

