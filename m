Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657556;
	b=h39t4IReAgqdPwWT44rAO9LzQmdyk4Ebn5TAZbShRzwNi79cTbeikI+tC2yViIjOds+q
	 kHsoOdp2BeC4DcGAL4FU/XhXJl/M79RbtyBq1USbjkIC7gNJ0AoeAHvwYjpvlJo7Nf2i6
	 D82MkvNL/g5PQooPu9z9AXKqjC63uM0bOPBsC/X8E8cZRm0y/c3tw0WkkqQKLP2+vzKRg
	 KIeptJH7+VPib/GEv8Mjl+k84nKaEA1bK/2bX1kses0eAnxK7IkbuETQ3g2SscxL0p+Oj
	 d6QNr17OvE+kTfEAQamw3TiQZivfUimWGu5K2lEWSuXn9DMTSqi3SuI1wFWMDaHYt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
	b=UaGqo37DIXW5EkZRZzSG2mMY4p/dYoJvEnaEInxjRwzbNYTutTOY395nwM+QYh1RfjCl
	 R5sSEZ29dw1d8/SdX77d/0kXcEVA44VPWFfUFDpwgDVlc2jDbBFIn90TyGv91oKTIpAya
	 G0EVLsJhDrh2gi8/PjXZMuV+NW9CvKUVX0DaDqB3pESa6cQD7ZFn5qD/hQCXsbqES0Vuo
	 hf26qAeNyBDn6v1XhN8JqCGTY5tUIV3JYHotIs6cDq+zcJhnD8mnKm0XwW88zlAEfJ2Rj
	 CUvzEm40T+CW9sZugvVg6Mhou2iib/mrTkyoRp1Q3nMh2hS0n+TeNONRWQDXQ8tBSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So2CEaSw;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54836606A687
	for <linux-raid@vger.kernel.org>; Mon,  7 Dec 2026 15:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54836606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So2CEaSw
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2efddf749e5so20565235ad.1
        for <linux-raid@vger.kernel.org>; Mon, 07 Dec 2026 07:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657553; x=1797262353; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
        b=So2CEaSwIdO5gokoNKEfGKvrdN3jnDnxVDCWSkTSchZlH+nHQ+Tc4qzb5DncaItR8W
         KWIObAWBz5xubmgKXwPqtsjYTVVmgo0y/6KlStZRkkiBoPRUum/yqDSn/isKYLDv7b06
         I9bBQ1dUmpoelgj6gAW63RbFEmPCUpEzuCiPV4xkITBD8OH4p/zIat3dJc44QWFpRTkl
         qIkvD46T3fpbdTLslW1zO9hN7eZfVTGJaKu1HiufMDzISr+jT7xLjS+w6fOJdmWdvIuU
         V2vVTxVbHbuYdgPXNKeW8xQUCXuhSiAvMo6s1TZiOY+0lfrq9s6VwMkmXUztEUUEKhHN
         qpKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657553; x=1797262353;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYPY2Q5njKf74m/db6G7CrrRC8YdSLNMH8IVZ+hEzxw=;
        b=qOwfbGZxdA5pYCVNBHiHX0XLP48p8pjfzg4FTYBgg8wA7sg8olPte9Ko7T6iGUUrF8
         FwlkinRqG+Hu91/72j8DqTrSivB8Vsbi4PX4XwX5Hy7gYyYYZcQR6tGCGf+bkLW7ro61
         RoguIgbn9i9LnSKPtnjRBxGc7OcvT/LjHdKVvGlRImwtqF0Us21qr7Q4A72ex1MaRYb9
         H9qM7B2wgzvqUwHa6M/v4Wpw0RqoV+eitBIJ5fXndjIjjA+MZCc/D8eeo5OMcbZsLvgW
         C9gElZ/M/gxWBBKroeI+GbBJZDkFj5Nqe/WJV0w1kKqXLLQyPRQf/M9ZMHDfnMTwX8/H
         XiWg==
