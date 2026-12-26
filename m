Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302743;
	b=UKmQF5tj/GzfUNvFkQ7z3ee+OB0VE96k/IvPrEMWMUQhUCqNtZXVplyKec0yRnjSck51
	 /gxI/xuRzZ/4H7t0YwoS5oMmKqJwRnSENQHkUBrj+wFvVrov4zR5vxC6MhewNVtiNHOlo
	 jk41w/qkTsnLyqQlr+OaxTHzE2Yuv1fosZpjkYyW9KrTHZziZ6YdCkgPk4Hjnygo1KYv8
	 fQ4IG0fzdnvu8b5EiNnkd0eBoNKIb/6s6TgIdjNXgkLbGMm7kygkKBCI+t+wWE4H008rk
	 kY31YSE70zP+NKkVAE7l+JXsPjuWfQDZsrRpHguoCLoHUSzFRRWCid5XvE1aSk0+Zzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302743;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/yPPqVPcixLPUJ6gTPRue3Y9tYtJURECrQDWchZ5g5s=;
	b=06HU4UH1YQ5KL+uu/zYlBEkWjNyVseEexBk/zQ6BiYZqSE8bVLAbSzJFp0ilPHzaCTxJ
	 txsnjuyeLWv1sEIw6Ii+4JdfA8Ghr3KvJ/L3DxAZbGKmiQSjhsEoRpvawEzUYv4D+UqG6
	 8KCkZ9wjUPqQpUQYkxPITNs079lS3e2AytFwuU1upOcaJsLK8ouL7p5jNfhUtY98Zcuzs
	 r21ukbTOlv3RzU/TlPg7Yd5Z9uD8V03LRJau0tn3Dz0WtMroogTjPeQO6rnwx5zjoGWM7
	 OmbD37V0fdMb4eBur97YrKnBz/FFmBnGXl/Qq7201xPoYSBH0HHd5x/uyTgIW4WUTYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RuFh02DR;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5879C606A31A;
	Sat, 26 Dec 2026 16:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5879C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RuFh02DR
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 107ADC9336; Sun, 27 Dec 2026 01:32:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798302735;
	bh=HrSmcSSohh84xKBtjGotR18RqGtrsNgJ23FPck6i4NE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RuFh02DRekA+JMPp3a5IBbJ2gPshbIuxfP5i9NXbHIz8zcfMDpS97kj2NEmO5/w8V
	 S+hgkaY7C/o+VRPPBdOsZmkSsAm72KoumkNdbBdusKjYgNjDjAYcAMQujxAtItVG6r
	 EqVILwmbofhYNEsurcIkInij06Nw2H/DllSM80un9N1SRJhh6W7rucRuwpqAQBXSKW
	 WepewsQdnauH+t1V1sIp892EU3KHxHpgtlolOKJHSmVRXe/uZ5UeURHOZ5fmSq4RPQ
	 o7Ip63RBH9rTBnjjsi9DXqw1z7dHMHle4+HT20d6EXonwhMyyL7D24gvVrG7OwnYxt
	 7CpeQI1cWrvQA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] md/raid10: set the stride of the new geometry when a reshape
 is started
Message-ID: <20261226-md-raid10-stride-2@snowrabbit.org>
Date: Sun, 27 Dec 2026 01:32:13 +0900
In-Reply-To: <20261226-md-raid10-stride-1@snowrabbit.org>
References: <20261226-md-raid10-stride-1@snowrabbit.org>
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
data.  On an array of 64 MiB 25% of the blocks read back wrong right
after the chunk was doubled, and 52% after it was halved, again with
nothing reported.

From an offset to a near layout the data is moved correctly.  But
raid10_find_virt() uses the stride as well, and when a device was
replaced before the array was assembled again, the recovery hit a
BUG_ON() in raid10_sync_request().

When a reshape is continued after an assembly, setup_conf() has set both
strides.  Use the same calculation for the new geometry when a reshape is
started.

That calculation is not right for a far layout, so refuse one in
raid10_start_reshape().  raid10_check_reshape() does that already, but it
is not called when only the data offsets were changed and "reshape" is
written to sync_action.  So far raid10_start_reshape() accepted this, and
md_start_sync(), which asks raid10_check_reshape(), then did not go on.
No data was moved, but no recovery ran any more, and the array could not
be assembled again.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: refuse a far layout in raid10_start_reshape().  The numbers of damaged
    blocks are from a new run.

 drivers/md/raid10.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd04..35a5835d 100644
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
@@ -4344,6 +4350,13 @@ static int raid10_start_reshape(struct mddev *mddev)
 
 	if (setup_geo(&new, mddev, geo_start) != conf->copies)
 		return -EINVAL;
+	/*
+	 * A 'far' layout cannot be reshaped.  raid10_check_reshape() is not
+	 * called when only the data offsets are changed.
+	 */
+	if ((conf->geo.far_copies > 1 && !conf->geo.far_offset) ||
+	    (new.far_copies > 1 && !new.far_offset))
+		return -EINVAL;
 
 	before_length = ((1 << conf->prev.chunk_shift) *
 			 conf->prev.far_copies);
@@ -4390,6 +4403,7 @@ static int raid10_start_reshape(struct mddev *mddev)
 		conf->mirrors_new = NULL;
 	}
 	setup_geo(&conf->geo, mddev, geo_start);
+	set_reshape_stride(conf, &conf->geo);
 	smp_mb();
 	if (mddev->reshape_backwards) {
 		sector_t size = raid10_size(mddev, 0, 0);
-- 
2.54.0 (Apple Git-157)
