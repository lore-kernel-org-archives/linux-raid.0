Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768764;
	b=IqJ9TqHwP+8zXHzQiTsqUvBCleMB8CQ7FaoxNPo8AVnmK8z9zWchat+/CbcyeBRyVarT
	 FH1eKt5Ie71XjB22ozMjx7bMwtGwo4fXKOmzNjx/xdRtUUcbmhSiF/fHaFbXWVsb4ul00
	 7YeBz/RYJahw8LqZAti6TxN4Ns03Kp2OFVOwvdxVx0xLjfxtjRCg0/VYicgDTm7Pr3Ne1
	 dchsdSjtyr4jb3nLW+M+0u4pm/2KPciU60JrsbOUXet3V9ISieYz/6u0RitkC0OgshNVZ
	 d4Fm0aw+Jsuu3j31XUQD7tpRHUrDQKEwQFnV56+3VVpOcuwGsOPhH5XQjw1iObgIm3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6B3Rr3+B5f/P2L9b2QSyBJ2sSgb5IV5qsg967RC00HE=;
	b=Un9nLQ0WLiMXZdokFYjSy8OWemTb+qDHdA0W5urXZnsMUSEiTdjGFlPCRfPj7Ocbr73c
	 y7TU4/1YzO3JrpLMJ3EwANd1Ovh2p9ubIU7QY8ZPnOzA5wyVPod2D4VSNsSwzRYX/TdSs
	 B5xT6nI3vEt4vE72kmhf3dBRr9JkXfT4ZlGKP07aF8aTkIDI6sqiZVqXEOrUz08h5mdOl
	 /oroPbrdUh1FzkX4lJ0gqy+PJr9G+7I+X2Ep1AALGaV4Du08MVvbUl97kS/tnjzrmA83j
	 U6iOIgxn/3/q52WEFLQj7i9mZ92KsaNgj/+0BGanYzsZWSWQ/RNdDX6l58lbAzYHp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T6ZgUZjQ;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9C1606A683
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 01:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9C1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T6ZgUZjQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6B
	3Rr3+B5f/P2L9b2QSyBJ2sSgb5IV5qsg967RC00HE=; b=T6ZgUZjQupEz+Is0+7
	kKeXnnAERUgwNnVYjXRmztjQ7jtb8v97FSbZ766OmAxb1TW36MK9gxJcHPzvW97o
	gi2WooY/vwcSfMe82WICIQH82c1cZSDldjLxEH47qqYxN777fesfV1eo32/3LK0p
	CgoLcEsA9YRdF1znqJ5vRcaIA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYJQCDdri4ysPA--.21995S2;
	Fri, 01 Jan 2027 09:58:41 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v6 00/12] md: fixes for raid1, raid10, raid5-ppl and llbitmap
Date: Fri,  1 Jan 2027 09:58:25 +0800
Message-Id: <20270101015837.38477-1-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgAnlYJQCDdri4ysPA--.21995S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr15trWfAr1UKr1rZF18Zrb_yoW3ur17p3
	98tF13Jr1qkr9avFsIy3Wxtr9Y9395J3yaywnrK34UA3y5tFyIqay0gF1DWFyjvr93Jw4j
	qr15Xay8GFyq9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UP9N-UUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+RK+bWs3CFL--AAA39

From: Li Youhong <liyouhong@kylinos.cn>

Hi,

This series fixes raid1, raid10, raid5-ppl and llbitmap bugs:

- raid1: writing "-writemostly" frees the serial resources of the rdev
  even if serialize_policy is enabled, then the normal write path
  dereferences a NULL pointer.
- llbitmap: IOs that are waiting for a bitmap page are not woken up
  when the suspend of the page times out, so those IOs, and
  mddev_suspend() which waits for them, hang forever.
- raid10: a write to the data moved by reshape must update
  reshape_position first. The update is skipped once the reshape is
  frozen or interrupted, then a crash can restart reshape from the old
  position and overwrite the write.
- raid10: discard is mapped with the new geometry and does not set
  R10BIO_Previous, so it is rejected while reshape is running. The
  reject is skipped once the reshape is frozen or interrupted, then
  discard can go to the wrong data offset.
- raid10: choose_data_offset() checks MD_RECOVERY_RESHAPE to tell the
  data moved by a reshape from the data that is not moved, and the
  flag is cleared once the reshape is frozen or interrupted, then
  IOs to the moved data go to the old data offset.
- raid10: read errors are handled with a data offset chosen by
  comparing a device sector with mddev->reshape_position, which is an
  array sector, then stale data can be written back to all copies.
- raid10: handle_reshape_read_error() calculates the address of each
  page with 'idx * PAGE_SIZE', while the address is in sector, then
  data of other blocks is written to all copies by reshape.
- raid1: write IO holds the reference of conf->nr_pending while
  waiting for a blocked rdev, then raid1d can deadlock with it.
- raid10: write IO that waits for a blocked rdev doesn't recalculate
  the layout after the wait, then the write can go to the old data
  location that is already moved away by reshape.
- raid5-ppl: PPL IO is issued with a sector relative to
  rdev->data_offset. sync_page_io() compares that sector with
  mddev->reshape_position, so a configured data-offset reshape makes
  the PPL header be read from and written to the wrong device sector.
- md: the start of a bad range underflows if the range starts before
  data_offset.

These problems were found, and the fixes were drafted, with the help
of an AI coding assistant.

This series still does not handle bios that cross reshape_progress
when reshape is frozen or interrupted. Such a bio needs to be split
so that each part is mapped using the correct layout.

v6:
- Patches 4 and 5 use READ_ONCE() for the lockless reads of
  conf->reshape_progress in raid10_handle_discard() and
  choose_data_offset().
