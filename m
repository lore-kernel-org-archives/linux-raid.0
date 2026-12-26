Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314278;
	b=nGfsn/jqeN0N5C+PKLqGq2aSG5cgOJSgGwILN9cNLYTuW25/svliMUHA2drZ3IozJPxu
	 wkKmvirr4npqf7X7s0cqbeaAvaNFXP4zYEReJ4/Po+aag6dpBlwc21WFDGCvcGgE5js7o
	 VUKjSu97nboJBouQBGa1uvfi9t54ZZLT0qsCcWngKsOGf1C8WByc3UXzbepOIAGV66Fn9
	 ApbkLA0wteovUVZjMaia3oHI1/D0Gy+ahiS+6qv+8YGDa+e4tT1Pl/PvU3t3oIIdFFNwU
	 dvmO9L2WC03nsmGYSNK4Qo6BdGR8ED7hM/f0piDNtWye7fjUpHFw40iShxeEODSWdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314278;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cGG295pA1+sozGXfdd1uvtgTN8LWIg9zOI9RNCUHJXE=;
	b=epPiPYNZJ5jawX+RPF8PvMEX8M/jouMuG+mfdAGt4tlsnJkT4h+pCbif3yBh5n/QfXvV
	 OBJT/QHPims/bLySRhVg2iTOiAZFH32aPqHiPKLGtUAUSXkNfFFXu1YIEaBosNjr9zDPB
	 rNfhaj4AC8r2uwC4nyVK0EzUcSd8gPIrgpPub8OaLV+LzagAI3TusYLckq+/EpBZ+VHQ+
	 XkrmE92SaomR9MHRF/ajDtG/PZq+zTQ83dadiueSBT2RURem5gjmSsVlYhB8PKHFZafLj
	 /byGl7e7axgPueYZDyFpzBU2bw9RKIzdo3v8FQSPnqopHhCx07a/MD4VDL7wtMfNyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="npZjIT/L";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41F54606A31A;
	Sat, 26 Dec 2026 19:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=npZjIT/L
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1566BC8FFF; Sun, 27 Dec 2026 04:44:35 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798314276;
	bh=NAYPwkz5LveVgCZvvZnvIlj1PovvpfvaST+hkZZPsDI=;
	h=From:To:Cc:Subject:Date:From;
	b=npZjIT/LvRJToPmwKByb3QpCpaBamFdH3PKnhD+GRw8E46ixvjW4erY+vcJKmkV/7
	 +LneU574NEPWznTQ06FU8wQy2URwmVvdb+2mviVFNOOfrC3kEaVuRgiLaOJsF36zPp
	 g8sefJFTXoYUAJ8sPIEUXVVHFwJFnP+7Eiz6gmb1Ye/UmUHZ++8+Hpt8k41k6N8fGW
	 BEpCD4MIedvKQteh66QuXrNNy0Rdesl3WiHWcvXnlxJR5/AFIT8GhzCJh5s1P1rZHc
	 3biE9zDUzBUqIkJaDFaZJhKCqLytF3fWEJFY5EgvoqFhiFbPdHPBlzz0/UoDWWTiKV
	 iyQK86G8Wk+yQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] md/raid5: don't skip the recovery of blocks that were
 reshaped
Message-ID: <20261227-md-raid5-expanded-1@snowrabbit.org>
Date: Sun, 27 Dec 2026 04:44:34 +0900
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

R5_Expanded is set on the blocks of a destination stripe, and stays set
as long as the stripe is in the cache.  analyse_stripe() takes a block
with R5_Expanded and R5_UPTODATE as in sync, whatever recovery_offset of
the device says.

That is right while the reshape runs.  When a member fails after it and
a spare takes its place, the recovery finds the same stripes in the
cache, believes that the spare has the data already, and does not write
it.  The spare is then in sync, but has old data in these blocks.

Reducing a RAID5 from 5 to 4 devices leaves the removed device as a
spare, and failing a member after that gave wrong data every time.

A recovery never runs together with a reshape, so ignore the flag when
the stripe is syncing.

Fixes: 30d7a4836847 ("md/raid5: ensure correct assessment of drives during degraded reshape.")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/md/raid5.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57e..f988e2c9 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4838,11 +4838,13 @@ static void analyse_stripe(struct stripe_head *sh, struct stripe_head_state *s)
 			    !test_bit(MD_RECOVERY_LAZY_RECOVER,
 				      &conf->mddev->recovery))
 				set_bit(R5_Insync, &dev->flags);
-		} else if (test_bit(R5_UPTODATE, &dev->flags) &&
-			 test_bit(R5_Expanded, &dev->flags))
+		} else if (!test_bit(STRIPE_SYNCING, &sh->state) &&
+			   test_bit(R5_UPTODATE, &dev->flags) &&
+			   test_bit(R5_Expanded, &dev->flags))
 			/* If we've reshaped into here, we assume it is Insync.
 			 * We will shortly update recovery_offset to make
-			 * it official.
+			 * it official.  When syncing, the flag is left over
+			 * from an earlier reshape and says nothing.
 			 */
 			set_bit(R5_Insync, &dev->flags);
 
-- 
2.54.0 (Apple Git-157)
