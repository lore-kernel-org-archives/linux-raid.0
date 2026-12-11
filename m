Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012129;
	b=3ARz85lqhailLq742AihelpdYeFEAwx06c5KKSL5XyuZvvEHAa5FMntMzsnOAPVey5xI
	 iKfxHG0istrwvliQNZG5sQVjV7W5baENO9fG0b4dpuM9fD74bdTev2gR5aWcjYDu29+Ws
	 yAGD5RDZgoRMvU/VUbxrUTSd0TsKa57D9hGeuJbN9v+v1F+p8I2j0IY9HK8phIHSWjVq5
	 wxciFyLdSIlS+748A+yqjDxB2hGQwY4X/NqpMky2KN9lSQ+y627Rv19h2yFNTa9ubfvV0
	 kP13uSBP71+o8cokESRJgkK6v2oNGMMcl3g8OGF3Y8DKYcVrXgYjpN+/0X3N+LrB+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
	b=DxA1vTXPQDtIIi5+Cjy4o0MxAOmiko2SWtIze74YD+QrhROwDxHb3GV+husxLGamR6Zj
	 qMx1Q8uZdYKTwEA2q9w8LF+d5O8So/+bPYMqABxHgR6ZYIK0fDsnPOYfGQbGzRuC73AXP
	 x1NVRLeoIUKQ7xZ3scYlFAgmS5SlFs0yosEarVOQo0MEv+ORHbYSLhR2VL+UDqvItirGB
	 nPNUFihaJtUMlZOt6o19FnfbROlQN57fuxPojoSUyofPSOgwiElaweGnNzfR1YPSaWEkG
	 Vio7WkOJbvyGlpURmB1kLtFqy+kX56Y7SkoDAEIjGtje/XcUTuXv8Say08aL8biOXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bfd6pj/7";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135D2606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 18:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bfd6pj/7
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so180946b3a.2
        for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 10:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012127; x=1797616927; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
        b=Bfd6pj/7ecIFmXSuz7lcYv+tH+ri3F6j2Df1f1UEy7//nH3dR3O5GrbHbu18GcLBc2
         3VRkO2GFZnByPfBwtp0JdY3c4FFWb2SvfJrvahHK+aMuVuSBPd7t6M0d282mcanQWlbz
         fNNrdYMqC2QxNejpu5MJdY603G9wGP9CeWctkiPeC1vp72coAIK8oY+GwvUqmLnIgXx1
         CGWoPso3IhXUxVd826uH8x6ObivRB90WWK2VQRS+FPrR/flWP7zgECJi7kR36T/y/FfE
         OO8MgxFPOyv+bhlmdbENiDYfFv/8xLwMitLezwtf9UoOs48wRhqKB/9ULsfmfDbEgpcZ
         P1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012127; x=1797616927;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tiu8x2H1MWdQe9eYYBa/rYEIrSSGGJREbgkxwBLUY7c=;
        b=qqY1VwtmEAD25jMrKtnl8rQxXK3FWtZhVuGv6JUUWChaBbcnrwopZh8dFkCRdqCWpD
         XgUpLDTV3gZiEDlIBDEb9V7YXROxrYCbmsSz8XWMLswm0PQ9jfYMhwNHxgB86UQV13Db
         Zo3vtx6HZ3emb9mNdvrWhAF1GJbHuZVww8Q5NaJE2VsunSVpv1HSXpaOi6dey8Lor+zO
         ESga3rNAINGcn2f9dr4HqyK51BYLGd/hHC6k3zyI/Q09MkESXQtgeQ8x+odqaXVrxBbN
         XQ0/aq+E8d7TUkgXsqu9nK4audM0uOH5b27g9znKviv87cxIjaltldDyzXH2rLO1ja9f
         GTvQ==
X-Forwarded-Encrypted: i=1; AL+hErErrG/EVxMxS4ZArcmjHC+BvRWHRU1d2mPRA0TT6lNzTKKJrdqpbMQ/XSieT3uXhr8q9TUpPQb4CUc4@vger.kernel.org
X-Gm-Message-State: AB4q+uE1vxVJCTixEqvRDMepINE7+AUhkwUUhH5D4prgyZ5ERu1PVEot
	hHMCZTGD9ly/+AWcOW3l9WRIAnXzu+C3ZH4q/0lldVy0gIUMQZcJYrw/