- Dropped patches 13 and 14 from v5. I will address bad block
  accounting during reshape and the deadlock while waiting for
  reshape metadata in separate follow-ups.
v5: link: https://lore.kernel.org/linux-raid/20261230095643.801655-1-dayou5941@163.com/

v5:
- Patch 11 passes the device sector of the PPL header and of the logged
  partial parity to sync_page_io_at(), with 0 as the data offset.
- Patch 12 reads rdev->data_offset once in is_badblock().
- Patch 13 records whether a write uses rdev->new_data_offset when the
  write is submitted, and uses that record for the bad blocks when the
  write completes, instead of calculating it again from the reshape
  state.
- Patch 14 only moves conf->reshape_safe to the position that the write
  asked for, which is written when the wait ends.
v4: link: https://lore.kernel.org/linux-raid/20261229021733.3418651-1-dayou5941@163.com/

v4:
- "md/raid10: check mapped disks when waiting for blocked rdev" is
  dropped: d007d1d5e11f ("md/raid10: wait for the devices of the write
  in wait_blocked_dev()") in md-7.5 already fixes the problem for
  write IOs.
- sync_page_io_at() is split out of the raid10 patch that uses it,
  into "md: add sync_page_io_at()". The new patch doesn't change any
  behavior. The raid10 fix and the raid5-ppl fix depend on it.
- Patch 14 also releases the barrier while the reshape thread waits
  for the superblock in reshape_request(), where it can deadlock with
  raid10d in the same way.
v3: link: https://lore.kernel.org/linux-raid/20261225102000.793218-1-dayou5941@163.com/

v3:
- Patch 3 skips the reshape checkpoint when reshape_safe already
  equals reshape_progress, so a bio that still crosses
  reshape_progress does not keep writing the superblock.
- Patch 4 still rejects discard while MD_RECOVERY_RESHAPE is set, so
  discard stays rejected after end_reshape() sets reshape_progress to
  MaxSector and before finish_reshape() updates mddev->chunk_sectors.
- Patch 5 uses new_data_offset unless reshape_progress is MaxSector
  and MD_RECOVERY_RESHAPE is clear. The progress check keeps the new
  offset after the reshape is frozen. The flag check keeps the new
  offset after end_reshape(), and on a clustered array after
  check_sb_changes() sets reshape_progress to MaxSector, until the
  reshape state is fully updated.
- Patch 6 keeps the original sync_page_io() order: check
  reshape_position before reading rdev->data_offset.
- Patch 8 and 9 return from the blocked-rdev wait without taking the
  barrier again. The caller retries from the beginning.
- Patch 10 is new. It uses sync_page_io_at() for raid5-ppl IO of the
  PPL header and the logged partial parity, so that IO stays at
  rdev->data_offset when a data-offset reshape is configured.
- Patch 11 is new. It makes wait_blocked_dev() check the disks that
  the write is mapped to, and check every member disk for discard.
- Patch 12 is new. It trims a bad range that starts before data_offset.
- Patch 13 is new. It checks and updates raid10 bad blocks at the
  same data offset as the IO, so a reshape that changes the data
  offset does not record the bad block at the old location.
- Patch 14 is new. It releases the barrier while a write IO waits for
  the superblock, so that raid10d can still freeze the array and
  handle read errors.
v2: link: https://lore.kernel.org/linux-raid/20261223095654.847848-1-dayou5941@163.com/

v2:
- Patch 3 and 4 are new. They fix the other raid10 checks of
  MD_RECOVERY_RESHAPE that are wrong once the reshape is frozen or
  interrupted: updating reshape_position before a write to the moved
  data, and rejecting discard.
- Patch 5 is new, it fixes choose_data_offset() for a reshape that is
  frozen or interrupted, which is reported for patch 4 of v1.
- Patch 8 reloads conf->raid_disks on each retry of
  wait_blocked_rdev(), and rechecks the resyncing area of a clustered
  array after waiting for a blocked rdev.
- Patch 9 retries from the beginning of raid10_write_request() after
  waiting for a blocked rdev, so that the layout is calculated again
  and the resyncing area of a clustered array is checked again.
  wait_blocked_dev() returns right after the wait for writes, instead
  of checking the blocked rdevs again with the layout calculated
  before the wait.
v1: link: https://lore.kernel.org/linux-raid/20261218085425.1168894-1-dayou5941@163.com/

Li Youhong (12):
  md: fix NULL pointer dereference for -writemostly with
    serialize_policy
  md/llbitmap: wake up IOs waiting for the page if suspend timed out
  md/raid10: checkpoint reshape before write when reshape is frozen
  md/raid10: reject discard when reshape is frozen
  md/raid10: fix wrong data offset for frozen reshape
  md: add sync_page_io_at()
  md/raid10: fix wrong data offset for read error with reshape
  md/raid10: fix wrong page address for reshape read error
  md/raid1: fix deadlock between write IO and raid1d
  md/raid10: fix lost write for write IO that waits for blocked rdev
  md/raid5-ppl: fix wrong device sector for PPL IO during reshape
  md: fix underflow for bad blocks that start before data_offset

 drivers/md/md-llbitmap.c |  6 ++++
 drivers/md/md.c          | 61 +++++++++++++++++++++++++------
 drivers/md/md.h          | 22 +++++++++---
 drivers/md/raid1.c       | 13 ++++---
 drivers/md/raid10.c      | 85 +++++++++++++++++++++++++++-----------------
 drivers/md/raid5-ppl.c   | 25 +++++++------
 6 files changed, 148 insertions(+), 64 deletions(-)

