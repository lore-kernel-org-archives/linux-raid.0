Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892868;
	b=uJruECsb7VFsBfPwRrSgSMr/pYu/iuCBGnuPDIgb+Dc9SB50xbEPd17IQEsH6Rqci43o
	 nybNjQkL09g1d2vSQq8dpMgL+ya8VarTD6l/7NY05JMghE3poQ3iJ8Hzcmh0DYVaHmcfZ
	 wSozlZ1zz2yRC3u36xDjFydVlNwY96vLgd/Vp9AvDMsyhgWqSpT+E6p2QTaClHhkNeHE6
	 BPSXVP54r/fpBHdo4gSblOQlkneISND5oj2tK/56xAbrnnDU0/rE8SJd4JPgqN/Q4cTAL
	 RzfyPP29PJshKGOo3Z6FaeGmkRHPnUwViIjXG57h3i3Hs52x1DEChFc8UyVsvkwtZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TWwPdtw2LngfJydZC5DsrKZm0FtwDtUeOFklEDGiAZU=;
	b=GDJYdxmnzFXajS5xg5SB5F+ZSMskc+LSFh0xqDbcLjdTwwXYJCyOjV0ceqUUl+nLd67F
	 y/VzeNthqx37GL/P+wjCLyI10kyLT46ZJhZN/cNdm2ewlGlZeN7ZLz1T/aak7cpyLur1O
	 cBytlvfhW3dwhrV2AoNhpWGOzBBlPAwu+CS0Tg9U3tT6E8GvYI72D2lji34NnojLCtU3c
	 WAXmHePpgfOPUBWjExEy/TmDe+URkxK2C/1cyXV3xKzFBHSC1QFb3Nw+1JFXYYfsAjQTj
	 uiLorKK4kIAisLs/Jejb+frm/dANlOLBfxIlu6hhbC4qBSu60MNBQ62P4r/R9Hj1D+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEBUft3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7135606A331;
	Thu, 10 Dec 2026 08:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEBUft3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005231F00A14;
	Thu, 10 Dec 2026 08:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892868;
	bh=TWwPdtw2LngfJydZC5DsrKZm0FtwDtUeOFklEDGiAZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEBUft3zwAMThEdByYX+4CyiAopE+e29jg7PbMvO+h1JoWbvezxFjFNf6NpEl0PG0
	 p9/yk1GFqWChKarMogTXGwFn7aw4Ibumk5DZopjE1Ooa9jwfVpEVRNJQr3qfce+rvJ
	 0GTy9HXQye0lhrujjgrBlfVkJPxc4Syh/2CUAhyZiLmicvGK5zRGK9Dxiblu5VbUZc
	 zTlLHzSVGph+cz5RiYa6bbvBNYRH8CtHlIypBWxFjBZWy3rdz55NTXCY0KgZsY8c5w
	 BAAWus98laXN9DBqaKPc8blX2jXwnQTX+xMzwuqvGBJ4Q4Kr8TRDyCtUHMdvl8dEns
	 6u2V7lhyF868g==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: restrict check action for llbitmap arrays
Date: Thu, 10 Dec 2026 16:53:44 +0800
Message-ID: <20261210085356.413116-14-yukuai@kernel.org>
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

A requested check bypasses the personalities' normal bitmap skip
decisions. With llbitmap, the generic skip hook still lets NeedSync
states reach md_bitmap_start_sync(), which moves them to Syncing. Check
does not repair mismatches, but completion can still consume that
pending synchronization state.

Reject check for RAID1 and RAID10 while llbitmap is active. For RAID456,
only check BitClean and BitDirty chunks, whose data and parity have
already been initialized, and skip every other llbitmap state.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 4 ++++
 drivers/md/md.c          | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 90f7629e5a59..6d2a83f30442 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -2011,10 +2011,14 @@ static sector_t llbitmap_skip_sync_blocks(struct mddev *mddev, sector_t offset)
 		return 0;
 	c = llbitmap_read(llbitmap, p);
 	blocks = min(blocks, llbitmap->chunksize -
 			    (bitmap_offset & (llbitmap->chunksize - 1)));
 
+	if (test_bit(MD_RECOVERY_CHECK, &mddev->recovery) &&
+	    raid_is_456(mddev) && c != BitClean && c != BitDirty)
+		return blocks;
+
 	/* always skip unwritten blocks */
 	if (c == BitUnwritten)
 		goto skip;
 
 	/* Skip CleanUnwritten after recovery converted them back to Unwritten. */
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 0ed94e021120..c9bf2fdf882a 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5431,10 +5431,16 @@ action_store(struct mddev *mddev, const char *page, size_t len)
 		case ACTION_RECOVER:
 			clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
 			set_bit(MD_RECOVERY_RECOVER, &mddev->recovery);
 			break;
 		case ACTION_CHECK:
+			if (mddev->bitmap && mddev->bitmap_id == ID_LLBITMAP &&
+			    (mddev->level == ID_RAID1 ||
+			     mddev->level == ID_RAID10)) {
+				ret = -EINVAL;
+				goto out;
+			}
 			set_bit(MD_RECOVERY_CHECK, &mddev->recovery);
 			fallthrough;
 		case ACTION_REPAIR:
 			set_bit(MD_RECOVERY_REQUESTED, &mddev->recovery);
 			set_bit(MD_RECOVERY_SYNC, &mddev->recovery);
-- 
2.51.0
