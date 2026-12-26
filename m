Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256702;
	b=lDUQkgZBW82rJZE9s6B3aIRj8tY+DVBoTnA1N4TCG6cmFLoPAcpcrJXhlvaUJxOS2qYe
	 00k2ViTshANffU/xcsjAgNnmsia8E9mPdvbKmx83LoK291s3aAuWllBFZPasnR3HV3RQ/
	 SKmK+9gGpVw3SVqmz8DCpWhgibiZ26/3McxZhtD5M7yyKQLIEb9p+O9ECpU76MApxaW6B
	 vEAinkhq+V2nTLmhuZ1OnwUb++Q+J+Ub6YVwW6dzuSTFMPsm+rz9oyY/LPvQY2vllHUt7
	 ZAHsy268uXMS74zjuOKchtNq5aAx+c2oyWAqwT2oR+hbh7uoMCFKZm58iuBa8dmTU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256702;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LH7RQaWE8y4eyEFK152yso3RqQ0PfjmfsdLHu7asLWE=;
	b=woFhkHddMNmaETxpcU7Lq2bB49GyjK2VmMVNKKkms03SuMBp8Zj4qyu2Nwcuc94o3ruL
	 S0wcSCxL2WPM5gnWyPAfj5qQNUaSNWZTSWg3TxGGlWeJPX9K/8YhRG7ppbm+UWuYGybl9
	 aD38olLlZ/p9ie/Eos+Geqoe+66PJzrNEAU0WXS4/aapvXLEScCP6WvJLcwetb3RIknxr
	 eMYWNxiE7ZRgrbbRsj28oCn3/MEspZiD2jPzLHGt63BaJW6fwk5i1bvBULrFcYTmiRYEu
	 TBubeq0KF+C0o1+PABW+ne9rvwI0Iu49QGD5oKoZyrQlekYMWfyltINDMtcimNAXxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QrThJibG;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B89B5606A31F;
	Sat, 26 Dec 2026 03:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QrThJibG
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 644C3C9019; Sat, 26 Dec 2026 12:44:59 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798256699;
	bh=49x8Eg4tI3hNW+htZaBgYV8PtO90n0zJ8UAXyKCmZ2Q=;
	h=From:To:Cc:Subject:Date:From;
	b=QrThJibGYRyqXK3ZBRUXjJNAlX1hLW2xd70AEebkq0PQoRrPDEuK+aiT6kjOexyjt
	 Fm5Z6c8Sx6cftP6vmmwEG9ry9AR8da1marm+tMwSJZDzOBk+EgMTVEQoVT+12BGk4q
	 amc8ObU6BK/JYpXK3CfCOId9gKwHoMQ7bauTOShpmUJ980QXEN+hP99xTeieBk4hW2
	 lww7fgEAJdjoVqDIjt2eFwMe/KETvz4uK8H6oHo1vwD4UYUzXYrV/n245PayWMFk/h
	 WiG9sZgD06WGw7SLtC/vKXpZeNbZ5dPahbwjnxSFdB6tWLcvTygQsSrONLc9RltiQD
	 qQ0kRlUmvms1w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md/raid10: set the stride of the new geometry when a reshape
 is started
Message-ID: <20261226-md-raid10-stride-1@snowrabbit.org>
Date: Sat, 26 Dec 2026 12:42:51 +0900
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

A RAID10 is damaged by "mdadm --grow --layout=o2" when it had a near
layout, and by "mdadm --grow --chunk" when it has an offset layout.

raid10_start_reshape() fills in conf->geo with setup_geo(), which does
not touch geo.stride.  Only calc_sectors() sets that, when the array is
assembled or resized, so the reshape runs with the stride of the old
geometry.

For an offset layout the stride is the distance to the next copy, one
chunk.  After a near layout it is the size used on each device, and the
second copy is written that far beyond its place.  Without spare room on
the devices these writes fail, and two of four members were kicked.
With enough room nothing is reported, and the second copies are found to
be in the wrong place when the array is assembled again.  With a changed
chunk size the stride is the old chunk, and the copies overwrite other
data.  On an array of 64 MiB between 29% and 53% of the blocks read back
wrong right after the reshape, again with nothing reported.

From an offset to a near layout the data is moved correctly.  But
raid10_find_virt() uses the stride as well, and when a device was
replaced before the array was assembled again, the recovery hit a
BUG_ON() in raid10_sync_request().

When a reshape is continued after an assembly, setup_conf() has set both
strides.  Use the same calculation for the new geometry when a reshape is
started.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid10.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0..15efaa3 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -3717,6 +3717,16 @@ static void calc_sectors(struct r10conf *conf, sector_t size)
 	}
 }
 
+/* calc_sectors() does this for an array that is not being reshaped. */
+static void set_reshape_stride(struct r10conf *conf, struct geom *geo)
+{
+	if (geo->far_offset)
+		geo->stride = 1 << geo->chunk_shift;
+	else
+		/* far_copies must be 1 */
+		geo->stride = conf->dev_sectors;
+}
+
 enum geo_type {geo_new, geo_old, geo_start};
 static int setup_geo(struct geom *geo, struct mddev *mddev, enum geo_type new)
 {
@@ -3846,11 +3856,7 @@ static struct r10conf *setup_conf(struct mddev *mddev)
 			goto out;
 		}
 		conf->reshape_progress = mddev->reshape_position;
-		if (conf->prev.far_offset)
-			conf->prev.stride = 1 << conf->prev.chunk_shift;
-		else
-			/* far_copies must be 1 */
-			conf->prev.stride = conf->dev_sectors;
+		set_reshape_stride(conf, &conf->prev);
 	}
 	conf->reshape_safe = conf->reshape_progress;
 	spin_lock_init(&conf->device_lock);
@@ -4390,6 +4396,7 @@ static int raid10_start_reshape(struct mddev *mddev)
 		conf->mirrors_new = NULL;
 	}
 	setup_geo(&conf->geo, mddev, geo_start);
+	set_reshape_stride(conf, &conf->geo);
 	smp_mb();
 	if (mddev->reshape_backwards) {
 		sector_t size = raid10_size(mddev, 0, 0);
-- 
2.54.0 (Apple Git-157)

