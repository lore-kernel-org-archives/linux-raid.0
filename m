Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892890;
	b=VPjxhBZepmqwZyWcC0suEDtSF7q3yF30E2Clu5KYvMLG8rZJAZEL7fPGQspS4Xhh/8Co
	 w/N6JShg4QR9BYmqxQ111TPWk0sDOK5UDriGTvxPNlauSLyP6oiySfE/YgE7+6BsjzL0j
	 XyzFbr5CNskfuT5Ea+AegGpkGI7A72Lnnkc3plGRYDx/sbHIIPVAwNB1B6dJ8EDsxpe2a
	 AEjEtdP7B7cVkfIEZpfsy9dEMi91dbczBpbfB6N77xRBWiflsJqA4m6J+NqkEXPNWsLnM
	 qDCUs4WDSxIRC8K2npPR8X2faUP/4cHioYp2ARURyIwfvkZkZUFio+Be0CCjw+0ZwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ku3D8ai5I4hyPP3ms2a14fLv0Aa+KlDPQgKpzWYyEF4=;
	b=clBYrHUmdz/UOtfi+TEkeMugDG2ZnoUbaKW6rEM6DyehGJ/b7Hi2VolBCjq6Yy7FqCLa
	 +fGpdZsNHjZfg5WinC8hqpGE+0fTdBIt53fFavHCUto3hStXRHiiGrGRjVP1axHmZwTmE
	 tRwbpKjD0j5CwTxoLAHY3WdCUPPY9NMsmzWPcu/nj+G1f3hKz4py4oWjFmWho53DWUw0x
	 uhKLD2JahNHFzZ17usDKInt2zusXiCVco1ZrWRcWiRwtw+8sCCa590dhTtQHsGlsrgwXS
	 L+LZdjXrqkBeiD5v5IT9gVya9j+rmDpRGXyhRuiDF6I+tbWR/+fah9vnQJK0CoJLHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEO5hHy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F7B60A3802;
	Thu, 10 Dec 2026 08:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEO5hHy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469C81F00A04;
	Thu, 10 Dec 2026 08:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892889;
	bh=Ku3D8ai5I4hyPP3ms2a14fLv0Aa+KlDPQgKpzWYyEF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SEO5hHy9ZW0ieWFslhHJGAJcFTDCGSAXt+TWncqKvpArka3PJgjtcXCAMxB3YPGud
	 vlUwq4yWwavRv4R6hbeORsKREBUh6mwDBq/pSasD4oMvgEZC3F69osIyk45FMboia3
	 VrB5cknUfrg/rrlVMfuxelnHkZNiGDcyvaTTJ7rxc0tERX6iy+sCIGctsOO4fcDxN6
	 InBNLLewCiFNO3lLRDOXMygE/2ASuJo9LarAg2ZSU3D2+esmkW64nyA03JNSQxuDIu
	 0RfgF+u+fLMd/iDOZ3bHQjAveo1V24hBsiuZUkw4oPLrSPkNLLwTjSLcrjjGaqbPmM
	 c58wcNBVKKSkQ==
From: Yu Kuai <yukuai@kernel.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md: require unlimited write zeroes unmap support
Date: Thu, 10 Dec 2026 16:53:54 +0800
Message-ID: <20261210085356.413116-24-yukuai@kernel.org>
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

MD_HAS_WRITE_ZEROES currently accepts any nonzero write zeroes unmap
limit. Require every active member's limit to be UINT_MAX so the RAID456
discard path only uses disks with unlimited unmap support.

llbitmap initialization also checks member capabilities and zeroes every
disk before marking the bitmap BitCleanUnwritten. Newly created arrays
in this workflow are always formatted, and mkfs discards already use the
MD core's write-zeroes-with-unmap handling and update the bitmap state.

Remove the llbitmap capability check, whole-device zeroing helper and
initialization branch. Rely on the existing initialization states and let
mkfs discards establish BitCleanUnwritten through the MD core instead.

Signed-off-by: Yu Kuai <yukuai@fygo.io>
---
 drivers/md/md-llbitmap.c | 53 ----------------------------------------
 drivers/md/md.c          |  3 ++-
 2 files changed, 2 insertions(+), 54 deletions(-)

