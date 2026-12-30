Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624634;
	b=WxouLoVaaTeIQXa/lfFKAyI2jlRph+vy7YGQDB1jJijifjoku2sp5CwrRsJXm+fJ8UE2
	 w9Zgi+D57t5CKHIVHRxyNMmoN6+YK7DZdz2iZGvuO3OBVGTfsU11C9ZVP11R5fUF/QAKD
	 hB4P7jp+nNAkUNwiGpKU5/l1eDfFV70hEuiqEks+qwJma0wqEyDMvh69v4IMEvC9cqjDU
	 exFIJEB0JiTvNIb0Vase6JbygXaHEDSGbOB5EIhix3pMDs1WgBQtaYYRpcFXiscv60Gn1
	 x0aw9ox3bk0tQxog0LF6RLPkb9XT1cG0cFRDFlx94ieqze3r4dwXt0pUzw3u7IyTyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yGHP3abCysmyRBNNy1w/4hHpE4M3E73v3420+k5Q9Lg=;
	b=AAEj72ExmN9fO6Hkd3ePuh89oZmLmZP7OgsKgdLdTQCm1R8UOv1T3V8gKqqyMNwnsH5g
	 PDmPOFkvrmmYijm39JBZfQg4sUCq8laPj05hY2Dp4KUJgDgWmdrVbaRL9EQCBskbrV0QF
	 tzF2cPr1I/KEHjpVqnrmYbrBc8Wa2yEafBquSq6xhfS8VoPBBLl9wRMXxL3oxRZ0QjUo8
	 JPOsTgjVIypuuZiFRZSAkxOwuPAfOKEPw9/VTXUs5to3v0tlcgM7V9VKKewbieqrf3Ozg
	 3OM456KKSdJ8ma9MOZPgwTqS/CLPGtygTI5pRBDx0f5wel/Bm6G0jJHxjFDXXDmhbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WK5lrqCq;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260F0606A31F
	for <linux-raid@vger.kernel.org>; Wed, 30 Dec 2026 09:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WK5lrqCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yG
	HP3abCysmyRBNNy1w/4hHpE4M3E73v3420+k5Q9Lg=; b=WK5lrqCqIPevjbJrFr
	eoKRoxQDFAsNzH4TMRMhekqZLfzst76WSo51fEq0V3C+21yGV7nx3KYX7XgmP55m
	Ojcdj61w2S+E5pufzN6Otv41bTN2GlDtgx15/wFr20asY9JV7b+WqjDChaZS12UY
	6r4C6B8Wd5Tl5+BCOT5nGrmGg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9Vd1TRrjJNfSA--.47830S2;
	Wed, 30 Dec 2026 17:56:46 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v5 00/14] md: fixes for raid1, raid10, raid5-ppl and llbitmap
Date: Wed, 30 Dec 2026 17:56:29 +0800
Message-Id: <20261230095643.801655-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wD3H9Vd1TRrjJNfSA--.47830S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr15trWfAr1UKr1rZF18Zrb_yoW3tw18p3
	90qF15Xr1qkr9avFsFv3Wxtr9Y9397J3yay3srK34UZ3y5tFyIqay8XF1DWFyjvrn3Jw4j
	qr15uayxGFyq9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UPpnLUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+R90I2s01V9-PAAA3n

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
- raid10: bad block checks and updates always use rdev->data_offset,
  while a reshape that changes the data offset can already have moved
  the data to rdev->new_data_offset. The bad block is then recorded
  or cleared at the old location.
- raid10: a write IO waits for the superblock while it holds the
  reference of conf->nr_pending, then raid10d can deadlock with it
  while it handles a read error.

These problems were found, and the fixes were drafted, with the help
of an AI coding assistant.

One related problem is not addressed by this series:

- A bio that crosses reshape_progress must be split, otherwise it is
  mapped with one layout. Such a bio waits for reshape to pass it
  while reshape is running, but is not split if reshape is frozen or
  interrupted, then part of the bio goes to the wrong location.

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

Li Youhong (14):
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
  md/raid10: use the data IO offset for bad block accounting
  md/raid10: release the barrier while waiting for reshape metadata

 drivers/md/md-llbitmap.c |   6 ++
 drivers/md/md.c          |  61 ++++++++++---
 drivers/md/md.h          |  41 +++++++--
 drivers/md/raid1.c       |  13 ++-
 drivers/md/raid10.c      | 188 ++++++++++++++++++++++++++++-----------
 drivers/md/raid10.h      |   4 +
 drivers/md/raid5-ppl.c   |  25 +++---
 7 files changed, 249 insertions(+), 89 deletions(-)

