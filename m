Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234324;
	b=Jy4LMK7EnwnhlLPYKV9ZsKWeBLh5HUTWnzFYFTMDTQTsln2vwPG/sTenNaRdgQ4AzB7T
	 R2cWGnepU5aZTik9CCOb1mr8RNgdZ25e3xZLThpJ6kFCOrqakEXdHPQ1FnNRs5tzq1oOM
	 zJddFizaNUVaXdtjBxAZ70Dt7XMJZ8HUZeHh/KBMy/rllPy4eOqCaFr/XhzeFqoeT7wYS
	 s75+Y+9b6QS/uY/nHc3H4g0fdJut5AuwIrxu85wQW35Ir6Se2wvqo7YwD6P1QI8vu5PoP
	 CKCsHWXkalWDnP5xwlZARMMc65Vd6IrYmRa5FFOK/koL9mgSyjhOFqrS40gcXFDvO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234324;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8OfEMn9uhFifdBs73oV9wgIrg/to5uR3LhfkQitUctw=;
	b=buU4cnsnvUyr0aMoncrVmqxKrY1aAWV0XF1GSMV7ODPTPqe6nwKpWQGEVgGUOMgsf2qg
	 +yw88iVK7Vp4zzxJk9Re3Ob1WpuOGhmOA0Eg3F5N76t5gRCRZ9ltyAv2AAmX5Yp0IllQI
	 6O5IxLS04A3jRaUUNJii8Pg8tuTt6YcSeKnkMhHr0VtIy/Q1KUcFbSbX7K9x+EtUL4qfc
	 b+j8VhtnY4ngqM8n5jI/sLyiY84lrKMFEbujDqp9YMaiRIH52W+GsZlNuZrVUHbffnTGt
	 GyqLsI8PPmBVqpB+9jlBe5Tx9PT9ZqUh2xYPEElTdGck0t7XoyTJCrMB78PNy/gUH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="MScMb6x/";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7912606A31A;
	Fri, 25 Dec 2026 21:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7912606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=MScMb6x/
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 10F72C9336; Sat, 26 Dec 2026 06:32:01 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234321;
	bh=aSkNrBrCrIGPi0hKI/HrBcVYyiAuxXwudv3YwViSMYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MScMb6x/HW38fMJs5wgN4/ZM0TxW6EA1HX0o2n2qL4LSWtI9k34v1eW5UehZZnZ6f
	 9r06wbE6ueCIagkSx3iArWjek295m1Ct7iczYdDtPiDtncVxxzbx0CUKIk7evi+v6O
	 cCUKU965Q2FuyGcDRp3OVUJNrgzJFNBYn3TamWdLKAs7J1uFENHG3ULunj/XlBXiTm
	 Bfy/2cNT3v+yH4Sjv8MNqH3Xqv5WLYIqWnbANW0V4RA50vwhAQLpsAwNPhQ35SKjAp
	 bX4A6/QEGb67eYuXouPB9jLsuGU2oiBwIWol2h2Ie2b1XEGS9k5xWHQLoLHkuYABZv
	 X3bHqDM/MAHFA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Alex Lyakas <alex.lyakas@zadara.com>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2] md: don't take a member as in sync when its own superblock says spare
Message-ID: <20261226-md-spare-in-sync-1-v2@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261224-md-spare-in-sync-1@snowrabbit.org>
References: <20261224-md-spare-in-sync-1@snowrabbit.org>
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

When a spare or a re-added device is given a slot, md_update_sb() writes
the new superblock to all members at once. If power is lost when the
other members have it and the new device does not, the device is behind
and its own superblock still says spare.

On the next assembly super_1_validate() takes the role from the freshest
superblock, but looks for MD_FEATURE_RECOVERY_OFFSET in the superblock of
the device itself. It is not there yet, so the device is set In_sync
although nothing was ever recovered to it. Reads then return whatever was
on it, and a resync after that makes the good parity match it.

Before the freshest superblock was consulted, the device kept its own
role and was recovered from the start. Do that again when its own
superblock has no slot.

That includes a slot that a reshape adds. The superblock of such a device
does not have the new data offset either. With the slot, RAID10 and a
reshape that is still at position 0 refuse to start, and a RAID5 or RAID6
that is further on reads from the device what was never written to it.
Without the slot the array starts degraded, finishes the reshape and then
recovers the device.

Fixes: dc1cc22ed58f ("md: Whenassemble the array, consult the superblock of the freshest device")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Changes in v2:
- Drop the exception for slots that a reshape adds, and with it the
  raid_disks - delta_disks arithmetic. Pointed out by the sashiko
  review.
- A device whose own superblock says faulty or journal is still treated
  like a spare. I tried to keep its own role instead, but then no recovery
  was started and the array stayed degraded.

v1 left such a slot as it was without the patch. I took copies of the
members before a grow, at reshape position 0, part of the way through and
after it had finished, and put the old copy of the added devices beside
the later copies of the others (RAID5 3 to 4 and 3 to 5, RAID6 4 to 5, 6
and 7, RAID10 4 to 5 and 4 to 6). mdadm 4.6 does not hand such a device to
the kernel, as its raid_disks differs, so I added the devices through
new_dev in sysfs.

Without the patch the array did not start at position 0. Part of the way
through, RAID5 and RAID6 came up complete with wrong data, also with v1.
After the reshape all of them came up complete with wrong data without the
patch, but not with v1. With v2 every array that had lost no more devices
than its level allows started, finished the reshape, recovered the device
and read back correctly, on md-7.5, 6.18.71, 6.12.123 and 6.1.196. With
more devices lost it does not start.

The rest is as in v1. I took copies of the members around the superblock
update that --add or --re-add makes, and assembled the old copy of the new
device beside the new copies of the others. RAID1, 5, 6 and 10 all came up
complete without a recovery. With the patch the device is recovered from
the start.

I also killed a guest at a random time during --add or --re-add, with the
writes to the new device delayed by 300 ms. On md-7.5 without the patch,
410 of 1560 kills left this state, and all 410 came up complete with wrong
data. With v2 it was 382 of 1400, and all were recovered. These were
virtual machines. I have not cut the power of a real one.

As with v1, a RAID5 or RAID6 that was dirty when it stopped at this point
is no longer started by --run and needs --force.

 drivers/md/md.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58c..c72a88c 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2233,6 +2233,20 @@ static int super_1_validate(struct mddev *mddev, struct md_rdev *freshest, struc
 		role = le16_to_cpu(freshest_sb->dev_roles[rdev->desc_nr]);
 		pr_debug("md: %s: rdev[%pg]: role=%d(0x%x) according to freshest %pg\n",
 			 mdname(mddev), rdev->bdev, role, role, freshest->bdev);
+
+		/*
+		 * The other way around, the freshest superblock can give a slot
+		 * to a device whose own superblock has none yet, because the
+		 * update that gave it the slot did not reach it. Then nothing on
+		 * this device says that it was never recovered, and we must not
+		 * set In_sync. Leave it as a spare, so that it is recovered from
+		 * the start. The same goes for a slot that a reshape adds: this
+		 * device does not know the new data offset, and data may already
+		 * have been moved to the slot.
+		 */
+		if (role < MD_DISK_ROLE_MAX &&
+		    le16_to_cpu(sb->dev_roles[rdev->desc_nr]) >= MD_DISK_ROLE_MAX)
+			role = MD_DISK_ROLE_SPARE;
 	} else {
 		role = le16_to_cpu(sb->dev_roles[rdev->desc_nr]);
 	}
-- 
2.54.0 (Apple Git-157)

