Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114459;
	b=Q0QJ0rySS9anIj/XA0ovToBBYW47bmb4xJftNTWWRavBH/49iVRRS3JVSo1Loa1Rtl+Z
	 IQ10K8BT0bh1eV2Eyc78fYv9rV12IpyVONsTUGe/clf6UkE9uP6zLrxnDDBcWfav8GBo6
	 UO7ShaLXPAnsyh6X5ZFrTKTcPE+cxX7B4IJyWg6TZRhwuJIo5qW0UH7jfFRxTj3ANpRqo
	 o+1TnNdRhLSgDm/hjna8A4xwq9QNw3BaX7Go3YRwbP90S3Mr3PbxRDriOLM03KiqfxnIr
	 1ZARknRw7XAVoWTTtWmmRUWVbnTOmZ7KFdWi+8V/vp7VwDHIqIpY19X4aDUFUW+abEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114459;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=22NM/oIJoL867yqcjYlykCdfTQ5nSeqr5D5hYiEJdJE=;
	b=Xmqt7jqfz4afcwMBkboKiYrHp3cFDb5UJhLMl70pKu4cNDIzBqx1+sqsJfxeAfc5sekW
	 rZfsEC8JFV1Pc1j9WICM22fOpglNLspjsF5BqnVnEGp5AeIzaNbBPl8TTFIVrFmDGhSpa
	 gMJrns5SZpkfrrovDiT+jG3ZkSvDxNqvVq+/iWL177eA+ndOVzEwnbCuDbSKSlg+ot/17
	 sPpVqcXsKOHKanxHgAMDfrG3Q4XRoYpudiqfsQaeJav2iLMvivEZZOoF5C3e/5bV7fLa9
	 WnzdjFX0hc5VmtYGVWFBfpCcKWQYFjGdk4F5AXssVE3sDJyhtGUeso9jWl8pliEs8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="Y1la/C5B";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B70D8606A31A;
	Thu, 24 Dec 2026 12:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Y1la/C5B
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B49C8C9313; Thu, 24 Dec 2026 21:14:17 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798114457;
	bh=DsBQi6N1E2iMPuX4sfALW+ssP1jigF6E4gosKFon2X0=;
	h=From:To:Cc:Subject:Date:From;
	b=Y1la/C5BxJD13fx/tOEquMAl2Vm08tS/oH7tDIx0Vo93oOPlQOSSCFlJFjeo/zRtq
	 3YkCd6t3FWgFBZ15dnZV9+9Grlx3zXwFQ+2ktIdPVRM9c2KCbc+GwZOKJwfy/3mXHE
	 AHMfViIvE0PwiEPICNel57gocfcyz4LezzQlEzoPZn+wsaGgZgGAcIJCfNrhY7GA10
	 QoJ/kS/R8E7ayJUYAnTMaYfOvLfO9gK2uRkU6c4CNRYPX0+eJmFinij+91SouVpYGv
	 VT3sWNIXxksW+InqZup5tPTFUW/UKzK9tF0jdj40gU81H96VdiXoGEskmQTg6whqVz
	 bOqs7LxwQ6f+A==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Alex Lyakas <alex.lyakas@zadara.com>,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md: don't take a member as in sync when its own superblock says spare
Message-ID: <20261224-md-spare-in-sync-1@snowrabbit.org>
Date: Thu, 24 Dec 2026 21:14:16 +0900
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
superblock has no slot. Slots that a reshape adds hold no data when the
reshape starts, so they are left alone.

Fixes: dc1cc22ed58f ("md: Whenassemble the array, consult the superblock of the freshest device")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I took copies of the members around the superblock update, put the old
copy of the new device beside the new copies of the others, and
assembled them. RAID1, 5, 6 and 10 all came up complete without a
recovery, after --add and after --re-add. On RAID1 every block of the
new device was wrong after --add. This was on v7.4-rc7, md-7.5,
next-20261221 and the current 6.18, 6.12, 6.6 and 6.1 stable kernels.

I assembled with --run. On md-7.5, 6.18, 6.12 and 6.1 I also tried
--assemble --scan, and "mdadm -I" on each device followed by
"mdadm --run"; with a clean array both give the same. A plain --assemble
with the devices listed is declined by mdadm.

With the patch the device is recovered from the start and no block
differs. I ran that on md-7.5, 6.18.71, 6.12.123 and 6.1.196, where 6.1
needs the hunk adjusted.

I also did it without copies. A guest runs --add or --re-add and qemu is
killed at a random time, with the writes to the new device delayed by
300 ms. On md-7.5 without the patch, 410 of 1560 kills left this state,
and all 410 came up complete with wrong data. With the patch it was 405
of 1560, and all were recovered. Without the delay, 4 of 6400 kills left
it, again all with wrong data, and with the patch 4 of 6400, all
recovered.

The AlmaLinux 10.3 kernel, 6.12.0-264.29.1.el10_3, does the same with its
own mdadm 4.4. With the delay, 81 of 267 kills left this state. In 80 of
them the new device was taken as in sync without a recovery; the other
was a dirty RAID5 that did not start. When the guest booted normally,
systemd assembled the array that way by itself. The same source with the
patch, built with a smaller config, had 72 of 256, and none was taken as
in sync. Without the delay I did not hit it in 658 kills of the
unpatched kernel.

These were all virtual machines. I have not cut the power of a real one.

Growing a RAID1 from two to three devices has the same problem, and the
patch fixes it too.

One thing changes: if a RAID5 or RAID6 was dirty when it stopped at this
point, --run no longer starts it, and it needs --force. Before, --run
started it, and the resync made the parity match the wrong data. It is
already refused in the same way when the new superblock did reach the
device.

I can send the test script to the maintainers off-list.

 drivers/md/md.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890..5bc9b11 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2222,6 +2222,21 @@ static int super_1_validate(struct mddev *mddev, struct md_rdev *freshest, struc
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
+		 * the start. Slots that a reshape adds are fine, they hold no
+		 * data when the reshape starts.
+		 */
+		if (role < MD_DISK_ROLE_MAX &&
+		    le16_to_cpu(sb->dev_roles[rdev->desc_nr]) >= MD_DISK_ROLE_MAX &&
+		    (mddev->reshape_position == MaxSector ||
+		     role < mddev->raid_disks - mddev->delta_disks))
+			role = MD_DISK_ROLE_SPARE;
 	} else {
 		role = le16_to_cpu(sb->dev_roles[rdev->desc_nr]);
 	}
-- 
2.54.0 (Apple Git-157)

