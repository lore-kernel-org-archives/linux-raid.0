Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243195;
	b=4JT/obUU+gJ5aLIk75Z9bFd35gTPwQw+TWEV6pFSFC6zUContntF70XX4EfbKtEaFbBX
	 bUqXqPLJfVjkVjGVReXnNLUU1QT1iOu8mK8iMlrBW0KgQmldq3VQM97uZrEdYiqXEh4zJ
	 tZPCZ5XuvxTBV4Z+i1N10kVElJovHBk0d/YLSGOQnM7etdpHmPrPQxalx0tL/fqaiaF5a
	 FihIzemME2uA1o7PNLWj0O/bpqUGTFn8hCRX9fv69SrjxLmPiAzVUhOCL2QIHVEIiZJYS
	 50qEBwVdfCmG7IFQqQw+mIcxkaumHDjuLOifFGFIZMsld1ui6ojvdLUN3NfT6V5PyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
	b=Ml31fYS+YgimZyxW86C562A1QPmwHkMYcAoq6sGnGstNg6v+S1uzeK/7/MxVQt38cNBb
	 PAaipQ+fKNTA9T8kijyMVzSBOdf8Y07ZP9soGeoCU4ldptJRQjQil4yom0iLWCjoVMXSk
	 6PkvQ6FTjKH+04SVQPoEUCGRNAghq7ws8yxDNXbsBBV3/XRz+NmHY8ExLW29JBtdmyUp5
	 eoj4Moc1Jr0ejvP1jD05PdWDuAmAkzndvmIgdPDTRXuIY2zxKI+qCyfLUXONgau9kaz5S
	 Kcq6RU6BS7BANMpj1oC2BYROH8ISwZf6PP7bg3IW+67fz5mGMkdfjVurCMBCMMAC9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDz6g6rs;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1553F606A330
	for <linux-raid@vger.kernel.org>; Wed,  2 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1553F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDz6g6rs
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2314576866b.0
        for <linux-raid@vger.kernel.org>; Wed, 02 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243193; x=1796847993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
        b=rDz6g6rsnB/fdWE4ShuJel6vNhMMDbV7jWHNaNYzlbOd15RsUFWzKPd4UDSz1GiFE8
         nnqx9JGqlvD2wJ20NSTT0c/H+GzxZhzglRqsXo4nCIGZPN6JvyJkbFu6qxp/mOl+BkZm
         F2NeIuVYXnMRMVl12uyZEpqnS01ArVPN0K2DY8B4jcr+rS+IqCX1SsnYesq2xB7oCJl+
         n7cvvobjR5JakxWauE8UsO7siAqFQ3t4zYc52hjQ6TWd5gZZNZjGwmr2qGdRYuFwHl6k
         CucLjBz8naJzIuHwND93F4Tnz8uGG+7nQda3EmnGij1Kct+R5LxvSXuiOyTGdVzee0cZ
         boWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243193; x=1796847993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sz74PkY4z2oGQ9+h75qQXeVEDPXS0zGDT3lIq25t7EU=;
        b=ZpbENlKFKdNT6gO4qQD/c7V4Wm4AorieVq9a7iHSMqvk+cXz+xGShWFO5FYNh99fe+
         ztId6fHhxpWLhg5Cq7MDpPMy+0JsEJEk0lUd8+0H10RhhxdRTg3y5n2mmEVeJMIht1YA
         ioAKMxs7xy+Qo94JYRqt5PGhEWNXzDwHYI63kZk4P8XOGbWEjqi5C3qqspR6Wv/9d8Gk
         Qk0J3dc5VjbMvLdUPeOBf0rGvxp/2LvTP6ruMiRpK0qZttJ1UY5s4HBEc2gUZazbb2Cr
         a+FLVUUN42xcMnd7xGfp7AW/EfmoBeAZr/ib2gjUEeNjqjO3n57sP6fCoEaeJUuXoGF4
         ywLg==
