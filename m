Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892840;
	b=FRr2lRBB6XATAXpKM5zu1t3tbL5k8h411FQWg6cwRBNs7Xss1c2zlp6R4XfgQ1WiAc/I
	 TqLpeY+0acI6yMu3mcB21KMQC1hEVKK26qnaS9B8gSCZywQdyrYtWc/ydYcakTbfUjsF2
	 WhfaorPTfMxN6fAuvtiISToC4N+bxY/Rvpjkq/tEIBdvSN4S7TzteoTvZqKDG7AWiuf8X
	 wv8OruW5dqSWQjKzkPwDMLKdh0l+2bao7xtFmTJ6jcEip8IfgRlN2YT01ih+IPJeNXUg5
	 DZzOUv2yTAGPhvSrW7RS3zAWkxGHtaO+3j2MztpdrSqX5L8rNsbxUmhsqquL4lYeCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d0+HDK71LwstbhkhAGL7Ff+A09Qu2ZdP7vglZ+KYXuY=;
	b=fXG1V9I1ziCkZjSsLlV5RVDbxKA38A2VqqQtmYRv1Nn+Zq/+vxIyEy74OYQxPRuc9EvO
	 yeu+2YvPmqTObia3Km6BosZgW0BwRYym3n21HXivlzEbjTOQKlpiWJQlxJ25eKihFOoST
	 BL2MaFyJ9ku/AgCSivLuDQgp/BONGV9Ager6yBYtinqYEr0QdXhzfRc/aKs9Nk0/5t4+U
	 k5Rx30LDjtaVAfW/UnX1kTRrM/rQNmG0/1cF51mC3AtkTcxzz1GS16QqnOzsE8SuaMRrP
	 ENb+EY+pQFqYwI3/LaGZX7629tAOK3Vd7YBo2B9TWHfrglY5bDDIem3MqsL3jJ0LeZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUSIqhqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCCA606A32F;
	Thu, 10 Dec 2026 08:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUSIqhqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFA21F00A06;
	Thu, 10 Dec 2026 08:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892840;
	bh=d0+HDK71LwstbhkhAGL7Ff+A09Qu2ZdP7vglZ+KYXuY=;
	h=From:To:Cc:Subject:Date;
	b=GUSIqhqkO0zox76N+G3Ee2Y8uwvklw1BTWAPK9XizX9xm1+jkEqRXLdJW5amLgcc8
	 j2xTu7DVjmCcsMjo5tW4SiW1KR5FLBeJ3AcmznFahF4GBZEpILedToSY/Nu4W66cDm
	 zGDUnuKIlkkeTvCe4XXMj2QbO8UhtzJ3YA8j4UzHnqfbNW1IltEZoOs58F2WLdktyw
	 2skaVvJMxDu7X9INA4ibkCBuMd+fSc2QPugeEHni+60TvXQ64q2iGNS32mQPIvuYpP
	 Mhca4IwDJKbMUw1edMK4G73uML5r1b16yhtn/9GxWFwqxqFHvq6VQOfAmYpny5+GjX
	 eXv2OzQTHe2+w==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: improve llbitmap synchronization and add core discard handling
Date: Thu, 10 Dec 2026 16:53:31 +0800
Message-ID: <20261210085356.413116-1-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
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

MD discard handling currently lives in each personality, and llbitmap
still has synchronization gaps around recovery, reshape, and resync.
This series moves discard and write-zeroes submission into the MD core,
hardens llbitmap state tracking, and adds runtime conversion from the
legacy bitmap to llbitmap.

Features and improvements:

- Consolidate discard and write-zeroes handling in the MD core.
  Patches 7 and 15-19 add ->map_sector(), active-rdev iteration, range
  accounting, and cached discard/write-zeroes capability flags.
  Patches 20-23 switch RAID1, near-layout RAID10, and RAID5/6 to the
  common path and require unlimited write-zeroes-unmap support for
  RAID5/6.

- Add online conversion to the lockless bitmap in patch 24. Persistent
  v1 arrays with no bitmap or the internal legacy bitmap can convert to
  llbitmap at runtime, with crash-safe marker handling and restoration
  of the legacy bitmap on failure.

- Fix llbitmap synchronization and recovery gaps in patches 1-6. This
  includes CleanUnwritten cleanup before skipping, resync instead of
  lazy recovery, RAID10 offset mapping, single-disk RAID1 load
  handling, and rerunning sync after close_sync races.

- Improve reshape and resize behavior in patches 8-10. Size-only resize
  can grow bitmap chunks, RAID5 can skip unwritten reshape ranges, and
  RAID456 unwritten synchronization gains a selectable resync_mode.

- Keep llbitmap unwritten accounting precise in patches 11-13. Dirty
  infection becomes opt-in and sequential-only, mdstat finish time
  reports only real remaining sync work, and check is restricted to
  valid llbitmap states.

- Make RAID5 discard correct without write zeroes in patch 14. Discard
  completion reports success, unsupported, and failed results explicitly,
  and bitmap state is updated conservatively for llbitmap arrays.

Yu Kuai (24):
  md/md-llbitmap: clear CleanUnwritten before skipping recovery
  md: use resync for llbitmap data synchronization
  md/md-llbitmap: map RAID10 recovery offsets before skipping
  md/raid1: limit no-write-target skips to one llbitmap range
  md/md-llbitmap: skip load state walk for single-disk RAID1
  md/md-llbitmap: rerun sync if writes race close_sync
  md: add array-to-rdev sector mapping callback
  md/md-llbitmap: allow larger bitmap chunks on resize
  md/raid5: skip llbitmap unwritten reshape ranges
  md/md-llbitmap: add resync_mode for RAID456 unwritten sync
  md/md-llbitmap: make dirty infection opt-in and sequential-only
  md/md-llbitmap: report real mdstat finish time
  md: restrict check action for llbitmap arrays
  md/raid5: handle llbitmap discard without write zeroes
  md: add rdev_for_each_active() helper
  md: add md_account_bio_range() helper
  md: cache write zeroes support
  md: cache arrays without discard support
  md: handle discard requests in the core
  md/raid1: use core discard handling
  md/raid10: use core discard handling for near layouts
  md/raid5: use core discard handling for RAID5 and RAID6
  md: require unlimited write zeroes unmap support
  md/md-llbitmap: support online conversion to llbitmap

 drivers/md/md-bitmap.c         |   9 +-
 drivers/md/md-bitmap.h         |  32 +-
 drivers/md/md-cluster.c        |  27 +-
 drivers/md/md-llbitmap.c       | 612 ++++++++++++++++++++++++++-------
 drivers/md/md.c                | 490 +++++++++++++++++++++-----
 drivers/md/md.h                |  29 +-
 drivers/md/raid1.c             |  36 +-
 drivers/md/raid10.c            |  61 +++-
 drivers/md/raid5.c             |  99 ++++--
 include/uapi/linux/raid/md_p.h |   2 +
 10 files changed, 1127 insertions(+), 270 deletions(-)

-- 
2.51.0
