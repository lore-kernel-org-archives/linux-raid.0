Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892857;
	b=2GvGDherMIk8XiS8RhQVhB8DBxJrTXJ3EyPERdjnrUpak+PppgMmnLUI0TwkWfyPYUGL
	 evDoQWXb5fhhbdnI/Vlxnf4Vrdbt7MGAPrmreId5Y2JEtnXRWWs0lesM3Xwq763ZMXf29
	 scZQqcZf9EoQVPrwbRfu0zb5AvLeT1R2dbTAe8yXzDNRrBdxV5eyfuOlETUnfae1nfAHF
	 qwj2Y4JPyLKtlSO+PAzItuLFIj772NpGmAbhPRKjZfpBX/NEaWmj4z9CUwFO3d5nOiSLT
	 6b6LMxYNLOM3yNamkEtt9ytoxGOznamFF23igIwL1bdxENWmFtDVqinjI5ELZq7IcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U7Zvx0CE8svkPC0VgcD4QvZF5Trlaf87m3YT8XeKWtA=;
	b=b0Fy2Q+XyiIJbH7H450rf9DVeRVuJxb/lDeN+QgFSmR3W8QIuSxEVzfe7HY0RlTrUoqi
	 puNx7RmGIMwySVyQvjk8JsKkVXJJJf73Wj5rkV1bQRVN9pXjzXtq2l02DVRjqHfTIwp/f
	 KsI/VRTO/o27yWCZgkVO6z1J9UGLNj+fg8b8mWGb6Nh21h/VAgCWwsh3sX9vsSwupQNXQ
	 +0zxuU8iNOMdHbzeDfLMVAhIsFon2O8MQ5lA4PAEbOF9oG85CikQm4Dy4V/3tNxXUfG0K
	 ekxadCA+T70QVwT8y8keR4d31LArci8iyey7Mh9qWeRpZidaSaZ1xqcHWMwoGqW0Y4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egm1X3GE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79B1606A31A;
	Thu, 10 Dec 2026 08:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egm1X3GE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CA11F0092B;
	Thu, 10 Dec 2026 08:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892857;
	bh=U7Zvx0CE8svkPC0VgcD4QvZF5Trlaf87m3YT8XeKWtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=egm1X3GEzROHbX6h1k5jcLk4iIKXEjED7+I2xr6vobesMwcUmxFnXU9kBxGhI5oIH
	 jZBzUy2qk6PeDLcOkNU+Yve6xGhk0DBnJ1XhDiCSZXM4tXzmqOQaIMLS9NyW2oiNta
	 w8jpzdKYsB+CTqLXr1La9X2x79fEB/15Mk6ZxxAWow5oEiFPpu7qqtfMlPqCBhZCL+
	 zyfDsvkIRAvuYlMSoAMPJmH7bbJRry8X0A/b7e3AXHLV4Up1VJhlOSX+sQfDrjEgMH
	 BBpJlfD0/yrCb5/ZoG77K/vf1sKeWbKWlLu/RwGoah+3Zy5ElzZwVtqGfUFXLHGF4c
	 dBjp3i7QxKMAw==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: allow larger bitmap chunks on resize
Date: Thu, 10 Dec 2026 16:53:39 +0800
Message-ID: <20261210085356.413116-9-yukuai@kernel.org>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210085356.413116-1-yukuai@kernel.org>
References: <20261210085356.413116-1-yukuai@kernel.org>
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

Growing a RAID1 from 4 GiB to the maximum size of its 10 GiB members can
require increasing the llbitmap chunk size from 64 KiB to 128 KiB. The
chunk calculation already finds this geometry, but llbitmap_resize()
rejects any chunk-size change outside a reshape with -EOPNOTSUPP.

Allow a size-only resize to increase the chunk size by merging the old
entries into their new positions before committing the new geometry.
Larger chunks make a forward, in-place merge safe because no destination
overwrites an unread source. Initialize entries beyond the old coverage
as unwritten, and update both the chunk size and the shift used by I/O.

Preserve pending synchronization when merging entries. For RAID456,
conservatively require synchronization when source states differ or a
written entry also covers newly exposed space, since a size-only resize
does not generate parity for unwritten regions as a reshape does.

