Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019843;
	b=k8rG9+GeALNdSr1ddsqiiIrp9s5CluxTmUBSZ2S3CFewhRcPLEegizPT0yCmCns3YMVF
	 uHWvvBxBB4jS/vkNpMMrhaQ9uuHVSanBra+XSYbj8IwEXe+qQZL4zsocKpBv7F1MVATOe
	 yutCR0dBZY6TvbSN41NjosU+0H0rtNO14ZXYdIW2mpd5/B0BIq2K3gV+gnWfz/rDzPQpY
	 97lUIiDGJAQjtJKsVZzJ+dUr9wkcDak/hskRSDEQoILIxdtxjclzAb/eo+bF0EY2E93Oz
	 70fw01f1JChBQOCXvLgv75wm2YW9G/1T3lM1dLGDOKWfiE7/T4SunAOQv1KN3vWqlEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UlH2HrraWugKrN2btYqnmzNux0+s181Xae6gIQHZYlg=;
	b=U2Z7Kbsfmop124tRwE0pqXaFVAzh9o6v1+wrhQDa0q/1ypyVJZ2pBivdaGvWSfgC+n6v
	 /F6Qa86MvALrW43su29h1mYqkt31zueU8I8si/IWIQsTYyx3dzzcKqYQXEPQcfuIa1trB
	 qOVw5JOeV+EVp7WjzwDgBZPkJpWAZlTq0ccPpoykMfF6UErGJzzI/fS1Kzc6GAer6eljc
	 KAsA4MPasPdl2djwGUqSnka4hbKgt9Qh943kBJWHdftgaiWZ/EVnGMpLltfZJr1V2F+Le
	 QKOM2MClyD0W6uDXxoWBC068gZRmtdqMyg/SJEsrnakKmRTz1b5yMPU1ned1Pmc4WEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EJay9Xbs;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80652606A338
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 09:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80652606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EJay9Xbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ul
	H2HrraWugKrN2btYqnmzNux0+s181Xae6gIQHZYlg=; b=EJay9XbscSeNdZwBwg
	ubbgj1Bj3idkqlGUds+gjI+iLa5T35o9Nlrj4GK0J3Ag4b4gW8m93bZBGpi10WFo
	Bg+KkFOuzs2kwhmr59IMQGKfbL7R3jXYyp0O8yFzz407UPUxIaYnmT+YiJKw/Ffx
	KKuiKAuE6WuUeSAOUWjj+nWBM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXMzpmitrfaD0QQ--.15788S2;
	Wed, 23 Dec 2026 17:56:58 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v2 0/9] md: fixes for raid1, raid10 and llbitmap
Date: Wed, 23 Dec 2026 17:56:45 +0800
Message-Id: <20261223095654.847848-1-dayou5941@163.com>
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
X-CM-TRANSID:_____wCXXMzpmitrfaD0QQ--.15788S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4DAFW5urW7ZF1xtr4ruFg_yoWrGryUp3
	90qr13JFWqkr9avanxA3Wxtr9093yxJayayrnrK34UAw45tFWIqFy8GFyUuryqkr93Ja1j
	qr45W3yDCFyktaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UPpnLUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC+QuGNWsrmusBIQAA3Q

From: Li Youhong <liyouhong@kylinos.cn>

Hi,

This series fixes nine bugs in raid1, raid10 and llbitmap:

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

These problems were found, and the fixes were drafted, with the help
of an AI coding assistant.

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

---
Li Youhong (9):
      md: fix NULL pointer dereference for -writemostly with serialize_policy
      md/llbitmap: wake up IOs waiting for the page if suspend timed out
      md/raid10: checkpoint reshape before write when reshape is frozen
      md/raid10: reject discard when reshape is frozen
      md/raid10: fix wrong data offset for frozen reshape
      md/raid10: fix wrong data offset for read error with reshape
      md/raid10: fix wrong page address for reshape read error
      md/raid1: fix deadlock between write IO and raid1d
      md/raid10: fix lost write for write IO that waits for blocked rdev

 drivers/md/md-llbitmap.c |   6 ++
 drivers/md/md.c          |  61 ++++++++++++++----
 drivers/md/md.h          |   3 +
 drivers/md/raid1.c       |  36 +++++++++--
 drivers/md/raid10.c      | 131 +++++++++++++++++++++++++++++----------
 5 files changed, 188 insertions(+), 49 deletions(-)

