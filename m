Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190320;
	b=VgPVgm58BWHk2lorIPaU14HdYknYBDohfeKCogXwS4sbzQ4MRw/6Ys6jARXLxzwypezq
	 0hnzFx/fXf4LPcwTchJZ0r48kYjKgeUNiAuO8MaZ5bX9Bc90TiccE0mBK6SZiOUXWSsV9
	 CelPf7G3lyn3Tp3F6BdYaLDcbTxSHWrrsA2I+8QWlzJojnvk1FlCbeSb5Ut4Pd3tGsX4o
	 MfrD4muZVVNUlGRTg5BHycJtOC/JMfn7aupe/ie7cnd9h+moCytfOty7RQubQq1NiQzKk
	 50DP7flDF6aJ5LthvWtgUFPgmPznESqosUBa6RgfrDeZM6x7FFbb9LvbGbEvxPzJf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QhzTnJRuizDHEbJhMHDvRqkjRvsiJWW5Uq0vJ1bodSg=;
	b=iNrcqXLsxd8lQxNQKkhaBM9JqIzL6cGGTHofFElMPm4KmiUdi6WJFmEHxcSVRvj+peiR
	 SQAtQqwXmLNH8zYHPYAPIHyEbvADD8vQzgljJOnHdPf/DGBVa6e6UDHxFsGuIuqpDpenu
	 g1N0zSc3krjc1FEEnoJDPU2ZaB6znTTXgipgorLvYV4AjXlb4Td1N7hxQtQmkkm6WnpeK
	 MMIDsxT47fe94Mbnj8Q4Rn1SB9q01rp82Pwn3RtcuipmqBm9tDqe+Jt1DD4IxDFKr4IvJ
	 0n5QuQYDRQ68N7O1vN8lMJiqdtr+RAZbXIi1RuobPX/50Knj1bufl1UUmrEyfqNm6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b="Qz/h88SK";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBB9606A31D
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 19:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=Qz/h88SK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1484059f8f.3
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 11:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797190318; x=1797795118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhzTnJRuizDHEbJhMHDvRqkjRvsiJWW5Uq0vJ1bodSg=;
        b=Qz/h88SKDVo9hy6wI4E5Vx7ENDtQXjhPLNDqBgG4iJAjOTYRoitHmJa9AqdiEDNUt/
         yLXZKnRqW0qSsMMzB1FRvRvlM8dRWra4wE12j4gstyy0jUxi8zhn+bb9fvuxrvEwA/yL
         /bhfw316UAWxIdgPCu7VojarzEB1lzkt615TPlT734glb7MGhdjCyKJPqpnCPDJZjXXg
         S9zxNJDMZWNRExXdQ3KkRHskRFXg6PJrps8JgHtCaxcuq2uyFDnjeVcSnmCC6f8XY6ar
         YaXDc/lSJ8Yi9vDwxfqlUl7l956z7yhC9mVFXNEYlmwqhM9ZVBMbhqHJVoVsvQoLYuYW
         +Vnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190318; x=1797795118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhzTnJRuizDHEbJhMHDvRqkjRvsiJWW5Uq0vJ1bodSg=;
        b=RIZejr5NpF6HMujCe1n8Cd0uC7RfjFzCWPW1f+tV6EjfbFXoyNuulbY0hjkeBbsBs9
         5H1Jv57xa1C8c3gkopY+P3MODT5SHy0ryoGGUlKxB9lMP6E5w0v7u2aY/qfcPunIua3D
         +9vvGqRpWpSmFJnhUK5zQX+iqVYMyURxEN4Bs8aZ02SDy/Jxc+bI7wpjMdqx6BBxVRLt
         GciACfS7ROxJb/uoJICrnSfpLeR4O8YuCZboJFPpmsVmfrZ9f6X1Hr02QHOqJyK8pWoE
         tfswM9yif+qLwIs/CZMcLo+Ix1yIGVV2WZGM5fh5l7HR5XeaF23tjsbtWlXeUI0uHDHR
         4Y9Q==