X-Gm-Message-State: AB4q+uG0Bgyv57sKGC8QRjHBe10EUPygJ/QdY1iZiWIFU+bSRBeh+4FI
	ZSi0f4u7ev/u8r5PrrXNtHZBLKY1jP6920RHSLAIcMq6KbDbV1fDjRE1
X-Gm-Gg: AZFdTZdwEnthhCN0sIgIQd4Cf/GFygA0WFGwVlvhPRUTDmJktkyvntwg09Bn1MyOiOK
	MsmS0rEpCnljJJFPSFVRerANHj5bFWWTYdZFgcy5+nV0joRLktQoWEe3Q0iBSJsorFLPMkIbwAQ
	OcTOQZNuaAzWHoIsNG5K3gPtYFB+4JNF4bB8crK9dpItWM+ShSemNXYuKgE3ph5CVJcYrsLB00z
	RSH2sv8RLCnBu7kD7H2ttAW8m/PGcZAjOuIs7Hn32GHLhN44+xdhsO8RWXRpyE3sIqp8dEqv06g
	ZMdXw5qaDnoXMSFbHepSdCpC25VrCU7ZbN3nCqVBcLZIbT6gQ1NedyyDAYgJk0XX/enYVSpgW7W
	t0ZfDVgqP1JcRon1SGMZuqquQk7JoYD1rFwe6z44lHw6LbxxZg55pasF00oauHwxa7+76kx5NiP
	Bfm18U89b3WQoTdZJUPGc97DX+nFFrLssLIc26gerclttxYp+rsUIsrgDdBvKCwA9Cty2bJSesi
	WIo/Mt47K/FmO7J8uaW9Fc8ngh/s0ZwIqrl5Vojzxe2g1Vc8+psjDVphCqfG0EG2BIZGmsfkkxJ
	aJB19a7Zv6Z9PS7b4Cv+ql2OfYV4bIIFwOdjndGy
X-Received: by 2002:a17:902:f78e:b0:2f1:83a2:7276 with SMTP id d9443c01a7336-2f197196604mr105440465ad.34.1796657553200;
        Mon, 07 Dec 2026 07:32:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79422f6sm51416705ad.53.2026.12.07.07.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:32 -0800 (PST)
Subject: [PATCH] md: Clear MD_CLOSING when array_state_store() fails to take
 the lock
From: Alex Guo <alexguo1023@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:32:27 +0000
Message-ID: <179665754767.1181434.2769941940308082551@gmail.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

array_state_store() sets MD_CLOSING through
mddev_set_closing_and_sync_blockdev() for the "clear", "readonly",
"inactive" and "read-auto" requests, and clears it again at the end of the
function. The early return when mddev_lock() fails skips that. mddev_lock()
uses mutex_lock_interruptible(), so a signal sent to the writer while
another operation holds reconfig_mutex makes it return -EINTR with
MD_CLOSING still set.

The array stays live but can no longer be opened (md_open() returns
-ENODEV when MD_CLOSING is set), and later array_state writes and the
STOP_ARRAY and SET_READONLY ioctls fail with -EBUSY. The array is stuck
until it is reassembled or the machine is rebooted.

Jump to the existing clear at the end of the function when mddev_lock()
fails, as md_ioctl() does for its own error exits.

Fixes: 99b902ac1725 ("md: sync blockdev before stopping raid or setting readonly")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  9674f54e41ff md: Don't clear MD_CLOSING when the raid is about to stop
    (same flag, same exit-path discipline)
  md_ioctl() clears MD_CLOSING at its out: label (md.c:8567) for its error paths.

 drivers/md/md.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..d9643692e636 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -4719,7 +4719,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 	err = mddev_lock(mddev);
 	if (err)
-		return err;
+		goto out_closing;
 
 	switch (st) {
 	case inactive:
@@ -4792,6 +4792,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 	}
 	mddev_unlock(mddev);
 
+out_closing:
 	if (st == readonly || st == read_auto || st == inactive ||
 	    (err && st == clear))
 		clear_bit(MD_CLOSING, &mddev->flags);
-- 
2.43.0

