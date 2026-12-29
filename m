Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544684;
	b=170cARj4H0akpmXugZ7U5yhaOjGkdBlXhIO6AIaFGEe2c4haEcL6UySJb43SBwMP/vhq
	 pog1ezok+shN161mPJjpazDK5dG4YSgRf/TlKXobH6fZukHM3ZBtG3BT/SZuk0X66rIaw
	 qG9rvaMcFWgNa19rrDDQqsXkAUjdQT/kuHZ0VcjihVyvpDtxGmNz/t0cOPH1eCx7XNOFR
	 nTAm+AWXlEBddG5l21zCowJ6ozM157WwMW/mQYpWa9b56HPe90xP8x3awZqyIdQcN2UBJ
	 KcdkLdGH0XR7sWPdZWDzrZR7gbQF29wu7Hrazo2SYx1jd+TEbVqSp5I4PKd/ZA1DxlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544684;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=mRw+btYKuMIDCHNyhDRl/SLweGYcRa+rXC4IF8nfUeY=;
	b=r+7aQG4lSCNXvAYDqebH8RqMhTTehughgXlO46gvXcOGdOdCJRkpWdxzp+/CsKTJw2PB
	 LMr+wiMfXpecTCbQknGEIN93GhpGRWTrYIWierzAuJAfKfBXUAVMqYI+cr5vdcFSRjlfW
	 p1Rb1ekTa538ZY3/Zw+cxMvFZUqRMazjqBiL6+KHk3qYUm+1ITwJWvf7LNQNnQeaXwpQJ
	 nVRhx1nEJXeCB9fBnXaPxy8Oec1xfNxkiRT2QWaXMsAgGXClA8fyGCr2snmQTAhzFCcNq
	 Y5ZMsOnAGRbhcN325tFryUGhmwlEBzKahGEeFqx64q6W8QBkYcnh7Pnm2nRKPfXYzew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rMMXevbN;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31F35606A689;
	Tue, 29 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F35606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rMMXevbN
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 9E082C9314; Tue, 29 Dec 2026 20:44:35 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798544675;
	bh=h670Uu5o6eTrQ4/ZD2pOFGanQtLL/kFlczwfMyO5Gtc=;
	h=From:To:Cc:Subject:Date:From;
	b=rMMXevbNqCyiAyuelWErlp0s1/j49bghJQCgQMNvgYdaElmQgnS0jRrQ5ezjb90XT
	 eAM3Zt5pUTP+Dq+mGAFeNHCw0lwHByRbdpwXX63x5mM8wd4ve0e+7JROj9+aVe/J7A
	 EI6SjG1xfnO6/c0XH/ncIBxUsW7lPsEZ5iurKJS2UjLZysAFtQxzma9DTjyv9eggXe
	 tJ6nph2HpG07EvYAnY5F0m1jOEa+iO0oLL9EXy7g8L7nG9ZmotwKgnYRgeSN2NTiim
	 nJpxR+V3W3wLhk8Fv+DJ3e2YBXyhCeCS5PLZlNo+n5FOThv8NTc259BDNb8YQ/sx82
	 /KtDgj1aRKCvQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md/raid5: don't spin on a stripe that waits for a reshape
 read
Message-ID: <20261229-md-raid5-delay-1@snowrabbit.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 20:44:35 +0900 (JST)

While an array is reshaped, a stripe of the new layout must not be written
until the stripe of the old layout at the same sector has been read.
handle_stripe() marks it STRIPE_DELAYED to wait for that. But when the
stripe still has STRIPE_PREREAD_ACTIVE from an earlier delay,
do_release_stripe() puts it back on handle_list instead of delayed_list,
and raid5d handles it again at once.

raid5d leaves its loop, and submits its plug, only when it finds nothing to
handle. If the stripe of the old layout waits for writes that are in this
plug, they are never submitted, and the reshape and the writes to the array
hang with raid5d at 100% CPU. Growing a small 4-disk RAID5 to 5 disks while
it is being written stops like this about once in 60 tries, and shrinking
one from 5 disks to 4 stops in the same way.

Clear STRIPE_PREREAD_ACTIVE, so that the stripe goes to delayed_list and is
handled again when the stripe that it waits for is done.

Fixes: fab363b5ff50 ("raid5: delayed stripe fix")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
When a disk also fails during the reshape, my test finds wrong data in the
array, as often with this patch as without it.  That comes from two other
bugs, which these fix:
https://lore.kernel.org/linux-raid/20261225-md-raid5-reshape-0@snowrabbit.org/
https://lore.kernel.org/linux-raid/20261227-md-raid5-expanded-1@snowrabbit.org/
With both applied, the test found no wrong data.  It still hung without this
patch, and ran 9425 times with it.

 drivers/md/raid5.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57..926b677 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -5376,6 +5376,12 @@ static void handle_stripe(struct stripe_head *sh)
 			if (!test_and_set_bit(STRIPE_PREREAD_ACTIVE,
 					      &sh_src->state))
 				atomic_inc(&conf->preread_active_stripes);
+			/* sh keeps this from an earlier delay, and would be
+			 * handled again and again instead of being delayed
+			 */
+			if (test_and_clear_bit(STRIPE_PREREAD_ACTIVE,
+					       &sh->state))
+				s.dec_preread_active = 1;
 			raid5_release_stripe(sh_src);
 			goto finish;
 		}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

