Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892885;
	b=zuM15lx2W0qLJtpMgGGimH+VqgItpmCPZsKnfuFKTFKY/0KZxSsFrC/4Ws3feJXqNXB6
	 XeQn+88+qzcCc0XcsNaZAcbbK8IjUUb66MBdYwdzNghVLVjtE2xr0CW5ud//lRM4XAfgs
	 Ul2/0D8wLT5BdPuJDy08XId7+2GLFJJCfRalQ1S57U/HHC0Qkwn/kYIgHezCz24dyGdhu
	 nSNgRpbCgO63zpKbbX9WPaT0wDtpvW6Vbhbs0MrJn1hBLc9ktZ/ARKqMgcwHUsoVxncsW
	 0lXW6RHUVZTHQ3ygJrK9jo9+did0ichU0LpQvxvcap1jOIAq2aSi0s36FdVanmrt/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4bVA0St/IC1LqKx4UAD/2STIHE+XRjoEDT52JbH3d4M=;
	b=f7jaCCQ6Qjran5xdiv4PVI9C4C4h6QPBFMPJpi1Vml/LJZZI9BRC8ZS605l8dvW+k8Kz
	 0J0GMScIVvMMMScPUKGXgYYx69caaG1s+NJA9mBj5JyHbM4WN13T7j1Oo9MUKwYNdJQP/
	 NqAbbLkfhACvyqjMvQHFcTsrGuFWFwtWd+Kn1Yw5D/hY4hCjAjwRD4gAFfQkLPvN4vYsL
	 7Dz+RJjXztM1oMev88x80YFQJSooqW8V2ZV626veBQnCW7zgAkPUo6u+7HHEksq/ndMTx
	 +24xnmGauwF+d0+Zmn4gwbwx2bSy/ffgk4de4a8WyEVTRk75zhK0/2JeTYiLAjGZ+GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKs3LtKb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C216A60A2601;
	Thu, 10 Dec 2026 08:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKs3LtKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B181F00A15;
	Thu, 10 Dec 2026 08:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892885;
	bh=4bVA0St/IC1LqKx4UAD/2STIHE+XRjoEDT52JbH3d4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LKs3LtKbPQYRhCdeA/WwqHqLizs6oRQ8+7KSKn9B/nZ9TusGjrWFoeCNVu8GjiKlR
	 9Z9liA6rov0QZtd/98I+c0M3OqLkCiiD3aPct1ArGqjqP2Z/f/bS7BLTPwOqsCgeSV
	 /jiWOU1tFhne36r6kzMaedNMymnN7RmVfxTOrxl8rgHi5JyeDyb58WoZiBK4atc+ZV
	 gf6mBvRbGfeNP71BiftST83J41WAr5Ecjp001i5N08hLDvFtaU7pXrIIfSnBW2gLpX
	 vjIAMF8cRCAcKoihxV6W9j8cL+2fj+QnIOI8oDH8y/0ft7jFMb0vs/DgpGHRQ3sPWi
	 oXi6clO56XyoA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid10: use core discard handling for near layouts
Date: Thu, 10 Dec 2026 16:53:52 +0800
Message-ID: <20261210085356.413116-22-yukuai@kernel.org>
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

RAID10 handles discard requests inside raid10_make_request(), so near
layouts cannot use the common MD discard submission and bitmap
accounting path.

For a near layout, each member stores a packed sequence of the array
chunks assigned to it. Add a map_sector callback that maps array
boundaries to the exact contiguous member range.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/raid10.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 2dddac81db18..1c3873dec99a 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4070,10 +4070,13 @@ static int raid10_run(struct mddev *mddev)
 	mddev->dev_sectors = conf->dev_sectors;
 	size = raid10_size(mddev, 0, 0);
 	md_set_array_sectors(mddev, size);
 	mddev->resync_max_sectors = size;
 	set_bit(MD_FAILFAST_SUPPORTED, &mddev->flags);
+	assign_bit(MD_FAST_DISCARD, &mddev->flags,
+		   !mddev_is_clustered(mddev) &&
+		   conf->geo.far_copies == 1 && !conf->geo.far_offset);
 
 	if (md_integrity_register(mddev))
 		goto out_free_conf;
 
 	if (conf->reshape_progress != MaxSector) {
@@ -5076,20 +5079,44 @@ static sector_t raid10_bitmap_sync_size(struct mddev *mddev, bool previous)
 	if (previous)
 		return raid10_size(mddev, 0, 0);
 	return raid10_size(mddev, 0, conf->geo.raid_disks);
 }
 
+static sector_t raid10_map_sector(struct mddev *mddev, struct md_rdev *rdev,
+				  sector_t offset)
+{
+	struct r10conf *conf = mddev->private;
+	struct geom *geo = &conf->geo;
+	sector_t stripe = (offset >> geo->chunk_shift) * geo->near_copies;
+	int disk = rdev->raid_disk;
+	int first_disk;
+	int copy;
+
+	first_disk = sector_div(stripe, geo->raid_disks);
+	if (disk < first_disk)
+		stripe++;
+
+	copy = disk - first_disk;
+	if (copy < 0)
+		copy += geo->raid_disks;
+
+	return (stripe << geo->chunk_shift) +
+	       (copy < geo->near_copies ? offset & geo->chunk_mask : 0) +
+	       rdev->data_offset;
+}
+
 static struct md_personality raid10_personality =
 {
 	.head = {
 		.type	= MD_PERSONALITY,
 		.id	= ID_RAID10,
 		.name	= "raid10",
 		.owner	= THIS_MODULE,
 	},
 
 	.make_request	= raid10_make_request,
+	.map_sector	= raid10_map_sector,
 	.run		= raid10_run,
 	.free		= raid10_free,
 	.status		= raid10_status,
 	.error_handler	= raid10_error,
 	.hot_add_disk	= raid10_add_disk,
-- 
2.51.0
