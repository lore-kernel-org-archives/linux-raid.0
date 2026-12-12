Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039149;
	b=RADNb9VjfddoQJDn39SDZnR+bzG4uZ3YgrFutFVIJbE3EVXBTZe2Z7TzleU5Car526Yd
	 C+as719x4HSEw7ld1CYRe2NlkhKFF8adaRo0QfK1fvZFkD6emOrQxV2A7v7QquB9nD33Y
	 LOaQ9NNgyTcIeBHMojsjJiyAG5tHvyNfbygYomJy8tzCqcUBhRJwpSPOt2bHUG3sFSwIu
	 3jskw0ERa5adZIskuVavssOcytt+3fZfYArNyZcxUD/HJj5iiDWZ+S3f/jH7e9sW832l5
	 gOYTp6aMHNJ4wwr4op3cHx5VFh2ltyTZ84jAhfZcBFe8t8a0Wklh4xZp+JSrIoarc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
	b=v0ubJHZH6hDfLRY1p4CGF4S+Noxec9AdG4gNIopR9gc/PEDNj7372C5KoSmI4OsE+MCy
	 UEPdRwhH1MsUKypD98jjO/hW9UT4rfS7DCVNSyttwMteP1w1u6QLE6AIx8nWpZQkaDCR9
	 rOyW4HYb+TQHYlhz4yTfp3vN0fCit2heNHDnoQP+/GIXpRLYXPbFUjK8jtdQ4wLGqo8Z8
	 KZ5AjM9j3M4nMKJTZ0mpvr09jJXdNI++wMVJMl3sYYzAYywjeiJZ9g0AXNYqT3JgEk1nz
	 SQc0SWYuLmg3T0t41Ica0f80cvlh99tQMxsLSM86i+kXQtn2jknU4EMVJ3usMYtoAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcVthif;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B46606A31A
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 01:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYcVthif
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so186517a91.1
        for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 17:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039148; x=1797643948; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
        b=sYcVthif+aUypspN37yofJ5wDJlwAIFm7b4j9r/rRxqBuhYKLIaKsB3InFe3vLpark
         43B9YlpTILLSBIWC/x5n+wJhhWrCCu2Y6wOyu09AcCVRRtkoUGzeJ94DTQ1RW5+fG8ba
         mymZ9lViO8jZsmrCcLFQnE95OddLqjhryv6EzTjKjfz/CiiCRFRszZrSHuLivkickytr
         ojcveIJStZPJ+X5R7sevVfZk432yXQwqAoCpRx+uyaBvEQFsygShZcTilg5Nyg0z6Yqq
         WqVK5Rx2l9x+ssK3fqWrWnuEUnGHE2XFySii5ZtDrIgejma1OTFqdwUuPyeHGpwttvzZ
         NP2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039148; x=1797643948;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tIqI6yfzfLfLCrSucEg0S3BY6s7XOO+FVQ4MYEnjKjg=;
        b=b0QoqjlabYboj6xBNnjKsWY1PiwnIQxy838FNrmKslmchnF696Ld1b33epEukGvFUX
         9O1i6QqBKa3hqnlaUEp76LZ87e9z0xnnvcouIkOcLi7OWYqD1F8Q0nk8yCIDl6nvoh2E
         +8IF1qBU6pnMSERlS5FDRN116niNKSv0hs7+Sw5DmUGvjfd9IxdJczOF/D9MUX43iU0E
         aUCcy5ldBXc8qC+pWBXQD6oE0FIOPBzsUS2Y+iqPMm8vFt4GdrPsG1W8KNHJqITio9Ar
         /n7R5NEeBKfI7rvLktfUMt7nYIWDncz7kCt/Wzs6qm89FfHQDp1inOKVeZ5tmVdyfjb6
         kB+g==
X-Forwarded-Encrypted: i=1; AL+hErEV8BAXwi+/xdGLn3BdiszR85YrVI6EILO94yVgzC+u/QX8L2yR0rWWzzXNbrgSD5zsUJUZDRUgLVQu@vger.kernel.org
X-Gm-Message-State: AB4q+uEv9WdUqslk2WEnKhmstX06CDPtpzek65LzlbXQpAjvjrjouPWY
	vNk1Qid/qNMJRdqzcbZRar5uWpbC3ntsRWKbQ5FOUKqXxPi8DyPfe33G
