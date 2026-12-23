Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012418;
	b=uzfiGM1cUGHV6kJwnV7RHwkzGYpsz6nWGwgib6gWTXkllxKbAQjdDjsBlDzpVe9mwJkL
	 L6N+aZ7cJRN+EwuoxpG2uUyRnM5MYn2ireUiSXSIfZAcFwi6Fi+bu4vHAlmDRab8FkZ7u
	 xbdTJFYoonaSZivSR1SIAHEDzMwIewPR4dDvBm3ViqbZGou6iz0TBVjuOQfdsRbvbiGw9
	 6lGIicbXjOtjYtjl5zvGnZksFYJToZMrTicrSHf1CYZBqDzh6wuyVxqklkDWfl7eA1hkK
	 VyD6VWyiVXrLnrnos79X1X9fnY+GQAKsRE2d4j1QsWMMLXTOdaSGzfLAbm4Duei0f8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012418;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6mCOvCsi2SBLWpNlWnD5KMdCbLMXLa/VA9Phux4Lf8A=;
	b=OHqjCqzaA5u4AUdnWl2wPJunWx4Qvgx7AFjekKuHLXybqMR9W0cegILUA9Va3Y05Khh5
	 oTMeukXfQQrtUvQ0CHRAE+G7QubFt1CFy6qod/X/ikDEEXE55iDT7Lre7KqKT10EATxk/
	 +xPJf32lsHdj886V/uagk6ce8e5zDMyFi/gmqHT+2Oc8S/gBzSrfXKCPv+6vQOEcFJAVR
	 ZEoRBmMTb5i7S+kpGB0iqbmZr1DmjIIIzD9rVsl2bs70hsFwA4Di48GoYYYz97vibqq0x
	 OueSrG5LERduV92hbZpCfxYZndtAQwMzHXwJxpIPfT08E8S+fVsOU9dgvx//Tbb6Nqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=1VuzGPMk;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C8C2606A31A;
	Wed, 23 Dec 2026 07:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=1VuzGPMk
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 210C0C92F3; Wed, 23 Dec 2026 16:53:36 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798012416;
	bh=ppq4JCJeMWw6kych2XBhRJZmkB7M7aEAPEpsNvnv6Zw=;
	h=From:To:Cc:Subject:Date:From;
	b=1VuzGPMkRO9QAOoHKsw2Gs94Rz2EOtj2Nw979l9PFhAoZ3SA0vyA97/TIjwk/u6Gb
	 T9jYUbz5rMGFaYfhSqTuYIDTplN5hBRSAIyn5j/zRVgWr42zePn7G1KRqlVjhFM/ZP
	 eyOcdfudntDevD4XvN+MdqNeXXL6rN/ishEbqU7gLKOkVcXEEFLQUZDv8GNPw2FWVB
	 Qloxcy+BTwdUi21jf6W6C3TXyLuXOKK92lW5HgdbCaCedY3N2e7VXf/5kcIufDbaSI
	 4i7CHEd1ly6oEZFuGHtfiKg97S2wIqPcAwVaPdyww+gTQxa2k5Nxi17eDC85YEHUAO
	 uzl8wLDbej9oQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	NeilBrown <neil@brown.name>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md: fix NULL pointer dereference in md_check_no_bitmap()
Date: Wed, 23 Dec 2026 16:53:25 +0900
Message-ID: <20261223165325.md-no-bitmap-1@snowrabbit.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Assembling a raid0 or linear array whose superblock says that it has a
bitmap crashes, where it should be refused:

 BUG: kernel NULL pointer dereference, address: 0000000000000008
 RIP: 0010:md_check_no_bitmap+0x12/0x60
 Call Trace:
  raid0_run+0x36/0x120
  md_run+0x4b9/0xa10
  do_md_run+0x19/0x140
  array_state_store+0x4c0/0x5e0
  md_attr_store+0x8e/0x160

md_check_no_bitmap() prints the name of the personality and takes it from
mddev->pers. It is called from ->run(), and md_run() sets mddev->pers only
after ->run() has succeeded.

Take the name from mddev->clevel. md_run() copies it there from the
personality before it calls ->run(), and so does level_store().

Fixes: 36d091f4759d ("md: protect ->pers changes with mddev->lock")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I ran into this while writing down the on-disk format from what the kernel
does with it. One of the tests set MD_FEATURE_BITMAP_OFFSET and a
bitmap_offset of 8 by hand in the superblocks of a raid0, fixed the
checksums and assembled the array. I have not seen an array get into this
state by itself.

The trace is from md-7.5 at e6a5c9f5756f. raid0 and linear both crash there
in QEMU, with v1.2 and with v0.90 superblocks (MD_SB_BITMAP_PRESENT). With
the patch all four are refused with -EINVAL:

  md0: bitmaps are not supported for raid0
  md: pers->run() failed ...

and the array assembles again, with its data intact, once the old
superblocks are put back. Ordinary raid0 and linear arrays still assemble.
Changing a raid1 with a bitmap to raid0 is still refused in
raid0_takeover(), and works once the bitmap is removed.

It applies to 6.18.y as it is. 6.12.y and older have mddev->pers->name in
that line.

 drivers/md/md.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 05d0890fc1f4..8f782603dc50 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1364,7 +1364,7 @@ int md_check_no_bitmap(struct mddev *mddev)
 	if (!mddev->bitmap_info.file && !mddev->bitmap_info.offset)
 		return 0;
 	pr_warn("%s: bitmaps are not supported for %s\n",
-		mdname(mddev), mddev->pers->head.name);
+		mdname(mddev), mddev->clevel);
 	return 1;
 }
 EXPORT_SYMBOL(md_check_no_bitmap);
