Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206503;
	b=RJg10vC0vHTtJk0tJmre7rx2cLVIrynfFjGGAnc+6yKvx9gpGUIKelXzdyNJRhKc+anD
	 it9vmto8UDzpecKk7s44jN8W1w1tm1DZWkM1th/qdDhorBOBUZHJQNZrLWOjCwRXQm0PT
	 ByigjdLAG7uGvzUl9WYaCeHGx5l39tSK+SuJ2aXZxZFuqRedeUfqebRwXLng53G2KOjFf
	 d+UOO+mEdtgDrW78BxPCkV0HOBLkJ30Bp8Pgp8/tuL2ob56FZ5557ZrZJcldwxfC0O53d
	 JWafY4DvB7uITfKoeOm6uizAMHWmpEvrlX18Ac55mmBzm/hK1AEBkkMWn3rpGGw+pUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206503;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zod+o0fZzytgDhP2xXkfFACvhbJhqIYqc7SRFTqeUBo=;
	b=ds/8N5th/3ISb7TmjoaWBr4CabM+VpXvOlGqrNWcEn4BbekOpuCRkKL4g64cKJ27aHnK
	 11sP1BVYHma2DP4rJHRcQp5/Lp7xPqgPpsHnXqayzvN+XY4+uNicjCsg6L2mvT40wj8ZL
	 kJ6W3gPON5gdupEsHiPihZDvAc2Wb2PJIfrL1lzH5efu75Ex+p4xAGxPcdtt+trAgm63r
	 D05luWzmbOxtrjE3LDBxFHzcsdVnVEwR7DhA6FwVVEWg4r+eFIz9Ii7LYPEeu2qrvDvGG
	 U6vNhq6iNeO6t4rnG2o9o2IarlZsxvxK5L82J6KMYV/W/ChNSj4lPMnQl9IaPwuz09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ZvS52HZj;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC266606A320
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 13:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC266606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ZvS52HZj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798206501; x=1798465701;
	bh=zod+o0fZzytgDhP2xXkfFACvhbJhqIYqc7SRFTqeUBo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ZvS52HZjO94A/YIHqO61RHdMessPGwCnad3KP19jUMEcIg94kwZfKFafYiNv+3xpp
	 wYTyT2JcjEnNf2M+LlFtwke+90Q5Vd1a2dVqNjf0bNPiENojaNEV3RgtRrhBb/sfYf
	 PgmSsbUvLHOWquXEpyngpCP1M6jVYkqvkr2DZlsML0s8KAbNpHFW817FfHiRpBFZIZ
	 wdeh1FPgW3ZdZBdDXTWgy7H+jcfwQwCyaJVRLxXQ85P2orXL2aBGXEGN6aUJkNOjZu
	 E3DIPujHGY5hnne1AxnYXG7iWFO9i7GDGwqK9zRVyOp1/Hpe7MU7GgfPBZ/CVpog8r
	 jl2Qa77vRv0SA==
X-Pm-Submission-Id: 4jwnBB40rhz1DFns
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Goldwyn Rodrigues <rgoldwyn@suse.com>,
	NeilBrown <neil@brown.name>,
	Mykola Marzhan <mykola@meshstor.io>,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	Nigel Croxon <ncroxon@redhat.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH 1/3] md/md-bitmap: raise a counter of 1 in md_bitmap_set_memory_bits()
Date: Fri, 25 Dec 2026 13:48:09 +0000
Message-ID: <20261225134811.333219-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225134811.333219-1-mc@raidlab.org>
References: <20261225134811.333219-1-mc@raidlab.org>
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

A bitmap counter is 2 plus the number of writes in flight.
bitmap_start_write() raises a counter of 0 or 1 to 2 before it adds one.
It doesn't do this if NEEDED or RESYNC is set, because the counter is
expected to be at least 2 then.

But md_bitmap_set_memory_bits() also sets NEEDED on a counter of 1,
which is a chunk that was written a few seconds before. The next write
is then counted one too low. After the resync, two runs of
bitmap_daemon_work() take the counter to 0 and clear the bit, even if
the write is still in flight. The end of this write can then make the
counter wrap, and the next write to the chunk waits in
bitmap_start_write() forever.

This can happen after a write to md/bitmap_set_bits.

Raise 1 to 2 here as well.

Fixes: 11dd35daaab8 ("Copy set bits from another slot")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 drivers/md/md-bitmap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..4eb56bf7ef85 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -1938,8 +1938,10 @@ static void bitmap_sync_with_cluster(struct mddev *mddev,
 static void md_bitmap_set_memory_bits(struct bitmap *bitmap, sector_t offset, int needed)
 {
 	/* For each chunk covered by any of these sectors, set the
-	 * counter to 2 and possibly set resync_needed.  They should all
-	 * be 0 at this point
+	 * counter to 2 and possibly set resync_needed. It can be 1 if
+	 * the chunk was written shortly before. It must not stay 1 with
+	 * NEEDED set: bitmap_start_write() raises only a plain 0 or 1 to
+	 * 2, and the count of writes would be one short.
 	 */
 
 	sector_t secs;
@@ -1955,6 +1957,8 @@ static void md_bitmap_set_memory_bits(struct bitmap *bitmap, sector_t offset, in
 		md_bitmap_count_page(&bitmap->counts, offset, 1);
 		md_bitmap_set_pending(&bitmap->counts, offset);
 		bitmap->allclean = 0;
+	} else if (*bmc == 1) {
+		*bmc = 2;
 	}
 	if (needed)
 		*bmc |= NEEDED_MASK;
-- 
2.53.0