X-Forwarded-Encrypted: i=1; AL+hErGhtQt7cfR2Zi4ibEoSsxNAzghjrA+32Ce7gIhwsxRLCrkV2dcqvq9CeKeQ62UzwtiDd+yCQ4l/n/b3@vger.kernel.org
X-Gm-Message-State: AB4q+uFjBCKNw7Tb4XGf/5W5//m2EIX9/ZnNQXQroJPHPpnRWm1WlhKN
	b/vJJ5o7iIGxMLW5FRtncosRvV6SNgJ3kVS4LFe7tAzQ1rqqJOGu+7/Io9yqEkZDxv7QP1YvxdX
	WEYPDQg==
X-Gm-Gg: AZFdTZcXh5nkZv/t0D03D/J1N+Ep2wAK9vmQZzDugnMyAHWdPXzVVcAGxWswtVA0R1k
	cJjC+T0Uv5QEsieHegSRYaz/w/4m7WsKAdUr0LesEUH1KKvtxdFSQUUWOcmck4wXiAk4xMtlltm
	RVfMQtMocyjytIjSo3PQdNb+cbuz2hNpnYyu+/yf+cgIPOV8JZF9yKFOqqhvAHuAPB0RhOvOuky
	j9ZZYZEQNi6H2ablbz2kTyXMRtYlx+UKK4a9jpZp7vcOPIthIqvPSHDuGPEkZJHlE7KGWpKE3/s
	TKcy3I5hwhb6JSdGcsuEfNxqw63qa4ycH0QIJPfaeDZcV3uw8auT68me80KJPH9Rn2yZD+2SuzP
	rOyoEXMd0HeEJNHp7Kcz1YPU/ekUAqoBu+GFheugKY2dHaVHR/FoFKmlm94VuaRgwkNpLauqoI4
	1a4E0qQj5DLQdE9wVBMiRsbNduuE0kStbPE61kSSOcxLWXnAMskxzpfVNNaZEfPEYI6JORzhTrt
	dHWoBfkg7bu00t9MUeeThbuiVsoC6B3p1c0ay+3oKXmjcugnsFQELu2EhFciZ/KnWZcoy4LgMQ8
	deyReaJjHAURvQ3mHqU=
X-Received: by 2002:a05:6000:40cf:b0:4cd:f74a:cc73 with SMTP id ffacd0b85a97d-4e558bd5184mr7196309f8f.45.1797190317857;
        Sun, 13 Dec 2026 11:31:57 -0800 (PST)