diff --git a/drivers/md/md-llbitmap.c b/drivers/md/md-llbitmap.c
index 38525c479d76..2d2cdc6aa285 100644
--- a/drivers/md/md-llbitmap.c
+++ b/drivers/md/md-llbitmap.c
@@ -971,53 +971,10 @@ static int llbitmap_alloc_pages(struct llbitmap *llbitmap)
 
 	llbitmap_count_bits(llbitmap);
 	return 0;
 }
 
-/*
- * Check if all underlying disks support write_zeroes with unmap.
- */
-static bool llbitmap_all_disks_support_wzeroes_unmap(struct llbitmap *llbitmap)
-{
-	struct mddev *mddev = llbitmap->mddev;
-	struct md_rdev *rdev;
-
-	rdev_for_each_active(rdev, mddev) {
-		if (bdev_write_zeroes_unmap_sectors(rdev->bdev) == 0)
-			return false;
-	}
-
-	return true;
-}
-
-/*
- * Issue write_zeroes to all underlying disks to zero their data regions.
- * This ensures parity consistency for RAID-456 (0 XOR 0 = 0).
- * Returns true if all disks were successfully zeroed.
- */
-static bool llbitmap_zero_all_disks(struct llbitmap *llbitmap)
-{
-	struct mddev *mddev = llbitmap->mddev;
-	struct md_rdev *rdev;
-	sector_t dev_sectors = mddev->dev_sectors;
-	int ret;
-
-	rdev_for_each_active(rdev, mddev) {
-		ret = blkdev_issue_zeroout(rdev->bdev,
-					   rdev->data_offset,
-					   dev_sectors,
-					   GFP_KERNEL, 0);
-		if (ret) {
-			pr_warn("md/llbitmap: failed to zero disk %pg: %d\n",
-				rdev->bdev, ret);
-			return false;
-		}
-	}
-
-	return true;
-}
-
 static void llbitmap_mark_range(struct llbitmap *llbitmap,
 				unsigned long start,
 				unsigned long end,
 				enum llbitmap_state state)
 {
@@ -1071,25 +1028,15 @@ llbitmap_rmerge_state(struct llbitmap *llbitmap,
 	return BitUnwritten;
 }
 
 static void llbitmap_init_state(struct llbitmap *llbitmap)
 {
-	struct mddev *mddev = llbitmap->mddev;
 	enum llbitmap_state state = BitUnwritten;
 	unsigned long i;
 
 	if (test_and_clear_bit(BITMAP_CLEAN, &llbitmap->flags)) {
 		state = BitClean;
-	} else if (raid_is_456(mddev) &&
-		   llbitmap_all_disks_support_wzeroes_unmap(llbitmap)) {
-		/*
-		 * All disks support write_zeroes with unmap. Zero all disks
-		 * to ensure parity consistency, then set BitCleanUnwritten
-		 * to skip initial sync.
-		 */
-		if (llbitmap_zero_all_disks(llbitmap))
-			state = BitCleanUnwritten;
 	}
 
 	for (i = 0; i < llbitmap->chunks; i++)
 		llbitmap_write(llbitmap, state, i);
 }
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 038444bf0915..0eaa7d77c081 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -468,11 +468,12 @@ void md_update_rdev_capabilities(struct mddev *mddev)
 	bool discard = false;
 
 	lockdep_assert_held(&mddev->reconfig_mutex);
 
 	rdev_for_each_active(rdev, mddev) {
-		write_zeroes &= bdev_write_zeroes_unmap_sectors(rdev->bdev) > 0;
+		write_zeroes &=
+			bdev_write_zeroes_unmap_sectors(rdev->bdev) == UINT_MAX;
 		discard |= bdev_max_discard_sectors(rdev->bdev) > 0;
 	}
 
 	assign_bit(MD_HAS_WRITE_ZEROES, &mddev->flags, write_zeroes);
 	assign_bit(MD_NO_DISCARD, &mddev->flags, !discard);
-- 
2.51.0