X-Gm-Gg: AZFdTZd2fdIvl+dbFtj+USDaTBTxv5tBCx01FRM3RHxC3LCmnR0T4b8YYpA/pHtMvkH
	u8KqKrpyvWVk6mFFdUX91v0++mIS6Jj63IYceo1ATGBJ1GvZ20j52oFdA1b/vJ/UJgcc/5vCXVn
	lfb7IyyZJDIqUpfK2sAyKvRcNZM3De+Anz+I/metQXFIzri2DxDzDt+llaqFtJ77TKkbKM4opAY
	GF6aJfwdsCmJY6jcjv92GfhfSeFF4Xz2HeQVdKqahAA1+SQ35y/+ZZhE3BG5z2AEc2IpaY+IUu9
	+K6GpR2T4P3YFkxCqISJUDYbFBatndN9bvdConRX59inBOfvqiYpvY+QRCIDBjDAq5j9L0NpFnf
	pFznIguuqQ5abWHNwv8ArkJg/sjO3c1H/PcEF5AN+E1dxJx+S3kqjr2YtBfqs6rS8qG8xNKJDfG
	vbpHmDThj95ZWkJV/LFPcqG6r3zTo07sEj7ro12hNxTF7cylve+geQy2JSuxgJW5r8yw95wItiK
	GjtnpdiuC0J/SwqjtzevJgj6wHX8eFosxhN8C/KhM/QdvmXOETcVA2gOH93QaJ/3mXz8R4WfCmR
	kMhDMVTtXHi3NKEKZFX7PqM+HTZcgddERmlH
X-Received: by 2002:a17:903:324e:b0:2f3:fd09:ddad with SMTP id d9443c01a7336-2f49a3722d6mr2738475ad.0.1797012126578;
        Fri, 11 Dec 2026 10:02:06 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a2e25sm23108705ad.50.2026.12.11.10.02.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:02:06 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 03:02:00 +0900
Subject: [PATCH v2] md/raid10: check r10bio and mirrors sizes against
 KMALLOC_MAX_SIZE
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
Message-Id: <20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTslM1QRV71HcaFmogPGSCJiE
 e9e6gm6/Yv3T8iSVDI05oQku2aNCzSGCwPD1C2joDpoDLDlipgYg8PUqSOLiWyvEdcYZ5w16Ia
 1l9J7Gp5cOygMrEm8Hrf+bgsDk+Ytps892+lX/3N3QkLpXekrtiJeXmPodH4MMUB7XdcXzVlnc
 MYAAAA=
X-Change-ID: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
 Coly Li <colyli@suse.de>
Cc: Song Liu <songliubraving@fb.com>, linux-raid@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012124; l=5187;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=fnmHfA6VFJWsiatmP2VdM9VH9FcfAJYfU/pu8PcJZeQ=;
 b=eLKuID9G6EVAyFfCD5lklYkY2dGrXroG83Lz9Xu+04t70UNSZB6NXZp81nHonZWOKWWq+XbZS
 fYahG689mz6DyiGEKcARVSawX4BvcIXxqZLfnh9yLWwKAFL/hx3O9W3
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

For non-persistent RAID10 arrays, mddev->raid_disks is not bounded by
mddev->max_disks before raid10_run(). In setup_conf() and
create_r10bio_pool(), a large raid_disks value (such as 131075) causes
calc_r10bio_size(raid_disks) to exceed KMALLOC_MAX_SIZE (or overflow
int), triggering WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE, flags) in
___kmalloc_large_node() when mempool_create_kmalloc_pool() allocates
elements. Even larger values can likewise exceed KMALLOC_MAX_SIZE when
allocating conf->mirrors or conf->mirrors_new.

Switch calc_r10bio_size() to return size_t using struct_size_t() so
overflow saturates to SIZE_MAX, reject sizes exceeding KMALLOC_MAX_SIZE
in create_r10bio_pool() and alloc_r10bio(), and validate both the r10bio
and mirrors allocation sizes in setup_conf() and raid10_check_reshape()
before allocating.

