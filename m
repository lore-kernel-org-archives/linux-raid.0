Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892842;
	b=KeM8vmEAX2dQ5ovXkGyiSDDhqYASDdLhC4AJwq7IGK2VFZcOsoh9HycfbDkrnxYW9yL2
	 ZofGh+uXtgnSpLC5tnGQTnsw9ubj4bJ9+DzyZGgwGA8It6zFvfAOfE4z5xrrvABA4puuI
	 fLwc+H8COWkI1pIZQbiAsSEtTvPendaS7IkSOouT6qn8PxMUfsYPks7WKPtWJ7S58PQOU
	 a9bm0ZHuVueO7ojw2OesOaI5pmRwH2KFE/Ls3XpkdFoErDwmAkL5ugejUYBEUlZ7y9pPk
	 3Gcj/afIjf0hhCzSzIH9nGRRixH6rhmHzzKAdmXa+hBZEeIaQzQKS48tqciq8b95nFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nUIMsR5yiMKsh81BUr8fCZbC4sk1LWqgc7LuI+8CIj8=;
	b=dMPQyS3nbeg+X9UxPttjOHUniFUf3s1ZXz3mMlMzDcoXYCB2RUj+9bYp4KhibY4tqVJY
	 T1mM1aIt1dWJSBIGhKvqtE2RgdmHU7c6stGp5XtW/mIRabjjxI/imw+LXV0lVenO7wrXV
	 UCsCI7268o66CAjFDzli4phRWi6blFyeMPNwn6GHO6zQQijp9yi4CQKhNE4IiRPJu2qBe
	 pg0xy+Aw5TTaw1FSb48wT/HVCoS9OQ6bUBcsgyBNDxYybhjjNMyZrsiGYbeNfkCbCTCeG
	 mgLGjCVyYBiKsQQoFkE7ojbW0FXLW/VGdrCL/BaZmxFRV8uc7nDCdG8JKC14ymw7ghg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJP8ftXv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F72606A31D;
	Thu, 10 Dec 2026 08:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJP8ftXv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07D41F00A04;
	Thu, 10 Dec 2026 08:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892842;
	bh=nUIMsR5yiMKsh81BUr8fCZbC4sk1LWqgc7LuI+8CIj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJP8ftXvshAaEv1g2gKxW9I5tI8aGKNPiPxidqfnf99i9vhLJH+W/IUA4AI+1dohG
	 Dpbdm9965merRH20Vx0AmWipQi26rl5SL4iQVokURxT5XojoBUgi5vWfyoQuQZKat1
	 zrbQ57tJlQlFv6fFDcaYpz5LWYd1OMfvp7rcJbE3KBEF53p90Ykx2FoJVvAOygJZGN
	 1I/TWO1kJO1mTEdPUuAPLD3vJvPJRxkth9NGzvS6wgu6rPgcI2z7oXTZWaezIiuHjb
	 pTVI9RW14Cnl7hZIxDh9mMXeO8iyXRwLtRsr51S9gjn50kCGwCReSqzMwFbtZiQ003
	 DUoVi6ywR03AA==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: clear CleanUnwritten before skipping recovery
Date: Thu, 10 Dec 2026 16:53:32 +0800
Message-ID: <20261210085356.413116-2-yukuai@kernel.org>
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

llbitmap_skip_sync_blocks() can skip CleanUnwritten ranges before
llbitmap_start_sync() is called. The latter currently clears initialized
unwritten state at the start of non-lazy recovery, so an array consisting
entirely of such ranges never runs that transition. Disk replacement then
completes with CleanUnwritten bits still describing parity initialized
with the previous member.

Move the existing ClearUnwritten transition to the skip hook at offset
zero, before reading the bitmap state. Keep the lazy-recovery exception
so proactive parity initialization retains its existing behavior.

Fixes: 4403023e2aa7 ("md/md-llbitmap: add CleanUnwritten state for RAID-5 proactive parity building")
Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 1c9fcc746ec6..212f266d4f60 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -1750,10 +1750,15 @@ static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 	struct llbitmap *llbitmap = mddev->bitmap;
 	unsigned long p = offset >> llbitmap->chunkshift;
 	int blocks = llbitmap->chunksize - (offset & (llbitmap->chunksize - 1));
 	enum llbitmap_state c;
 
+	if (offset == 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery) &&
+	    !test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery))
+		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
+				       BitmapActionClearUnwritten);
+
 	if (p >= llbitmap->chunks)
 		return 0;
 	c = llbitmap_read(llbitmap, p);
 
 	/*
@@ -1766,11 +1771,11 @@ static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 
 	/* always skip unwritten blocks */
 	if (c == BitUnwritten)
 		return blocks;
 
-	/* Skip CleanUnwritten - no user data, will be reset after recovery */
+	/* Skip CleanUnwritten after recovery converted them back to Unwritten. */
 	if (c == BitCleanUnwritten)
 		return blocks;
 
 	/* For degraded array, don't skip */
 	if (mddev->degraded)
@@ -1790,20 +1795,10 @@ static bool llbitmap_start_sync(struct mddev *mddev, sector_t offset,
 {
 	struct llbitmap *llbitmap = mddev->bitmap;
 	unsigned long p = offset >> llbitmap->chunkshift;
 	enum llbitmap_state state;
 
-	/*
-	 * Before recovery starts, convert CleanUnwritten to Unwritten.
-	 * This ensures the new disk won't have stale parity data.
-	 */
-	if (offset == 0 && test_bit(MD_RECOVERY_RECOVER, &mddev->recovery) &&
-	    !test_bit(MD_RECOVERY_LAZY_RECOVER, &mddev->recovery))
-		llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
-				       BitmapActionClearUnwritten);
-
-
 	/*
 	 * Handle one bit at a time, this is much simpler. And it doesn't matter
 	 * if md_do_sync() loop more times.
 	 */
 	*blocks = llbitmap->chunksize - (offset & (llbitmap->chunksize - 1));
-- 
2.51.0