Keep rejecting smaller bitmap chunks, which would require expanding the
old entries rather than merging them.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 51 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index ff9cec0dd09f..3abf7d467bce 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1439,10 +1439,52 @@ static int llbitmap_create(struct mddev *mddev)
 	}
 
 	return ret;
 }
 
+static void llbitmap_resize_merge(struct llbitmap *llbitmap,
+				  unsigned long chunksize, unsigned long chunks)
+{
+	unsigned long ratio = chunksize / llbitmap->chunksize;
+	unsigned long chunk;
+	bool level_456 = raid_is_456(llbitmap->mddev);
+
+	/*
+	 * Larger chunks allow forward compaction without overwriting unread
+	 * source entries. Destinations beyond the old coverage stay unwritten.
+	 */
+	for (chunk = 0; chunk < chunks; chunk++) {
+		unsigned long first = chunk * ratio;
+		unsigned long end = min(first + ratio, llbitmap->chunks);
+		unsigned long source;
+		enum llbitmap_state state = BitUnwritten;
+
+		for (source = first; source < end; source++) {
+			enum llbitmap_state next = llbitmap_read(llbitmap, source);
+
+			/* Preserve pending resync across the geometry change. */
+			if (next == BitSyncing || next == BitNeedSyncUnwritten ||
+			    next == BitSyncingUnwritten)
+				next = BitNeedSync;
+			/*
+			 * Unlike a reshape, resizing does not initialize unwritten
+			 * parity, so mixed parity states need resynchronization.
+			 */
+			if (source == first)
+				state = next;
+			else if (state != next)
+				state = level_456 ? BitNeedSync :
+					llbitmap_rmerge_state(llbitmap, state, next);
+		}
+		/* A merged written chunk may cover new, uninitialized parity. */
+		if (level_456 && state != BitUnwritten &&
+		    (sector_t)(chunk + 1) * chunksize > llbitmap->sync_size)
+			state = BitNeedSync;
+		llbitmap_write(llbitmap, state, chunk);
+	}
+}
+
 static int llbitmap_resize(struct mddev *mddev, sector_t blocks, int chunksize)
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
 	sector_t old_blocks = llbitmap->sync_size;
 	unsigned long old_chunks = llbitmap->chunks;
@@ -1460,13 +1502,14 @@ static int llbitmap_resize(struct mddev *mddev, sector_t blocks, int chunksize)
 	llbitmap_calculate_chunks(mddev, blocks, &bitmap_chunksize, &chunks);
 
 	reshape = mddev->delta_disks || mddev->new_level != mddev->level ||
 		mddev->new_layout != mddev->layout ||
 		mddev->new_chunk_sectors != mddev->chunk_sectors;
-	if (!reshape && bitmap_chunksize != llbitmap->chunksize)
+	if (!reshape && bitmap_chunksize < llbitmap->chunksize)
 		return -EOPNOTSUPP;
-	if (blocks == old_blocks && chunks == llbitmap->chunks)
+	if (blocks == old_blocks && chunks == llbitmap->chunks &&
+	    bitmap_chunksize == llbitmap->chunksize)
 		return 0;
 
 	if (mddev->pers->quiesce) {
 		mddev->pers->quiesce(mddev, 1);
 		quiesced = true;
@@ -1482,14 +1525,18 @@ static int llbitmap_resize(struct mddev *mddev, sector_t blocks, int chunksize)
 		llbitmap->reshape_sync_size = blocks;
 		llbitmap->reshape_chunksize = bitmap_chunksize;
 		llbitmap->reshape_chunks = chunks;
 		llbitmap->chunks = max(old_chunks, chunks);
 	} else {
+		if (bitmap_chunksize > llbitmap->chunksize)
+			llbitmap_resize_merge(llbitmap, bitmap_chunksize, chunks);
 		if (blocks < old_blocks && chunks < old_chunks)
 			llbitmap_mark_range(llbitmap, chunks, old_chunks - 1,
 					    BitUnwritten);
 		mddev->bitmap_info.chunksize = bitmap_chunksize;
+		llbitmap->chunksize = bitmap_chunksize;
+		llbitmap->chunkshift = ffz(~bitmap_chunksize);
 		llbitmap->chunks = chunks;
 		llbitmap->sync_size = blocks;
 		llbitmap_refresh_reshape(llbitmap);
 		llbitmap_update_sb(llbitmap);
 	}
-- 
2.51.0
