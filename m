Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161947;
	b=p6QZgPqSab0/vFuk0lg5KOuDYoNKZBiU1Ne9JdCElkxsIGKw9KjAnQQOgAt3ED01O6ps
	 JBBeizBGCp65vwPDqAPZMUQ8uo5pdbV4n7ZjhjhsU5vomC83qWz0uPToMwJHnO1fCTCo4
	 KjcsfYNoXbqti/b36vJHIsOisMztf5ROJ9rZ/wA43Hr8rLjYa0v/WaMrt17t4AG/98PBw
	 MMWvP95PH0Fu60OdaRSPjCXYYu7iZd1OWt1wk7fTOgM5tVXHchz7rvfIJQX7ccc8YZATD
	 vrtgFEX5AGAht/BPp4gfbimfRX4ZtO7nseYl4Dp4YTBAHqu+8KVkXb8EG3YgZ1/KmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161947;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BlUe7q9eTTIcwEJX18h2Tzq2b0jeYo4I5lzBl1+8qX0=;
	b=QfksUVr19xudfUGvIVLDkoJYEErGLHF1HKRoA4/Jo5YT8TEP66MXVIEZpa9bAP2Hpfrk
	 wEYQLPz6ZUpV23FFkHNZdncul+FHvWLesP4nVJoWixKOQDQ1FFoo20EGgjlk+DbVF2i/+
	 qp5kNhnKs8nbue7W/XI+/glhbCQvM5kSSyB6ftUcfDX8v7dI737d9+gShOgyNzJjDvOTn
	 xsgL5iCFtiVV9i+eF0BrMAEVGaVREAmAfnxqUNSP5+fJ+/8Qg67jlPU4EjOGacWHGgwgV
	 wbFQx72HC7TMED0j1dmjKiN1eZRIHlyiB0g8uRIepi2NVMepRMLzNyiWGhOerE5bcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=tMdj83sW;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E266606A337;
	Fri, 25 Dec 2026 01:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E266606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=tMdj83sW
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 7369DC935B; Fri, 25 Dec 2026 10:25:46 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161946;
	bh=J/surlTVFoWQjauxCG8pUVrinthFti4hLvRJIJTjj8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tMdj83sWMzKUAI3sqIWszXucg+lPNqAJsecllJh9fixdW9Xup63BYyvAs08wDbSBY
	 ENzAY9BJqNc2nSk4Fk270i0S7nA2uhOxeHfMuRRE7K7eXcmKeFmNd8Gz5/mNkUGXGn
	 7cwIQJm5cKCGSa+CmMZwTGP5zmFdxUhwlxhbWvy4stcMjzKJ0iezmdWJoDbfK5V/zD
	 y7s4jxLNi5AQB9OjaLkqVTA/V/BEamyRu5mZcKtJMPXHhbeOKHt9jxgXOhhG7w0fZc
	 3UkKMNqu/Ny3SNhhAk36m8TnILsnqkP0eO92Tndh70f+0FDe5XBklS3nkxUe5WVhA/
	 ZDIwzS2r3DpLw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Amy Chiang <amychiang@qnap.com>,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 2/3] md/raid5: update the superblock when readpos meets writepos
Message-ID: <20261225-md-raid5-reshape-2@snowrabbit.org>
Date: Fri, 25 Dec 2026 10:24:09 +0900
In-Reply-To: <20261225-md-raid5-reshape-0@snowrabbit.org>
References: <20261225-md-raid5-reshape-0@snowrabbit.org>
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

When a reshape is about to write past what the superblocks record,
reshape_request() updates them first, unless it finds that the area it
writes to still has to be read, where only a backup made by user space
can help.  It takes readpos == writepos for the second case.  But
writepos is where the write ends and readpos is where the reads that are
still to come begin, so nothing overlaps and an update is all that is
needed.

Growing a RAID5 from 3 to 4 devices hits this at the fifth of the new
stripes after the start.  The backup of mdadm does not reach that far,
and the stripe is written without an update, so if the machine stops there
one chunk of the array is lost and nothing is reported.  This was seen
with metadata 1.0 and with --backup-file, where the data offset stays
the same.  A change of the chunk size from 64K to 128K that moves the
data offset by exactly 256K has the two equal all the time.

Update the superblocks in this case as well.

Fixes: c8f517c444e4 ("md/raid5 revise rules for when to update metadata during reshape")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid5.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index b2c02e8..cb18a63 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6574,7 +6574,7 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 	 * update the metadata to advance 'safepos' to match 'readpos' so that
 	 * we can be safe in the event of a crash.
 	 * So we insist on updating metadata if safepos is behind writepos and
-	 * readpos is beyond writepos.
+	 * readpos is not.
 	 * In any case, update the metadata every 10 seconds.
 	 * Maybe that number should be configurable, but I'm not sure it is
 	 * worth it.... maybe it could be a multiple of safemode_delay???
@@ -6586,8 +6586,8 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr, int *sk
 		writepos += conf->min_offset_diff;
 
 	if ((mddev->reshape_backwards
-	     ? (safepos > writepos && readpos < writepos)
-	     : (safepos < writepos && readpos > writepos)) ||
+	     ? (safepos > writepos && readpos <= writepos)
+	     : (safepos < writepos && readpos >= writepos)) ||
 	    time_after(jiffies, conf->reshape_checkpoint + 10*HZ)) {
 		/* Cannot proceed until we've updated the superblock... */
 		wait_event(conf->wait_for_reshape,
-- 
2.54.0 (Apple Git-157)
