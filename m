Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308321;
	b=YgTeCdo3sIhpccRXXdKVvhwUFRNBfm1v17ipm8oMKaAI2XELmSgjaDSFkzpNc6EhyWgS
	 Kc28wV1jw2ffXBXEqubrijjMx0hGHfKNolnLT/DxgO912+tnetBYYv2Gif7aeTjNCCel9
	 IZDdmS67OUAVTfZ/KgMSLb+rrXLL6gIT3ZchzAKF7aRqEv1KV8UQYD/vkDo4CLHWNcR3a
	 4AO3pSTwPnUsmjE28qxNyuJ/ScsXKjC/uS+MOxYpIrrYx/5e2iqc7ms0XUcGnlCDDkyuh
	 zwUcJFkIDQ8neJ6VSv4ZSRy/c/pp32nb7HF2cLMyLFrX7E0RIRJ1z7UT5rXmoJsvFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308321;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zod+o0fZzytgDhP2xXkfFACvhbJhqIYqc7SRFTqeUBo=;
	b=vPCyjSB9vL7xzrhCMtgLet1EiXxoLaKFJ+BszfT3u8a5SJyvFnz7e9fjVJKA534YyYPY
	 Ir2kKydHE+LPWncuSLqVP4/xxJveiuDiFPc7ppJUfbb2k6KWAXDc49IfYnsdzRtVSHSMT
	 qx9HVEIIixyHmnhVfUI5UvZrA3QyRLq31Gug88WR2jctwbnItMjCN8WnL/vW+Dh78306n
	 4iwNvUC08B7fc25JaeWTk2iSgR+hQKRsZQHaHqNF3l8MUWQp4kwcCJgV0VMAnGYdV+hfS
	 SfED3CBLuKrDmwP9TjHXSTMG+IKbtW2q1C8WdvI9ofJA87ekxxQq7Jm1d2Z2HZrenHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Cjs50qNK;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B982606A324
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B982606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Cjs50qNK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798308316; x=1798567516;
	bh=zod+o0fZzytgDhP2xXkfFACvhbJhqIYqc7SRFTqeUBo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Cjs50qNKSYhcNSAi9S0p4J45iNp0E6tSyiBmPTtlKSVUf0viCzZbowJ8y9kwBa10E
	 yht6aZA764VNGw4rd/zou3hA1aWUi3OPa9bdvYl2QpUPB/+vJY1GySPXmC4/1NbktS
	 kLJTf+T1RuuC5i6yRMb9dsj6qXl4ZTqIqP3q1obJFixgPXCYs7++xwTo37jt5Z7eFs
	 abqrH6oqO63vAMCUnwtVxApJgexzxCVhuDCnKo+Oc4SYn2U+0twxT2hMIF0wAyYdMf
	 SXT6b9n+2pDeqEDmr7VH6lIwUCtxH1dcXtGI6EdOaBB5E9NcPnebJSmUceYMjKUDc+
	 YeO1CLCn5AfJQ==
X-Pm-Submission-Id: 4jxVr93lglz2Sd4C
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
Subject: [PATCH v2 1/3] md/md-bitmap: raise a counter of 1 in md_bitmap_set_memory_bits()
Date: Sat, 26 Dec 2026 18:05:00 +0000
Message-ID: <20261226180502.1118456-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226180502.1118456-1-mc@raidlab.org>
References: <20261226180502.1118456-1-mc@raidlab.org>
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