Verified under ARCH=um with CONFIG_MD_RAID10=y and CONFIG_BLK_DEV_RAM=y:
running SET_ARRAY_INFO(level=10, raid_disks=131075, not_persistent=1)
followed by RUN_ARRAY triggers the ___kmalloc_large_node() WARNING
before this patch and cleanly returns -ENOMEM without any warning after
applying it.

Reported-by: syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0b6aa84041fda6dffa9d
Fixes: c2968285925a ("md/raid10: extend r10bio devs to raid disks")
Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help analyze the report and draft the
reproducer and commit message; all changes were reviewed, verified, and
signed off by the submitter.
---
Changes in v2:
- Only add mddev->delta_disks in raid10_check_reshape() when
  mddev->reshape_position == MaxSector to avoid double-counting
  mid-reshape (reported by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com
---
 drivers/md/raid10.c | 42 +++++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..75bb8f7952b9 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/slab.h>
+#include <linux/overflow.h>
 #include <linux/delay.h>
 #include <linux/blkdev.h>
 #include <linux/module.h>
@@ -103,21 +104,27 @@ static inline struct r10bio *get_resync_r10bio(struct bio *bio)
 	return get_resync_pages(bio)->raid_bio;
 }
 
-static inline int calc_r10bio_size(unsigned int raid_disks)
+static inline size_t calc_r10bio_size(size_t raid_disks)
 {
-	return offsetof(struct r10bio, devs[raid_disks]);
+	return struct_size_t(struct r10bio, devs, raid_disks);
 }
 
 static mempool_t *create_r10bio_pool(unsigned int raid_disks)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
 }
 
 static struct r10bio *alloc_r10bio(unsigned int raid_disks, gfp_t gfp_flags)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	/* allocate a r10bio sized for current geometry */
 	return kzalloc(size, gfp_flags);
@@ -3796,6 +3803,7 @@ static struct r10conf *setup_conf(struct mddev *mddev)
 	int err = -EINVAL;
 	struct geom geo;
 	int copies;
+	size_t nr_mirrors;
 
 	copies = setup_geo(&geo, mddev, geo_new);
 
@@ -3812,13 +3820,20 @@ static struct r10conf *setup_conf(struct mddev *mddev)
 	}
 
 	err = -ENOMEM;
+	nr_mirrors = size_add(mddev->raid_disks,
+			      mddev->delta_disks < 0 ?
+			      0 - (size_t)mddev->delta_disks : 0);
+	if (calc_r10bio_size(nr_mirrors) > KMALLOC_MAX_SIZE ||
+	    array_size(sizeof(struct raid10_info), nr_mirrors) >
+	    KMALLOC_MAX_SIZE)
+		goto out;
+
 	conf = kzalloc_obj(struct r10conf);
 	if (!conf)
 		goto out;
 
 	/* FIXME calc properly */
-	conf->mirrors = kzalloc_objs(struct raid10_info,
-				     mddev->raid_disks + max(0, -mddev->delta_disks));
+	conf->mirrors = kzalloc_objs(struct raid10_info, nr_mirrors);
 	if (!conf->mirrors)
 		goto out;
 
@@ -4242,10 +4257,19 @@ static int raid10_check_reshape(struct mddev *mddev)
 	kfree(conf->mirrors_new);
 	conf->mirrors_new = NULL;
 	if (mddev->delta_disks > 0) {
+		size_t nr_mirrors = mddev->raid_disks;
+
+		if (mddev->reshape_position == MaxSector)
+			nr_mirrors = size_add(nr_mirrors, mddev->delta_disks);
+
+		if (calc_r10bio_size(nr_mirrors) > KMALLOC_MAX_SIZE ||
+		    array_size(sizeof(struct raid10_info), nr_mirrors) >
+		    KMALLOC_MAX_SIZE)
+			return -ENOMEM;
+
 		/* allocate new 'mirrors' list */
-		conf->mirrors_new =
-			kzalloc_objs(struct raid10_info,
-				     mddev->raid_disks + mddev->delta_disks);
+		conf->mirrors_new = kzalloc_objs(struct raid10_info,
+						 nr_mirrors);
 		if (!conf->mirrors_new)
 			return -ENOMEM;
 	}

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

