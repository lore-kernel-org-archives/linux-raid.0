Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584101;
	b=YSlsn5TOoC/u+/yqFBDDmMgJTgNBbvUKVpoCJ8tgp0B1xfWkZNgvhJDHQOPpmFp1Q/si
	 MrYoikwLyqjTSufBBQ5yEdC9WgseVesPKn/gbXBs02B79Z0FVKwUYls6uFIVqdDcBRufG
	 QgZL08MZ5I3+r6yovJIlumrISHneS2ZMqglPgb2q4tsU0sX4EvLrby28oOf/a5Q3aBzFJ
	 DTJrLEiY3T2D6Mm4MaEPKcTZyQS3PlgtBhZEIKcIGBZ3R/UaH2JtjlPtJDmnH9fLIf580
	 fbBL4YFjLikFnUGWBjOJoIsROC+HSPJd6iZVdk3V4qGGMIvw2a8075hBGWoUDina1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lX80FmT+7K/G1WTgzgplkY4xesLgRJpCSvB87uZ1SJQ=;
	b=QgIivZgYNJ92dTYQFg4PvIkUEgcqsUPPIv4lOYEt9NSWv8L6L5tr1unVy/QA6OoXdIkp
	 mQIWfzCb8AmsnxJnXY15UkhwT9S0Xpjc0etvysxTQschUKaDGIeoB+/YnXJEkXx1bFyeG
	 6DI/edoP0eap1Yw4thxiinW3Kf8mkYbFewdbs4siKOoAfTkX78R/udMMb9ka5N2A0yzbX
	 /c4TIELcz+5eNwP/taaNNhcVz/BllCenyTUmKExlWETdVWbbth3eoVjv0Kto4Z8IzFfhS
	 B/oBv1xV5zmHuTrJ5P6+D2jQF7Of0+DXVB4z40ZDW+ShdfZSQUQ3Bh5y6LHDmVrQGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=amkek86G;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB18606A32D
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 08:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=amkek86G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lX
	80FmT+7K/G1WTgzgplkY4xesLgRJpCSvB87uZ1SJQ=; b=amkek86GaNkUXpKE1j
	5gpoG9uXEFLPS/YZ8JrR+jyes7hFgrAu9WYeSNungLtR7BPY8V5CfcaR8/zQame+
	XrSZmLEX3DpCTiZ4LWLLuoOAw0eZ1XYwSfKs8mnpCnHgYjBcsZO0bYBA2ZhLcj/7
	k6M08HGE3Esji8jTiXERcrs74=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCX6G_E9CRrX3Q_Mg--.22941S2;
	Fri, 18 Dec 2026 16:54:29 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	xiao@kernel.org,
	linux-raid@vger.kernel.org,
	--cc=linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH 0/6] md: fixes for raid1, raid10 and llbitmap
Date: Fri, 18 Dec 2026 16:54:19 +0800
Message-Id: <20261218085425.1168894-1-dayou5941@163.com>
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
X-CM-TRANSID:PygvCgCX6G_E9CRrX3Q_Mg--.22941S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrykCryrGw15Xr4ktr1kXwb_yoW8Zr48p3
	ySqr9xZF1DCryfuwsxAa4UtF1Yg3yxAayayrnIy34rZw4Y9FWxtFW8WayDWFyqkryftF15
	Xr4UW3yDGF1DtFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWxRgUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3gVSAWsk9MXxlwAA3Q

From: Li Youhong <liyouhong@kylinos.cn>

Hi,

This series fixes six bugs in raid1, raid10 and llbitmap:

- raid1: writing "-writemostly" frees the serial resources of the rdev
  even if serialize_policy is enabled, then the normal write path
  dereferences a NULL pointer.
- llbitmap: IOs that are waiting for a bitmap page are not woken up
  when the suspend of the page times out, so those IOs, and
  mddev_suspend() which waits for them, hang forever.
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

---
Li Youhong (6):
      md: fix NULL pointer dereference for -writemostly with serialize_policy
      md/llbitmap: wake up IOs waiting for the page if suspend timed out
      md/raid10: fix wrong data offset for read error with reshape
      md/raid10: fix wrong page address for reshape read error
      md/raid1: fix deadlock between write IO and raid1d
      md/raid10: fix lost write for write IO that waits for blocked rdev

 drivers/md/md-llbitmap.c |  6 ++++
 drivers/md/md.c          | 61 +++++++++++++++++++++++++++-------
 drivers/md/md.h          |  3 ++
 drivers/md/raid1.c       | 12 +++++--
 drivers/md/raid10.c      | 86 ++++++++++++++++++++++++++++++++----------------
 5 files changed, 127 insertions(+), 41 deletions(-)

-- 
2.25.1

