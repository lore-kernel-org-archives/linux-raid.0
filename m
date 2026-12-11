Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985010;
	b=bp8GgIUsP9bVe1EALK96NGYP+x2YeCksHJZvSGSvzQt775s9aPIPGemCWioYMtAHxmIm
	 EOxdLoaVR3GcWNen+zBz2evpWpuMQYeE7+GeXo21usmSzBUebcsr5FX2+mmAmpL8yy1ug
	 qJkxzK4u81t2iO3LJ5qXMCVSSt4HyCHXjhS1j9u6gKnJ2uf/AzVkFV3IH3P+nJM/LOhv6
	 iiFpC9CN7olJW/9Qrn3a2TSEAmnp3KwACnW67y5Tdgj/N8v/sN2qD7oIw3x7PKuxfgBuo
	 J1HUsgCpWOhy0jRO10RlcCK+2Iiv1+nFEJVVIs3T1ImOCXMSNNCnY8bt+Rd8XzpmeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985010;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Au0QjbgIuCUFlGJvs3NH7iljH3YYopako8zDiHqysOs=;
	b=xTLRZ8OlbVSUJ5HBhbuLWCmsjfZfkPZQrMeg2Q/mD1pJt2gMEcClzWR0dI/YLYbpW1mo
	 Iv7H1Y+6YbdN29e2hDxoocAOgJipH0+db7F+tbnaJlWOpdift+a4tqZEuihEjMBtvZnIZ
	 evyb8gjPHa139BdlsoT1SkXiMm462/aQvPNGOrh9RtdZ9VMoYWbJEnxGiW2xDPuYKe3Bg
	 VuAkw0gK5XlMe30rhtON5QtFEP+etU+sPveeJJhPYlaAPaXYqIOhf4YeOifGBx9/gwkUP
	 6J7a/E8Y6mHS33P7XVZKhm2gRyHegc5pnZ4qzTyahODcX2X3mDGSDkJCfoYStGgzr1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TY6CwOjj;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE203606A325
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 10:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE203606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TY6CwOjj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796984998; bh=Au0QjbgIuCUFlGJvs3NH7iljH3YYopako8zDiHqysOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TY6CwOjjitJ6ENpFqV+o+vg/oL2uix4x6H2TV3UbjuaUe91CwUp4V3kbKtYw+oE2t
	 4nYfNYovXA5mUuUQWiNP//8Xtt2zOpb6hZNmqWnz8NKDAEg+SdbjV2Lzb8jZgyorMM
	 TDrlnXaxfNMHkHu+EC+qiZ3hye8fR4s97vADI1gM=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 77603ECE; Fri, 11 Dec 2026 18:29:54 +0800
X-QQ-mid: xmsmtpt1796984994t2l16m3h3
Message-ID: <tencent_AA82B40ACB9D3C78531DAEBE58F284B87B06@qq.com>
X-QQ-XMAILINFO: M/58+Pp9IcPFOBzG8s6I6zGonrn5KfYYa/kwK6mHQzGpSLdCEH+LHNLgfwi8EH
	 DWMUB9JSuwegBUMJUSMfcwQbHXIRKr+rbxX9esDREOXCA8IMnzxg5aVjKGvILfyAIN6nuKsKnFNw
	 70HaRTg0DcFOKOZ9+V9wKCS86G/dByfcVV0pwc8l0sDxSJJxUIYp3S0U/zcUelCSEal25117sEaU
	 dZUlsSldW8GIY74Zlh/95nte7rSJxY+PKItmQlWoW7S7vXivy/z7Lz39aEeF2lO3nq/sBeWOjVC+
	 rFAQJ03npDLHbCPimwr8A3GvWQLE8jFe9qwVOtkLwEVPBCMWtbTKmV+a2PjIZTlVzyE9XmP2fojf
	 zfmPfHnbzYkv+orpcCdEJQ2YlrRoA80PwUE4YJW62hxmkv5406Ds7Fzn6Wo8b6xsSilImOja/agq
	 by2k55ipTnxLemtXDrOG2NnIrnO+cNSPjE0/xzECHFpJi65G6yt2BbExmwtFqkgLovIvwYg3idbT
	 9uv1sy4JT6l8QYBK96+FUpYcB7M7NQTI4l/AeRqNHefFQXg92lXLD7zNiUyiEXC6rU9uPYFG4zXf
	 +aNobyDF9yN/ujLwqLoRRNt7GpLOiCjAtITPaL+Nk8mVi254YJsGJt8Ln9nSnDXGOSv3D1J+dYst
	 Q3iZMyi3C3vFMfJMdMf2dQ3S4W8o9Sjtff5qOLmj7LNbkDxTnNVF+V/E3uMtVKVvJ5j4w2xLS3tM
	 iu2rVhyirDeTTTP9ZteoOgP4FVvKXtO8wX+W2ZACCl+G/aqcOAxdK73Gsa/iCqaVvUr+1mN7nWa5
	 sl4NHE2WKxjBU9PDrWZOENHifax6m3avjBjX305JpxqFAxmkxq7nSV5f/5nAfMR73f2YBEAk9g7K
	 mS02AxIe1YVRgWGn3EeCO+oWzONs38vcfI8gfTZAh5uiKs7mHEPXtKyxDKe4c2JfyRWA33LN/xol
	 Ue7e8z/x90a1WUzmzwuvdLsxGAOJOh4gb48twXwRZDjfNuEPSMyWOFnXTshXTVQX9ptzTJas+FsS
	 mp4JWXIAo3xMdUKBPcNxrmirW8KfmnwBBnBaDAH4AfO5Y5E3qKKcV98WZMFPldP6Fwjw08oQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Shuai Liu <847807867@qq.com>