Received: from ai-pc ([194.158.71.76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm5500201f8f.49.2026.12.13.11.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:57 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-bitmap: merge the bitmap copies of all members on load
Date: Sun, 13 Dec 2026 20:31:39 +0100
Message-ID: <20261213193139.515148-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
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

If a member fails and the system crashes or loses power before the
superblocks record the failure, a raid1 or raid10 array with an
internal bitmap can be assembled again with all members In_sync
although their data differs.

Each member has a copy of the bitmap, and read_sb_page() loads it from
the first In_sync member. After a member fails, new writes wait until
the superblocks record the failure, but a write that is already past
that wait goes on. If its bitmap page is written after the member
failed, its bit and its data reach only the other members. After the
restart, if the bitmap is loaded from the failed member, the chunk is
not resynced, and reads return old or new data depending on the member.

OR the bits of all In_sync members that can be read, so a chunk is
clean only if all of these copies say so. This can only add chunks to
the resync. The resync then makes the members identical, with either
the old or the new data, as after any unclean shutdown.

Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
When the superblocks of the other members were updated before the
crash, assembly already handles the failed member:
commit dc1cc22ed58f ("md: Whenassemble the array, consult the superblock of the freshest device")
Here they were not updated, and only the bitmap copies of the other
members show that the chunk was written.

Reproduced on md-7.5 in VMs with two-member raid1 and raid10 on dm
devices: one member is switched to the error target, a block is
written, and both members are cut off. dm-delay holds back the
superblock write of the other member to widen the window. Without the
patch, when the failed member is the one the bitmap is loaded from
(slot 0), the array comes back as [UU] and a check reports mismatch_cnt
128. With the patch, the chunk is resynced and mismatch_cnt is 0.

raid4/5/6 share the load path but are not exposed to this sequence:
they handle no stripe while a superblock update is pending.

The patch and the tests were prepared with the help of an LLM. The
reproducer script is available on request.

 drivers/md/md-bitmap.c | 47 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..76301a4a8a50 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -344,14 +344,34 @@ static void md_bitmap_checkfree(struct bitmap_counts *bitmap, unsigned long page
 
 /* IO operations when bitmap is stored near all superblocks */
 
-/* choose a good rdev and read the page from there */
+/*
+ * Choose a good rdev and read the page from there.
+ *
+ * A bit is set on all rdevs before the data is written to any of them, and it
+ * is cleared only after the data has reached all of them, so any copy will do
+ * as long as all rdevs got every update.  An rdev that failed did not, and if
+ * the array stopped before the superblocks recorded that, nothing tells this
+ * rdev from the others.  So with @merge a chunk is clean only if all good
+ * rdevs say so: the bytes from @skip on are ORed from all of them.
+ */
 static int read_sb_page(struct mddev *mddev, loff_t offset,
-		struct page *page, unsigned long index, int size)
+		struct page *page, unsigned long index, int size,
+		bool merge, unsigned int skip)
 {
-
 	sector_t sector = mddev->bitmap_info.offset + offset +
 		index * (PAGE_SIZE / SECTOR_SIZE);
+	unsigned int nbits = (round_up(size, sizeof(long)) - skip) *
+		BITS_PER_BYTE;
+	unsigned long *bits = page_address(page) + skip;
+	struct page *tmp = NULL, *dst = page;
 	struct md_rdev *rdev;
+	int ret = -EIO;
+
+	if (merge) {
+		tmp = alloc_page(GFP_KERNEL);
+		if (!tmp)
+			return -ENOMEM;
+	}
 
 	rdev_for_each(rdev, mddev) {
 		u32 iosize = roundup(size, bdev_logical_block_size(rdev->bdev));
@@ -361,10 +381,20 @@ static int read_sb_page(struct mddev *mddev, loff_t offset,
 		    test_bit(Bitmap_sync, &rdev->flags))
 			continue;
 
-		if (sync_page_io(rdev, sector, iosize, page, REQ_OP_READ, true))
+		if (!sync_page_io(rdev, sector, iosize, dst, REQ_OP_READ, true))
+			continue;
+		if (!merge)
 			return 0;
+
+		if (dst == tmp)
+			bitmap_or(bits, bits, page_address(tmp) + skip, nbits);
+		dst = tmp;
+		ret = 0;
 	}
-	return -EIO;
+
+	if (tmp)
+		__free_page(tmp);
+	return ret;
 }
 
 static struct md_rdev *next_active_rdev(struct md_rdev *rdev, struct mddev *mddev)
@@ -864,7 +894,7 @@ static int md_bitmap_read_sb(struct bitmap *bitmap)
 				bitmap, bytes, sb_page);
 	} else {
 		err = read_sb_page(bitmap->mddev, offset, sb_page, 0,
-				   sizeof(bitmap_super_t));
+				   sizeof(bitmap_super_t), false, 0);
 	}
 	if (err)
 		return err;
@@ -1370,8 +1400,11 @@ static int md_bitmap_init_from_disk(struct bitmap *bitmap, sector_t start)
 		if (file)
 			ret = read_file_page(file, i, bitmap, count, page);
 		else
+			/* the bitmap superblock is not part of the bits */
 			ret = read_sb_page(mddev, 0, page, i + node_offset,
-					   count);
+					   count, true,
+					   i == 0 && !mddev->bitmap_info.external ?
+					   sizeof(bitmap_super_t) : 0);
 		if (ret)
 			goto err;
 	}

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