X-Forwarded-Encrypted: i=1; AL+hErG0Ynk/uCDkK4eNKpwZA8WpgHDpdXmsY9EcVA+RYYBHxa/zwX5lQ2z/5UQ5e/SYv4iDAGrFJ+181KqU@vger.kernel.org
X-Gm-Message-State: APuU4Z++Iri3UMfooUm1Kj//L3VI8vN3QEKAbzi7GQJct8g0ezQgz9b8
	VBFJENN2b6GKnCX0UmKB6E+MGQ3chHh+hMET/Nlh6MA9poR9BZnOJmfV
X-Gm-Gg: AZFdTZc9ANAb3E3uNFELJoWUAegg8mYZUJSHUWkcWqK7tuCmxEiHeDB6DpcKY446YNb
	Gu6psizDdAvVWUYlpp1sOVmFhZcKs6bbhZnPfhDG74aB5Y0Wyge7J7wOlSDzxy78TGs4HTzP5bP
	k8xdfF6P4UOGZsWIhJI4S5EKrQMKvme/4K2alat1UaxoX7HLC2y3dKNjZOcc9bqyqPa2tuk6BWS
	0NI1muObIsQjRa2NMO7FvmxBhbHDg93nlB+1Fxbqsq4zzoNj/KeZb0AnM+6p6rA23flydKBw0TC
	4umBJyqONU+PNUUyBCqK1MFWvZ5mYoqOAElvvYx1gjUmHuwX7LRFxuNwrDMOsUr/jzJWqO9RjOX
	qOMhyt/jAUF3FqtgneCb+wA0nWdbx30ipGEnpR0sTm44JBqLblSheM1iuUedNMrW33LrckqIjKb
	0TfftYqA7fInXjUWQ2/3AG2QkwEBkHuSTGcyKj0K3Fhi3/i8qcvEaWIWBJvy364GcrVA0IO/r3D
	UkupIpLLPbe7cPVLqo/havOs32PmKtL2pD8KTXI/g/ENIwcE/IvLzn/AJ4nLL6ulGAh7TekK+4J
	QbnuHagojfUE+f+lUE1IdurXaz9eYPGIPvIIAQT/v7Pm9Xy8qCB3TUrjesK5WuqlX4aA/sLZx2S
	Hkw==
X-Received: by 2002:a17:906:68db:b0:c50:475d:980e with SMTP id a640c23a62f3a-c513ac9c694mr2403395866b.38.1796243193295;
        Wed, 02 Dec 2026 12:26:33 -0800 (PST)
Received: from localhost.localdomain (87-205-122-125.dynamic.inetia.pl. [87.205.122.125])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b002b9fsm1356164766b.78.2026.12.02.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:26:32 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dm-devel@lists.linux.dev
Cc: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	dlemoal@kernel.org,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] dm-table: take the zone size from the zoned devices of a target
Date: Wed,  2 Dec 2026 21:26:31 +0100
Message-ID: <20261202202631.664896-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201121037.366367-1-illofspeed@gmail.com>
References: <20261201121037.366367-1-illofspeed@gmail.com>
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

dm_calculate_queue_limits() stacks the queue limits of all devices of a
target and, for the first target whose stacked limits are zoned, records
the stacked chunk_sectors as the zone size. validate_hardware_zoned()
then requires every zoned device of the table to have that zone size.

A target with DM_TARGET_MIXED_ZONED_MODEL (dm-zoned) can also map a
regular device, and blk_stack_limits() combines chunk_sectors with
gcd(). The chunk_sectors of a regular device is an I/O boundary, not a
zone size. (A zone size is an I/O boundary too, because BIOs are split
at zone boundaries, but the gcd() of the two need not be a zone size.) If
the regular device's chunk_sectors is not zero and not a multiple of the
zone size, the recorded zone size is smaller than the zone size of the
zoned devices, and the check fails on the zoned device itself:

  device-mapper: table: 253:0: zone sectors is not consistent across all zoned devices
  device-mapper: core: Cannot calculate initial queue limits
  device-mapper: ioctl: unable to set up device queue for new table.

dm-zoned's .io_hints sets chunk_sectors back to the zone size and clears
BLK_FEAT_ZONED, so the zone size taken from the final table limits at
the end of dm_calculate_queue_limits() does not replace the wrong value.