To: linux-raid@vger.kernel.org
Cc: song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	colyli@suse.de,
	syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>
Subject: [PATCH v2] md/raid10: don't create an r10bio pool whose elements kmalloc can't serve
Date: Fri, 11 Dec 2026 18:29:53 +0800
X-OQ-MSGID: <20261211102953.3703456-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <7bf41cbb-7ed6-407a-abe6-f4ddfb994927@fygo.io>
References: <7bf41cbb-7ed6-407a-abe6-f4ddfb994927@fygo.io>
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

SET_ARRAY_INFO accepts an unbounded raid_disks value and raid10_run()
sizes each r10bio mempool element with it: 72 bytes of header plus
32 bytes per device.  With raid_disks = 0x20003 the element size is
0x4000a8, above KMALLOC_MAX_SIZE (4 MB), so the eager element
allocation performed by mempool_create_kmalloc_pool() hits the
WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE) in ___kmalloc_large_node()
before the run fails with -ENOMEM as it otherwise would have.

Mempool elements can only come from kmalloc (there is no vmalloc
fallback), so make create_r10bio_pool() return NULL once the element
size exceeds KMALLOC_MAX_SIZE and let setup_conf() and
raid10_start_reshape() fail through their existing -ENOMEM paths.
Computing the size in size_t instead of int also keeps the helper
honest for raid_disks values whose real size no longer fits in an
int.

Verified on QEMU x86_64: with the reproducer the baseline kernel
prints the warning on every run, with this patch RUN_ARRAY fails
with -ENOMEM and no warning.

Reported-by: syzbot+0b6aa84041fda6dffa9d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0b6aa84041fda6dffa9d
Fixes: c2968285925a ("md/raid10: extend r10bio devs to raid disks")
Signed-off-by: Shuai Liu <847807867@qq.com>
---
Changes in v2:
- Update calc_r10bio_size() to return size_t and reuse it in
  create_r10bio_pool() instead of duplicating the size computation,
  as requested by Yu Kuai; alloc_r10bio() is updated accordingly.
  This also addresses sashiko's [Low] about formula duplication.
- No functional change intended; the KMALLOC_MAX_SIZE check in
  create_r10bio_pool() is kept as in v1.

 drivers/md/raid10.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c431544974..5a17d31b9737f 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -103,21 +103,24 @@ static inline struct r10bio *get_resync_r10bio(struct bio *bio)
 	return get_resync_pages(bio)->raid_bio;
 }
 
-static inline int calc_r10bio_size(unsigned int raid_disks)
+static inline size_t calc_r10bio_size(unsigned int raid_disks)
 {
 	return offsetof(struct r10bio, devs[raid_disks]);
 }
 
 static mempool_t *create_r10bio_pool(unsigned int raid_disks)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
+
+	if (size > KMALLOC_MAX_SIZE)
+		return NULL;
 
 	return mempool_create_kmalloc_pool(NR_RAID_BIOS, size);
 }
 
 static struct r10bio *alloc_r10bio(unsigned int raid_disks, gfp_t gfp_flags)
 {
-	int size = calc_r10bio_size(raid_disks);
+	size_t size = calc_r10bio_size(raid_disks);
 
 	/* allocate a r10bio sized for current geometry */
 	return kzalloc(size, gfp_flags);
-- 
2.43.0

