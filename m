Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892853;
	b=XuCtesBfLppI+BufE0UO32QxYm3by0esQYOIfzC+H3PHdHnBtZjAfn8QJz7aILJGF1yz
	 yoLHznIiZD7OsxNC4gjHTStG6U34GruLJfV8eThVX1lCiEssel4e9n1eocnMVQ/bFQIzr
	 JYM511wgmto6cSfRjjkyhlgQobr2rJ4DOq0+/Qum4JuWom/Ni710nF2lXI9cVKvg0m/kg
	 UwX9tUCgiC7mjNnXy8xMOTe20PS+ixuf585UiNMRZ94j4B/ID1nK/p8rgZGq8/Au59ZqX
	 5/NGxpF+zJULJ+WVZ42xnxKGoI5kQy6mYsu2E22ma+uAybWFUpDhaKVATiYvg+nZ39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n7S/oKv1nR4D4i+2kejsxe7vEY0sZvw0O5IyNW00FT0=;
	b=NKzl56ljyef731+F9iQ19BU40bKNfOYQRmqRYA/OEg5WlqfzF/Rn+jTdMZuORuV2sS9F
	 7ObHt/h7dPgW40Di50n+1OYcSSSVaqpO0CeaOuadlhKA+32JuQOp/pMt4qm6NB+dXY7c6
	 HsCPuRhOUuX+FD6a588sO/K1guly/U5sTIlMZ/QTJG0Iy7pB3vuFZQstbIS5ElGDPvEJc
	 PVRx+8qSu0sWopPv4RA4CXrOPFnvF6SJ7bII6TP0iG1viBmo7esOg59jpVSzgMmU6OhgW
	 IRBf8PIEphFAtcj8UxR0ZOqlDn8iBpxDx/qdhODmJlcqyVSPA+8D/txIN7yjdqiLFKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSnv0M0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CA5606A697;
	Thu, 10 Dec 2026 08:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSnv0M0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C701F00A20;
	Thu, 10 Dec 2026 08:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892852;
	bh=n7S/oKv1nR4D4i+2kejsxe7vEY0sZvw0O5IyNW00FT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CSnv0M0iivTBjR3rOtPQ1QKMi0ITLbuZ/5G7g+ujgqOiNDoKFxWWsT5zmJ59iacoZ
	 solDIaOxP2MbTLlI2gnCqubSoXnyH7UwlZvTWHgLJsq0C3Anz3Qa8qnak8kJXIbfPJ
	 6/cRxytN7Rl2cJesT7HhxVHHAUQDicvMDEQJGf6o22eQ9GEGUsASCmlrkrh42A0g2X
	 hEeNeBfrjyU1JrpqNvhyvBmEbzpDM6gv5q2qpjI87WxiWN1DGufPRlUsRS2wSOjto0
	 +G+PU/uECanwBsujrTu6E2SckK/ePlvqHh7XMzHXJJr2aZUP8bxSAXqWfh/tDbv/E1
	 Sd49qADeaE00Q==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-llbitmap: rerun sync if writes race close_sync
Date: Thu, 10 Dec 2026 16:53:37 +0800
Message-ID: <20261210085356.413116-7-yukuai@kernel.org>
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

llbitmap can end a sync pass with chunks still left in need_sync state.
This happens when writes race with the final Endsync transition in
llbitmap_close_sync().

When that happens md finalizes the resync thread even though llbitmap
still has pending sync work, so no new pass is scheduled and users can
observe need_sync bits that never transition to syncing until some later
manual action retriggers synchronization.

Only do this while the array is not degraded. Once a member is missing,
those chunks should be handled by the real recovery path when a spare is
added, not by keeping the sparse resync pass artificially alive.

Detect leftover llbitmap sync work after BitmapActionEndsync and keep the
sync operation open so md schedules another pass immediately on healthy
arrays.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 210db965af33..ff9cec0dd09f 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -990,10 +990,32 @@ static void llbitmap_init_state(struct llbitmap *llbitmap)
 
 	for (i = 0; i < llbitmap->chunks; i++)
 		llbitmap_write(llbitmap, state, i);
 }
 
+static bool llbitmap_chunk_has_sync_work(struct llbitmap *llbitmap,
+					 unsigned long chunk)
+{
+	enum llbitmap_state state = llbitmap_read(llbitmap, chunk);
+
+	return state == BitNeedSync || state == BitSyncing ||
+	       state == BitNeedSyncUnwritten ||
+	       state == BitSyncingUnwritten;
+}
+
+static bool llbitmap_has_sync_work(struct llbitmap *llbitmap)
+{
+	unsigned long chunk;
+
+	for (chunk = 0; chunk < llbitmap->chunks; chunk++) {
+		if (llbitmap_chunk_has_sync_work(llbitmap, chunk))
+			return true;
+	}
+
+	return false;
+}
+
 /* The return value is only used from resync, where @start == @end. */
 static enum llbitmap_state llbitmap_state_machine(struct llbitmap *llbitmap,
 						  unsigned long start,
 						  unsigned long end,
 						  enum llbitmap_action action)
@@ -1844,10 +1866,23 @@ static void llbitmap_close_sync(struct mddev *mddev)
 		WRITE_ONCE(pctl->expire, jiffies);
 	}
 
 	llbitmap_state_machine(llbitmap, 0, llbitmap->chunks - 1,
 			       BitmapActionEndsync);
+	if (!mddev->degraded && llbitmap_has_sync_work(llbitmap)) {
+		/*
+		 * Writes can race with the final Endsync transition and leave
+		 * sync work behind the just-finished pass. Keep the sync
+		 * operation open so md will schedule another pass instead of
+		 * finalizing this one as complete.
+		 */
+		if (test_bit(MD_RECOVERY_SYNC, &mddev->recovery))
+			mddev->resync_offset = 0;
+		mddev->curr_resync = MD_RESYNC_ACTIVE;
+		set_bit(MD_RECOVERY_NEEDED, &mddev->recovery);
+		md_wakeup_thread(mddev->thread);
+	}
 }
 
 /*
  * sync_thread have reached @sector, update metadata every daemon_sleep seconds,
  * just in case sync_thread have to restart after power failure.
-- 
2.51.0