X-Gm-Gg: AZFdTZdvYYYaGar41dDOFYhjAIKRZ4Hz9Wkj/LRXzbthrNq+W+gqKecqRimrRDscRY6
	CcW2M9jF8nmmghMzOaF7eLjNd9rQg7qBDA8sPC2G14EIelf1o3NFF4b3kEWrwQK/A2g6OF8qrQo
	9E++SsZ2Ezp6zDbuRAm+tZ8x5p7fxIMaR8AHZxlUwHD4b9eqIhzqz6yj/wUJC2VDsoJTQRaJNAu
	BRkKLtfFSOP7zovbpRvmZoS6mDDkUoblzEOvEEHWpn6dC8D0xmLZjKMM85UHRpCUnRuW6yHiFTY
	YUGmCni6URTh1PGfwt7Cur5MMtZuqYKBN/HtuVu3VCU3OYfWzBpHx9VzQHR7q3o55vSEMAq4vuD
	e5Bu/va0fHqaYWHWA8k9ykwt0G1mBhBtKFDFpDbkWYVFWgOB8EcWfZmehxQIP05cXq32RS4WabP
	p0XpXjNGI2/sc+Ft1m4bhL5uF7aLMI2QfIxlxtVFHK4J8XsHx5RKcXcKGjpQZ8UhM08YJGh2Im5
	Pa/6w0QVLWVsexXk6w0Sg2MhdZ2xOOKTE0MTuWd8WeSyEZGN6XQxrEywvcEI4/aRYlMb/p2oVAo
	/PnD/UWS0DWegb6rAXOcPucQVNX7sQK6W0k4
X-Received: by 2002:a17:90b:1fcf:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b8dcdb783bmr949451a91.2.1797039147798;
        Fri, 11 Dec 2026 17:32:27 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm6030833a91.0.2026.12.11.17.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:32:27 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Sat, 12 Dec 2026 10:32:18 +0900
Subject: [PATCH v3] md/raid10: check r10bio and mirrors sizes against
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
Message-Id: <20261212-md-raid10-r10bio-pool-limit-v3-1-9a18cc0a6446@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNPQ6DMAxA4atEnnEVp+VHTL1H1SEQBywBQQlCr
 RB3r2Dq2K5v+N4GiaNwglptEHmVJGGCWl0zBW1vp45RHNQKjDYFGTI4OoxWHGmMpBsJOIcw4CC
 jLFh5zr2n9mYqB5mCObKX16k/npmCXtIS4vucrXTU39yVkJAbl/vCaGbP9260MlzaMMLhruYPy
 yBh6XXZWtsU2pXf1r7vH2Z3h7wSAQAA
X-Change-ID: 20261212-md-raid10-r10bio-pool-limit-8fe5ff1c428d
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
 Coly Li <colyli@suse.de>
Cc: Song Liu <songliubraving@fb.com>, linux-raid@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797039145; l=5581;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=5GkYYXen+QrYrYFFeHIgk21bAyhqKF/eJFkp15S8UIU=;
 b=++wGNHgTbpcgcP9Tn8VNSn809COitCFRptfaPL4oeEd7huN4mEXczs0J7NNoSWRabITYhN/zK
 b2yehfTI+J+D1T57hlwbAd4FxtZVGXHJLspAt61I1Q8yDsP2RZ2PTF9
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
Changes in v3:
- Skip allocating conf->mirrors_new in raid10_check_reshape() when
  mddev->reshape_position != MaxSector, since conf->mirrors is already
  sized for the ongoing reshape and mirrors_new is only consumed when
  starting a new reshape (reported by Sashiko).
- Link to v2: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v2-1-7f07caab60d7@gmail.com

Changes in v2:
- Only add mddev->delta_disks in raid10_check_reshape() when
  mddev->reshape_position == MaxSector to avoid double-counting
  mid-reshape (reported by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261212-md-raid10-r10bio-pool-limit-v1-1-ebd5f620eefe@gmail.com
---
 drivers/md/raid10.c | 42 ++++++++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..fe045ee839d2 100644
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
 
@@ -4241,11 +4256,18 @@ static int raid10_check_reshape(struct mddev *mddev)
 
 	kfree(conf->mirrors_new);
 	conf->mirrors_new = NULL;
-	if (mddev->delta_disks > 0) {
+	if (mddev->delta_disks > 0 && mddev->reshape_position == MaxSector) {
+		size_t nr_mirrors = size_add(mddev->raid_disks,
+					     mddev->delta_disks);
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