Such regular devices have become common. md RAID0 arrays report their
chunk size since commit 4b8beba60d32 ("md/raid0: set chunk_sectors
limit"), md RAID10 arrays since commit 7ef50c4c6a9c ("md/raid10: set
chunk_sectors limit"), and md RAID1 arrays start from
BARRIER_UNIT_SECTOR_SIZE (131072 sectors) before stacking the limits of
their members since commit 86d801e895b8 ("md/raid1: restrict atomic
write limits and handle runtime constraints"). With a host-managed drive
with 256 MiB zones, dm-zoned can no longer use an md RAID1 array, an md
RAID0 array whose chunk size is not a multiple of the zone size, or a
dm-linear mapping on top of one, as its regular device. md RAID5,
dm-stripe and NVMe namespaces that report an I/O boundary set
chunk_sectors as well.

Take the zone size from the first zoned device of the target instead.
Every zoned device of the table must still have that zone size, and
tables whose final limits are zoned (dm-linear, dm-crypt, dm-flakey and
similar targets on zoned devices, where every device must be zoned)
still take the zone size from the final limits, as before. The stacked
limits of a target are only zoned if one of its devices is zoned, so the
iteration always finds one.

Reproducer: a zoned null_blk device (256 MiB zones) as the zoned device
and an md RAID1 of two loop devices as the regular device; "dmzadm
--format" succeeds and "dmzadm --start" fails as above.

Tested on v7.4-rc5 with lockdep, KASAN and DEBUG_ATOMIC_SLEEP: dm-zoned
now starts with md RAID1, md RAID0 (512 KiB chunk) and dm-linear on md
RAID1 as the regular device. Tables whose zoned devices have different
zone sizes are still refused: by the dm-zoned constructor before
dm-table checks them, and for dm-linear by the check against the final
limits, which this patch does not change.

LLM coding assistants (Claude Code, with reviews by OpenAI, Google
Gemini and GitHub Copilot models) were used for the root cause analysis
and for drafts of the code, this changelog and the tests.

Fixes: 2d669ceb69c2 ("dm table: Fix zoned model check and zone sectors check")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---

Changes since RFC (review by Damien Le Moal):
- Set zoned = true in the BLK_FEAT_ZONED branch: the if already checks the
  flag (suggested in the review).
- Reworded the I/O-boundary text in the commit message and in the code
  comment: a zone size is also an I/O boundary; the point is that a regular
  device's chunk_sectors is not a zone size, so a gcd() over the devices
  need not be one either.
- Sent as a single patch with no cover letter.
- No functional change: zoned = true is equivalent to the RFC's assignment.

 drivers/md/dm-table.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b..4c39c97f3 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -1742,6 +1742,17 @@ static int device_not_matches_zone_sectors(struct dm_target *ti, struct dm_dev *
 	return bdev_zone_sectors(dev->bdev) != *zone_sectors;
 }
 
+static int device_get_zone_sectors(struct dm_target *ti, struct dm_dev *dev,
+				   sector_t start, sector_t len, void *data)
+{
+	unsigned int *zone_sectors = data;
+
+	if (!bdev_is_zoned(dev->bdev))
+		return 0;
+	*zone_sectors = bdev_zone_sectors(dev->bdev);
+	return 1;
+}
+
 /*
  * Check consistency of zoned model and zone sectors across all targets. For
  * zone sectors, if the destination device is a zoned block device, it shall
@@ -1815,8 +1826,17 @@ int dm_calculate_queue_limits(struct dm_table *t,
 			 * After stacking all limits, validate all devices
 			 * in table support this zoned model and zone sectors.
 			 */
-			zoned = (ti_limits.features & BLK_FEAT_ZONED);
-			zone_sectors = ti_limits.chunk_sectors;
+			zoned = true;
+			/*
+			 * Take the zone size from the first zoned device. The
+			 * stacked chunk_sectors can be the gcd() with the
+			 * chunk_sectors of a regular device that a mixed zoned
+			 * model target (dm-zoned) maps. A regular device's
+			 * chunk_sectors is not a zone size, so the stacked
+			 * value need not be one either.
+			 */
+			ti->type->iterate_devices(ti, device_get_zone_sectors,
+						  &zone_sectors);
 		}
 
 		/* Set I/O hints portion of queue limits */

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

